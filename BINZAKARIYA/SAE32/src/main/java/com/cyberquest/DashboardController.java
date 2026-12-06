package com.cyberquest;

import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.fxml.FXML;
import javafx.scene.control.Alert;
import javafx.scene.control.Button;
import javafx.scene.control.ButtonType;
import javafx.scene.control.Label;
import javafx.scene.control.ListView;
import javafx.scene.control.PasswordField;
import javafx.scene.control.TextArea;
import javafx.scene.control.TextField;
import javafx.scene.layout.VBox;

import java.util.ArrayList;
import java.util.Optional;

import javafx.scene.control.TextInputDialog; // Pour recuperer URL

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

    private Quiz monQuiz;
    private int index;
    private int score;
    private boolean answered;

   public void setQuiz(Quiz quiz) {
       this.monQuiz = quiz;

    // Load existing questions from MariaDB
       monQuiz.chargerDepuisBDD();

    // Update the question list in the interface
       rafraichirListeQuestions();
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
            loginMessage.setText("Identifiants incorrects.");
        }
    }

    @FXML private void openAdministration() {
        showOnly(administrationView);
        rafraichirListeQuestions();
        clearQuestionForm();
    }

    @FXML private void logoutAdministration() {
        showOnly(dashboardView);
    }

    @FXML private void startQuiz() {
        if (monQuiz == null || monQuiz.getQuestions().isEmpty()) {
            Alert alert = new Alert(Alert.AlertType.WARNING);
            alert.setTitle("Quiz vide");
            alert.setContentText("Il n'y a aucune question dans la base de données.");
            alert.showAndWait();
            return;
        }
        showOnly(quizView);
        index = 0;
        score = 0;
        showQuestion();
    }

    // --- ADMINISTRATION ---

    @FXML private void selectQuestion() {
        int selected = questionList.getSelectionModel().getSelectedIndex();
        if (selected < 0) return;
        
        Question q = monQuiz.getQuestions().get(selected);
        questionTitle.setText(q.getEnonce());
        
        StringBuilder sb = new StringBuilder();
        for (Reponse r : q.getReponses()) {
            sb.append(r.getContenu()).append("\n");
        }
        questionAnswers.setText(sb.toString().trim());
        
        for (Reponse r : q.getReponses()) {
            if (r.isValide()) {
                questionCorrectAnswer.setText(r.getContenu());
                break;
            }
        }
    }

    @FXML private void newQuestion() {
        clearQuestionForm();
        administrationMessage.setText("Nouvelle question : remplissez le formulaire.");
    }

    @FXML private void saveQuestion() {
        String prompt = questionTitle.getText().trim();
        String answers = questionAnswers.getText().trim();
        String correct = questionCorrectAnswer.getText().trim();

        if (prompt.isEmpty() || answers.isEmpty() || correct.isEmpty()) {
            administrationMessage.setText("Veuillez remplir tous les champs.");
            return;
        }

        Question nouvelleQuestion = new Question("QCM", prompt);

        String[] lignesReponses = answers.split("\n");
        for (String ligne : lignesReponses) {
            if (!ligne.trim().isEmpty()) {
                boolean estValide = ligne.trim().equals(correct);
                nouvelleQuestion.ajouterReponse(new Reponse("QCM", ligne.trim(), estValide));
            }
        }

        monQuiz.ajouterQ(nouvelleQuestion);
	monQuiz.chargerDepuisBDD();
        administrationMessage.setText("Question ajoutée et sauvegardée en BDD !");
        rafraichirListeQuestions();
        clearQuestionForm();
    }

// Import questions from a website
@FXML
private void importerQuestions() {
    javafx.scene.control.TextInputDialog dialog =
        new javafx.scene.control.TextInputDialog("http://");

    dialog.setTitle("Importer un quiz");
    dialog.setHeaderText("Entrez l'adresse du site à importer");
    dialog.setContentText("URL (ex: http://ip/export) :");

    java.util.Optional<String> result = dialog.showAndWait();

    if (result.isPresent() && !result.get().isEmpty()) {
        String url = result.get();

        // Import questions from JSON
        boolean importReussi = monQuiz.importQR(url);

        // Reload questions and answers from MariaDB
        monQuiz.chargerDepuisBDD();
        rafraichirListeQuestions();

        // Display the result of JSON processing
        if (importReussi) {
            administrationMessage.setText(
                "Lecture JSON terminée. " + monQuiz.getQuestions().size()
                + " questions actuellement en BDD."
            );
        } else {
            administrationMessage.setText(
                "Erreur lors de l'import. Vérifiez le terminal."
            );
        }
    }
}

// HABIS

    @FXML private void deleteQuestion() {
        int selected = questionList.getSelectionModel().getSelectedIndex();
        if (selected < 0) {
            administrationMessage.setText("Sélectionnez une question à supprimer.");
            return;
        }

        // --- UTILISATION DE L'ALERTE DE CONFIRMATION (Cours) ---
        Alert alert = new Alert(Alert.AlertType.CONFIRMATION);
        alert.setTitle("Confirmation de suppression");
        alert.setHeaderText("Supprimer la question ?");
        alert.setContentText("Cette action est irréversible.");

        Optional<ButtonType> result = alert.showAndWait();
        if (result.isPresent() && result.get() == ButtonType.OK) {
            Question q = monQuiz.getQuestions().get(selected);
            monQuiz.supprimerQ(q);
            monQuiz.chargerDepuisBDD();
            rafraichirListeQuestions();
            clearQuestionForm();
            administrationMessage.setText("Question supprimée.");
        }
    }

    private void rafraichirListeQuestions() {
        if (monQuiz != null) {
            ArrayList<String> enonces = new ArrayList<>();
            for (Question q : monQuiz.getQuestions()) {
                enonces.add(q.getEnonce());
            }
            questionList.getItems().setAll(enonces);
        }
    }

    private void clearQuestionForm() {
        questionTitle.clear();
        questionAnswers.clear();
        questionCorrectAnswer.clear();
        questionList.getSelectionModel().clearSelection();
    }
   
  // REPONSE
@FXML
private void supprimerReponseSelectionnee() {
    // 1. Vérifier qu'une question est sélectionnée
    int selectedQuestion = questionList.getSelectionModel().getSelectedIndex();
    if (selectedQuestion < 0) {
        administrationMessage.setText("Sélectionnez d'abord une question.");
        return;
    }

    // 2. Récupérer la question
    Question q = monQuiz.getQuestions().get(selectedQuestion);

    // 3. Trouver la ligne sélectionnée dans la TextArea
    String texteSelectionne = questionAnswers.getSelectedText();
    if (texteSelectionne == null || texteSelectionne.trim().isEmpty()) {
        administrationMessage.setText("Sélectionnez une ligne de réponse dans le champ de texte.");
        return;
    }

    // 4. Chercher la réponse correspondante dans la question
    Reponse reponseASupprimer = null;
    for (Reponse r : q.getReponses()) {
        if (r.getContenu().equals(texteSelectionne.trim())) {
            reponseASupprimer = r;
            break;
        }
    }

    if (reponseASupprimer == null) {
        administrationMessage.setText("Réponse introuvable. Assurez-vous qu'elle est bien enregistrée en BDD.");
        return;
    }

    // 5. Demander confirmation (comme pour la suppression de question)
    Alert alert = new Alert(Alert.AlertType.CONFIRMATION);
    alert.setTitle("Supprimer la réponse");
    alert.setHeaderText("Supprimer : " + reponseASupprimer.getContenu() + " ?");
    alert.setContentText("Cette action est irréversible.");

    Optional<ButtonType> result = alert.showAndWait();
    if (result.isPresent() && result.get() == ButtonType.OK) {
        // 6. Appeler la méthode de la BDD (celle que tu as déjà)
        monQuiz.getBdd().supprimerR(reponseASupprimer);
        
        // 7. Mettre à jour l'affichage
        monQuiz.chargerDepuisBDD();
        selectQuestion(); // Recharge les données de la question
        administrationMessage.setText("Réponse supprimée de la BDD.");
    }
} 


// FIN REPONSE



    // --- QUIZ ---

    private void showQuestion() {
        Question q = monQuiz.getQuestions().get(index);
        quizProgress.setText("QUESTION " + (index + 1) + " / " + monQuiz.getQuestions().size());
        quizQuestion.setText(q.getEnonce());
        
        Button[] buttons = {answerA, answerB, answerC, answerD};
        ArrayList<Reponse> reponses = q.getReponses();
        
        for (int i = 0; i < buttons.length; i++) {
            if (i < reponses.size()) {
                buttons[i].setText((char) ('A' + i) + "    " + reponses.get(i).getContenu());
                buttons[i].setDisable(false);
                buttons[i].setVisible(true);
                buttons[i].getStyleClass().removeAll("answer-correct", "answer-wrong");
            } else {
                buttons[i].setVisible(false);
            }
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
        
        Question q = monQuiz.getQuestions().get(index);
        ArrayList<Reponse> reponses = q.getReponses();
        Button[] buttons = {answerA, answerB, answerC, answerD};
        
        for (Button button : buttons) button.setDisable(true);
        
        Reponse reponseChoisie = reponses.get(choice);
        
        if (monQuiz.verifierReponse(q, reponseChoisie)) {
            score++;
            buttons[choice].getStyleClass().add("answer-correct");
            quizFeedback.setText("Bonne réponse !");
        } else {
            buttons[choice].getStyleClass().add("answer-wrong");
            for (int i = 0; i < reponses.size(); i++) {
                if (reponses.get(i).isValide()) {
                    buttons[i].getStyleClass().add("answer-correct");
                    break;
                }
            }
            quizFeedback.setText("Mauvaise réponse.");
        }
        
        nextButton.setVisible(true);
        nextButton.setManaged(true);
        nextButton.setText(index == monQuiz.getQuestions().size() - 1 ? "Voir mon score" : "Continuer");
    }

    @FXML private void nextQuestion() {
        if (!answered) return;
        index++;
        if (index >= monQuiz.getQuestions().size()) {
            Alert alert = new Alert(Alert.AlertType.INFORMATION);
            alert.setTitle("Quiz terminé");
            alert.setHeaderText("Votre score : " + score + " / " + monQuiz.getQuestions().size());
            alert.showAndWait();
            goHome();
        } else {
            showQuestion();
        }
    }

    private void showOnly(VBox view) {
        VBox[] views = {dashboardView, quizView, loginView, administrationView};
        for (VBox candidate : views) {
            boolean active = candidate == view;
            candidate.setVisible(active);
            candidate.setManaged(active);
        }
    }
	@FXML
private void modifierQuestion() {
    // 1. Vérifier qu'une question est sélectionnée
    int selected = questionList.getSelectionModel().getSelectedIndex();
    if (selected < 0) {
        administrationMessage.setText("Sélectionnez une question à modifier.");
        return;
    }

    // 2. Récupérer la question
    Question q = monQuiz.getQuestions().get(selected);

    // 3. Récupérer les nouvelles valeurs
    String nouvelEnonce = questionTitle.getText().trim();
    String nouvellesReponses = questionAnswers.getText().trim();
    String nouvelleCorrecte = questionCorrectAnswer.getText().trim();

    if (nouvelEnonce.isEmpty() || nouvellesReponses.isEmpty() || nouvelleCorrecte.isEmpty()) {
        administrationMessage.setText("Veuillez remplir tous les champs.");
        return;
    }

    // 4. Mettre à jour l'énoncé dans la BDD
    monQuiz.getBdd().setEnonceQ(q.getId(), nouvelEnonce);

    // 5. Mettre à jour les réponses (supprimer les anciennes, ajouter les nouvelles)
    // On supprime d'abord les anciennes réponses de cette question
    for (Reponse r : q.getReponses()) {
        monQuiz.getBdd().supprimerR(r);
    }

    // On ajoute les nouvelles réponses
    String[] lignes = nouvellesReponses.split("\n");
    for (String ligne : lignes) {
        if (!ligne.trim().isEmpty()) {
            boolean estValide = ligne.trim().equals(nouvelleCorrecte);
            Reponse nouvelleRep = new Reponse("QCM", ligne.trim(), estValide);
            monQuiz.getBdd().ajouterR(nouvelleRep, q.getId());
        }
    }

    // 6. Recharger et rafraîchir
    monQuiz.chargerDepuisBDD();
    rafraichirListeQuestions();
    administrationMessage.setText("Question modifiée avec succès !");
}
}
