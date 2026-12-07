package com.cyberquest;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.URI;
import java.net.HttpURLConnection;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/** Import de l’export JSON d’Aiman et du format « quizz » du sujet. */
class ImportateurQuiz {
    private static final int MAX_CARACTERES = 2 * 1024 * 1024;

    static BDD.ResultatImport fetch(BDD bdd, String address, Integer topicId) throws IOException, SQLException {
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
            try (BufferedReader lecteur = new BufferedReader(
                    new InputStreamReader(connection.getInputStream(), StandardCharsets.UTF_8))) {
                StringBuilder texte = new StringBuilder();
                char[] bloc = new char[4096];
                int lus = lecteur.read(bloc);
                // On lit par blocs : le site peut renvoyer tout le JSON sur une seule ligne.
                while (lus != -1) {
                    if (texte.length() + lus > MAX_CARACTERES) {
                        throw new IllegalArgumentException("L’export dépasse 2 097 152 caractères.");
                    }
                    texte.append(bloc, 0, lus);
                    lus = lecteur.read(bloc);
                }
                questions = parse(texte.toString(), topicId);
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
            String cle = "quizz";
            if (document.has("quiz")) {
                cle = "quiz";
            }
            JSONArray entries = document.getJSONArray(cle);
            List<Question> questions = new ArrayList<>();
            for (int i = 0; i < entries.length(); i++) {
                JSONObject item = entries.getJSONObject(i);
                String type = item.getString("type").strip();
                JSONArray responses = item.getJSONArray("reponses");
                List<Reponse> answers = new ArrayList<>();
                for (int j = 0; j < responses.length(); j++) {
                    JSONObject response = responses.getJSONObject(j);
                    String answerType = response.optString("type", type).strip();
                    String answerText = response.getString("contenu").strip();
                    boolean correct = response.getBoolean("valide");
                    answers.add(new Reponse(answerType, answerText, correct));
                }
                Question q = new Question(0, type, item.getString("enonce").strip(), topicId, item.optString("explication", null), answers);
                try {
                    q.validate();
                } catch (IllegalArgumentException e) {
                    throw new IllegalArgumentException("Question " + (i + 1) + " : " + e.getMessage(), e);
                }
                questions.add(q);
            }
            return questions;
        } catch (JSONException e) {
            throw new IllegalArgumentException("L’export JSON doit contenir « quiz » ou « quizz », avec des questions et leurs réponses.", e);
        }
    }
}
