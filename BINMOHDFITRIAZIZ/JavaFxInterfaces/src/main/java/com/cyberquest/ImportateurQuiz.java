package com.cyberquest;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.net.HttpURLConnection;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/** Import de l’export JSON d’Aiman et du format « quizz » du sujet. */
class ImportateurQuiz {
    private static final int MAX_BYTES = 2 * 1024 * 1024;

    static BDD.ResultatImport fetch(BDD bdd, String address, Integer topicId) throws Exception {
        URI uri;
        try {
            uri = URI.create(address);
        } catch (IllegalArgumentException e) {
            throw new IllegalArgumentException("L’adresse du site est invalide.", e);
        }
        if (!("http".equalsIgnoreCase(uri.getScheme()) || "https".equalsIgnoreCase(uri.getScheme()))
                || uri.getHost() == null || uri.getUserInfo() != null || address.length() > 255) {
            throw new IllegalArgumentException("Indiquez une URL HTTP ou HTTPS d’export, sans identifiants.");
        }
        HttpURLConnection connection = (HttpURLConnection) uri.toURL().openConnection();
        connection.setInstanceFollowRedirects(false);
        connection.setConnectTimeout(5000);
        connection.setReadTimeout(10000);
        List<Question> questions;
        try {
            int status = connection.getResponseCode();
            if (status != 200) {
                throw new IllegalArgumentException("Le site d’export a répondu HTTP " + status + ".");
            }
            try (InputStream body = connection.getInputStream()) {
                // On lit un octet de plus pour distinguer un export pile à la limite d’un export trop gros.
                byte[] bytes = body.readNBytes(MAX_BYTES + 1);
                if (bytes.length > MAX_BYTES) {
                    throw new IllegalArgumentException("L’export dépasse 2 Mio.");
                }
                questions = parse(new String(bytes, StandardCharsets.UTF_8), topicId);
            }
        } catch (IOException e) {
            throw new IllegalArgumentException("Lecture impossible : vérifiez que le site d’export répond.", e);
        } finally {
            connection.disconnect();
        }
        return bdd.importQuestions(questions, address);
    }

    static List<Question> parse(String json, Integer topicId) {
        try {
            JSONObject document = new JSONObject(json);
            // Le site utilise « quiz », mais le sujet du projet écrit « quizz ». On accepte les deux.
            JSONArray entries = document.getJSONArray(document.has("quiz") ? "quiz" : "quizz");
            List<Question> questions = new ArrayList<>();
            for (int i = 0; i < entries.length(); i++) {
                JSONObject item = entries.getJSONObject(i);
                String type = item.getString("type").strip();
                JSONArray responses = item.getJSONArray("reponses");
                List<Question.Reponse> answers = new ArrayList<>();
                for (int j = 0; j < responses.length(); j++) {
                    JSONObject response = responses.getJSONObject(j);
                    String answerType = response.optString("type", type).strip();
                    String answerText = response.getString("contenu").strip();
                    boolean correct = response.getBoolean("valide");
                    answers.add(new Question.Reponse(answerType, answerText, correct));
                }
                Question q = new Question(0, type, item.getString("enonce").strip(), topicId, item.optString("explication", null), answers);
                try {
                    q.validate();
                } catch (IllegalArgumentException e) {
                    throw new IllegalArgumentException("Question " + (i + 1) + " : " + e.getMessage(), e);
                }
                questions.add(q);
            }
            return List.copyOf(questions);
        } catch (JSONException e) {
            throw new IllegalArgumentException("L’export JSON doit contenir « quiz » ou « quizz », avec des questions et leurs réponses.", e);
        }
    }
}
