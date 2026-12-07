package com.cyberquest;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Objects;
import java.util.Set;

class Question {
    private int id;
    private String type;
    private String prompt;
    private Integer topicId;
    private String explanation;
    private List<Reponse> answers;

    Question(int id, String type, String prompt, Integer topicId, String explanation, List<Reponse> answers) {
        this.id = id;
        this.type = type;
        this.prompt = prompt;
        this.topicId = topicId;
        this.explanation = explanation;
        this.answers = new ArrayList<>(answers);
    }

    int getId() { return id; }
    String getType() { return type; }
    String getPrompt() { return prompt; }
    Integer getTopicId() { return topicId; }
    String getExplanation() { return explanation; }
    List<Reponse> getAnswers() { return new ArrayList<>(answers); }

    boolean playable() {
        // L’écran a quatre boutons au maximum et le joueur ne peut choisir qu’une réponse.
        if (answers.size() < 2 || answers.size() > 4) {
            return false;
        }
        Set<String> seen = new HashSet<>();
        int correctCount = 0;
        for (Reponse answer : answers) {
            String contenu = answer.getContenu();
            if (contenu.isBlank() || seen.contains(contenu)) {
                return false;
            }
            seen.add(contenu);
            if (answer.isValide()) {
                correctCount++;
            }
        }
        return correctCount == 1;
    }

    void validate() {
        if (prompt.isBlank() || prompt.length() > 500) {
            throw new IllegalArgumentException("L’énoncé doit contenir de 1 à 500 caractères.");
        }
        checkType(type);
        for (Reponse answer : answers) {
            checkType(answer.getType());
        }
        if (!playable()) {
            throw new IllegalArgumentException("Indiquez 2 à 4 réponses distinctes et une seule réponse correcte.");
        }
    }

    private void checkType(String value) {
        if (value.isBlank() || value.length() > 50) {
            throw new IllegalArgumentException("Type de question ou de réponse invalide.");
        }
    }

    // On compare le contenu : relire la même question en base crée un nouvel objet Java.
    @Override
    public boolean equals(Object other) {
        if (!(other instanceof Question)) {
            return false;
        }
        Question question = (Question) other;
        return id == question.id && Objects.equals(type, question.type) && Objects.equals(prompt, question.prompt)
            && Objects.equals(topicId, question.topicId) && Objects.equals(explanation, question.explanation)
            && answers.equals(question.answers);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, type, prompt, topicId, explanation, answers);
    }

}
