package com.cyberquest;

import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.fxml.FXML;
import javafx.scene.control.Alert;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.control.ListView;
import javafx.scene.control.PasswordField;
import javafx.scene.control.TextArea;
import javafx.scene.control.TextField;
import javafx.scene.layout.VBox;

import java.util.ArrayList;
import java.util.List;

public class DashboardController {
    @FXML private VBox dashboardView;
    @FXML private VBox quizView;
    @FXML private VBox loginView;
    @FXML private VBox administrationView;

    @FXML private Label quizProgress;
    @FXML private Label quizQuestion;
    @FXML private Label quizFeedback;
    @FXML private Button answerA;
    @FXML private Button answerB;
    @FXML private Button answerC;
    @FXML private Button answerD;
    @FXML private Button nextButton;

    @FXML private TextField loginUsername;
    @FXML private PasswordField loginPassword;
    @FXML private Label loginMessage;

    @FXML private ListView<String> questionList;
    @FXML private TextField questionTitle;
    @FXML private TextArea questionAnswers;
    @FXML private TextField questionCorrectAnswer;
    @FXML private Label administrationMessage;

    private record Question(String prompt, List<String> options, int correct, String explanation) {}
    private record ManagedQuestion(String prompt, String answers, String correctAnswer) {}

    private final List<Question> samples = List.of(
        new Question("Pourquoi utiliser un mot de passe différent pour chaque compte ?",
            List.of("Pour ralentir le navigateur", "Pour limiter les conséquences d'une fuite", "Pour recevoir moins de messages", "Pour partager ses accès"), 1,
            "Un mot de passe unique limite les dégâts si un service est compromis."),
        new Question("Quel signe peut indiquer un courriel de phishing ?",
            List.of("Une demande urgente de mot de passe", "Un expéditeur connu", "Une pièce jointe attendue", "Un objet bien rédigé"), 0,
            "Une demande urgente d'informations sensibles est un signal d'alerte."),
        new Question("À quoi sert l'authentification multifacteur ?",
            List.of("À accélérer Internet", "À remplacer les sauvegardes", "À ajouter une preuve d'identité", "À éviter les mises à jour"), 2,
            "Un facteur supplémentaire renforce la protection du compte.")
    );

    private final ObservableList<ManagedQuestion> managedQuestions = FXCollections.observableArrayList(
        new ManagedQuestion("Pourquoi utiliser un mot de passe différent pour chaque compte ?",
            "Pour ralentir le navigateur|Pour limiter les conséquences d'une fuite|Pour recevoir moins de messages|Pour partager ses accès",
            "Pour limiter les conséquences d'une fuite"),
        new ManagedQuestion("Quel signe peut indiquer un courriel de phishing ?",
            "Une demande urgente de mot de passe|Un expéditeur connu|Une pièce jointe attendue|Un objet bien rédigé",
            "Une demande urgente de mot de passe")
    );

    private int index;
    private int score;
    private boolean answered;
    private int editingIndex = -1;

    @FXML private void startQuiz() {
        showOnly(quizView);
        index = 0;
        score = 0;
        showQuestion();
    }

    @FXML private void goHome() {
        showOnly(dashboardView);
    }

    @FXML private void showAdministration() {
        showOnly(loginView);
        loginUsername.clear();
        loginPassword.clear();
        loginMessage.setText("Identifiants de démonstration : admin / admin");
    }

    @FXML private void login() {
        if ("admin".equals(loginUsername.getText()) && "admin".equals(loginPassword.getText())) {
            openAdministration();
        } else {
            loginMessage.setText("Identifiants incorrects. Utilisez admin / admin pour le prototype.");
        }
    }

    @FXML private void openAdministration() {
        showOnly(administrationView);
        refreshQuestionList();
        clearQuestionForm();
    }

    @FXML private void logoutAdministration() {
        showOnly(dashboardView);
    }

    @FXML private void selectQuestion() {
        int selected = questionList.getSelectionModel().getSelectedIndex();
        if (selected < 0 || selected >= managedQuestions.size()) return;
        editingIndex = selected;
        ManagedQuestion question = managedQuestions.get(selected);
        questionTitle.setText(question.prompt());
        questionAnswers.setText(question.answers().replace("|", "\n"));
        questionCorrectAnswer.setText(question.correctAnswer());
        administrationMessage.setText("Question sélectionnée. Vous pouvez la modifier.");
    }

    @FXML private void newQuestion() {
        editingIndex = -1;
        clearQuestionForm();
        administrationMessage.setText("Nouvelle question : remplissez le formulaire puis cliquez sur Enregistrer.");
    }

    @FXML private void saveQuestion() {
        String prompt = questionTitle.getText().trim();
        String answers = questionAnswers.getText().trim();
        String correct = questionCorrectAnswer.getText().trim();

        if (prompt.isEmpty() || answers.isEmpty() || correct.isEmpty()) {
            administrationMessage.setText("Veuillez remplir tous les champs.");
            return;
        }

        String normalizedAnswers = answers.replace("\r\n", "\n").replace("\r", "\n").replace("\n", "|");
        ManagedQuestion question = new ManagedQuestion(prompt, normalizedAnswers, correct);
        if (editingIndex >= 0 && editingIndex < managedQuestions.size()) {
            managedQuestions.set(editingIndex, question);
            administrationMessage.setText("Question modifiée.");
        } else {
            managedQuestions.add(question);
            administrationMessage.setText("Question ajoutée.");
        }
        refreshQuestionList();
        clearQuestionForm();
    }

    @FXML private void deleteQuestion() {
        int selected = questionList.getSelectionModel().getSelectedIndex();
        if (selected < 0 || selected >= managedQuestions.size()) {
            administrationMessage.setText("Sélectionnez une question à supprimer.");
            return;
        }
        managedQuestions.remove(selected);
        refreshQuestionList();
        clearQuestionForm();
        administrationMessage.setText("Question supprimée du prototype local.");
    }

    private void refreshQuestionList() {
        questionList.getItems().setAll(managedQuestions.stream().map(ManagedQuestion::prompt).toList());
    }

    private void clearQuestionForm() {
        editingIndex = -1;
        questionTitle.clear();
        questionAnswers.clear();
        questionCorrectAnswer.clear();
        questionList.getSelectionModel().clearSelection();
    }

    private void showOnly(VBox view) {
        VBox[] views = {dashboardView, quizView, loginView, administrationView};
        for (VBox candidate : views) {
            boolean active = candidate == view;
            candidate.setVisible(active);
            candidate.setManaged(active);
        }
    }

    private void showQuestion() {
        Question q = samples.get(index);
        quizProgress.setText("QUESTION " + (index + 1) + " / " + samples.size());
        quizQuestion.setText(q.prompt());
        Button[] buttons = {answerA, answerB, answerC, answerD};
        for (int i = 0; i < buttons.length; i++) {
            buttons[i].setText((char) ('A' + i) + "    " + q.options().get(i));
            buttons[i].setDisable(false);
            buttons[i].getStyleClass().removeAll("answer-correct", "answer-wrong");
        }
        quizFeedback.setText("Choisissez une réponse.");
        nextButton.setVisible(false);
        nextButton.setManaged(false);
        answered = false;
    }

    @FXML private void chooseA() { check(0); }
    @FXML private void chooseB() { check(1); }
    @FXML private void chooseC() { check(2); }
    @FXML private void chooseD() { check(3); }

    private void check(int choice) {
        if (answered) return;
        answered = true;
        Question q = samples.get(index);
        Button[] buttons = {answerA, answerB, answerC, answerD};
        for (Button button : buttons) button.setDisable(true);
        buttons[q.correct()].getStyleClass().add("answer-correct");
        if (choice == q.correct()) {
            score++;
            quizFeedback.setText("Bonne réponse ! " + q.explanation());
        } else {
            buttons[choice].getStyleClass().add("answer-wrong");
            quizFeedback.setText("Pas tout à fait. " + q.explanation());
        }
        nextButton.setVisible(true);
        nextButton.setManaged(true);
        nextButton.setText(index == samples.size() - 1 ? "Voir mon score" : "Continuer");
    }

    @FXML private void nextQuestion() {
        if (!answered) return;
        index++;
        if (index >= samples.size()) {
            Alert alert = new Alert(Alert.AlertType.INFORMATION);
            alert.setTitle("Quiz terminé");
            alert.setHeaderText("Votre score : " + score + " / " + samples.size());
            alert.setContentText("Cette démonstration utilise des questions locales. MariaDB sera reliée plus tard.");
            alert.showAndWait();
            goHome();
        } else {
            showQuestion();
        }
    }
}
