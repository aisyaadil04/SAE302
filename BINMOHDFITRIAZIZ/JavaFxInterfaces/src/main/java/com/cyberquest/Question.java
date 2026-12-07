package com.cyberquest;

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
        this.answers = List.copyOf(answers);
    }

    int getId() { return id; }
    String getType() { return type; }
    String getPrompt() { return prompt; }
    Integer getTopicId() { return topicId; }
    String getExplanation() { return explanation; }
    List<Reponse> getAnswers() { return answers; }

    boolean playable() {
        // L’écran a quatre boutons au maximum et le joueur ne peut choisir qu’une réponse.
        if (answers.size() < 2 || answers.size() > 4) {
            return false;
        }
        Set<String> seen = new HashSet<>();
        int correctCount = 0;
        for (Reponse answer : answers) {
            if (answer.getText().isBlank() || !seen.add(answer.getText())) {
                return false;
            }
            if (answer.isCorrect()) {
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

    static class Reponse {
        private String type;
        private String text;
        private boolean correct;

        Reponse(String type, String text, boolean correct) {
            this.type = type;
            this.text = text;
            this.correct = correct;
        }

        String getType() { return type; }
        String getText() { return text; }
        boolean isCorrect() { return correct; }

        @Override
        public boolean equals(Object other) {
            if (!(other instanceof Reponse)) {
                return false;
            }
            Reponse answer = (Reponse) other;
            return correct == answer.correct && Objects.equals(type, answer.type) && Objects.equals(text, answer.text);
        }

        @Override
        public int hashCode() {
            return Objects.hash(type, text, correct);
        }
    }
}
