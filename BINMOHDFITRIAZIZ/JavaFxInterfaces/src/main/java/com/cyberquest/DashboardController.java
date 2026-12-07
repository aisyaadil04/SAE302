package com.cyberquest;

import javafx.concurrent.Task;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.layout.VBox;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.concurrent.Callable;
import java.util.function.Consumer;

public class DashboardController {
    @FXML private VBox dashboardView;
    @FXML private VBox quizView;
    @FXML private VBox loginView;
    @FXML private VBox administrationView;
    @FXML private SplitPane questionEditor;
    @FXML private ComboBox<BDD.Theme> quizTheme;
    @FXML private ComboBox<BDD.Theme> adminTheme;
    @FXML private ComboBox<BDD.Sujet> questionTopic;
    @FXML private Button startButton;
    @FXML private Button refreshButton;
    @FXML private Label databaseMessage;
    @FXML private Label questionCount;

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

    @FXML private ListView<Question> questionList;
    @FXML private TextField questionTitle;
    @FXML private TextArea questionAnswers;
    @FXML private TextField questionCorrectAnswer;
    @FXML private TextArea questionExplanation;
    @FXML private Label administrationMessage;

    private BDD.Theme allThemes = new BDD.Theme(0, "Tous les thèmes");
    private BDD.Theme unclassifiedTheme = new BDD.Theme(-1, "Sans thème");
    private BDD.Sujet noTopic = new BDD.Sujet(0, null, "Sans sujet");
    private BDD bdd = new BDD();
    private BDD.BanqueQuestions bank;
    private List<Question> quiz = new ArrayList<>();
    private Question editing;
    private int index;
    private int score;
    private boolean answered;
    private boolean busy;
    private boolean repopulating;
    private boolean editorLaidOut;

    // Une cellule affiche le sujet puis l’énoncé, même si le texte tient sur plusieurs lignes.
    private class CelluleQuestion extends ListCell<Question> {
        private Label content = new Label();

        CelluleQuestion(ListView<Question> view) {
            content.setWrapText(true);
            content.maxWidthProperty().bind(view.widthProperty().subtract(36));
        }

        @Override
        protected void updateItem(Question question, boolean empty) {
            super.updateItem(question, empty);
            if (empty || question == null) {
                setGraphic(null);
                return;
            }
            content.setText(topicFor(question) + "\n" + question.getPrompt());
            setGraphic(content);
        }
    }

    @FXML private void initialize() {
        questionList.setCellFactory(view -> new CelluleQuestion(view));
        questionList.getSelectionModel().selectedItemProperty().addListener((o, old, selected) -> {
            if (selected == null) clearFields();
            else selectQuestion(selected);
        });
        adminTheme.valueProperty().addListener((o, old, theme) -> {
            if (!repopulating) refreshQuestionList();
        });
        quizTheme.valueProperty().addListener((o, old, theme) -> updateQuizAvailability());
        reloadBank();
    }

    @FXML private void reloadBank() {
        run(databaseMessage, "Chargement de la banque de questions…", bdd::load, this::applyBank);
    }

    private void applyBank(BDD.BanqueQuestions loaded) {
        bank = loaded;
        List<BDD.Theme> themes = new ArrayList<>();
        themes.add(allThemes);
        themes.addAll(bank.getThemes());
        for (Question question : bank.getQuestions()) {
            if (question.getTopicId() == null) {
                themes.add(unclassifiedTheme);
                break;
            }
        }
        // On attend que les menus soient prêts avant de refiltrer la liste de l’administration.
        repopulating = true;
        updateThemes(quizTheme, themes);
        updateThemes(adminTheme, themes);
        questionTopic.getItems().setAll(noTopic);
        questionTopic.getItems().addAll(bank.getTopics());
        repopulating = false;
        refreshQuestionList();
        updateQuizAvailability();
    }

    private void updateThemes(ComboBox<BDD.Theme> combo, List<BDD.Theme> themes) {
        BDD.Theme selected = combo.getValue();
        combo.getItems().setAll(themes);
        if (selected != null) {
            for (BDD.Theme theme : themes) {
                if (theme.getId() == selected.getId()) {
                    combo.setValue(theme);
                    return;
                }
            }
        }
        combo.setValue(allThemes);
    }

    private BDD.Sujet topicFor(Question question) {
        Integer topicId = question.getTopicId();
        if (topicId != null) {
            for (BDD.Sujet topic : bank.getTopics()) {
                if (topic.getId() == topicId) {
                    return topic;
                }
            }
        }
        return noTopic;
    }

    private List<Question> questionsFor(BDD.Theme theme) {
        if (bank == null) {
            return new ArrayList<>();
        }
        if (theme == null || theme.getId() == allThemes.getId()) {
            return bank.getQuestions();
        }
        List<Question> matching = new ArrayList<>();
        for (Question question : bank.getQuestions()) {
            if (theme.getId() == unclassifiedTheme.getId()) {
                if (question.getTopicId() == null) {
                    matching.add(question);
                }
            } else {
                BDD.Theme questionTheme = topicFor(question).getTheme();
                if (questionTheme != null && questionTheme.getId() == theme.getId()) {
                    matching.add(question);
                }
            }
        }
        return matching;
    }

    private List<Question> playableQuestions() {
        List<Question> playable = new ArrayList<>();
        for (Question question : questionsFor(quizTheme.getValue())) {
            if (question.playable()) {
                playable.add(question);
            }
        }
        return playable;
    }

    private void updateQuizAvailability() {
        int count = playableQuestions().size();
        startButton.setDisable(busy || count == 0);
        quizTheme.setDisable(busy || bank == null);
        if (!busy && bank != null) {
            databaseMessage.setText(count == 0 ? "Aucune question jouable pour cette sélection."
                : count + (count == 1 ? " question disponible" : " questions disponibles"));
        }
    }

    // On fait les appels à la base et au site en arrière-plan pour ne pas figer la fenêtre.
    private <T> void run(Label status, String loading, Callable<T> work, Consumer<T> success) {
        if (busy) return;
        setBusy(true);
        status.setText(loading);
        Task<T> task = new Task<T>() {
            @Override protected T call() throws Exception { return work.call(); }
        };
        task.setOnSucceeded(event -> {
            setBusy(false);
            success.accept(task.getValue());
        });
        task.setOnFailed(event -> {
            setBusy(false);
            Throwable error = task.getException();
            status.setText(errorMessage(error));
            if (!(error instanceof IllegalArgumentException)) {
                System.err.println("CyberQuest : " + error);
            }
        });
        Thread worker = new Thread(task, "cyberquest-io");
        worker.setDaemon(true);
        worker.start();
    }

    private void setBusy(boolean value) {
        busy = value;
        refreshButton.setDisable(value);
        questionEditor.setDisable(value || bank == null);
        updateQuizAvailability();
    }

    private static String errorMessage(Throwable error) {
        if (error instanceof IllegalArgumentException) return error.getMessage();
        if (error instanceof SQLException) {
            SQLException sql = (SQLException) error;
            if (sql.getErrorCode() == 1062) return "Une question avec cet énoncé existe déjà.";
            if ("02000".equals(sql.getSQLState())) return "Cette question n’existe plus. Rechargez la banque depuis l’accueil.";
            if (sql.getErrorCode() == 1146 || sql.getErrorCode() == 1049) {
                return "Base ou tables introuvables. Installez le schéma, puis rechargez.";
            }
        }
        return "Accès à MariaDB impossible. Vérifiez le serveur et les paramètres, puis réessayez.";
    }

    @FXML private void startQuiz() {
        quiz = playableQuestions();
        if (busy || quiz.isEmpty()) return;
        index = 0;
        score = 0;
        showOnly(quizView);
        showQuestion();
    }

    @FXML private void goHome() { showOnly(dashboardView); }

    @FXML private void showAdministration() {
        showOnly(loginView);
        loginUsername.clear();
        loginPassword.clear();
        loginMessage.setText("");
    }

    @FXML private void login() {
        // Ce compte sert à la démo : il ne protège pas l’administration en production.
        if ("admin".equals(loginUsername.getText()) && "admin".equals(loginPassword.getText())) {
            showOnly(administrationView);
            if (!editorLaidOut) {
                administrationView.getScene().getRoot().layout();
                questionEditor.setDividerPositions(0.42);
                editorLaidOut = true;
            }
            refreshQuestionList();
            administrationMessage.setText(bank == null ? "Banque indisponible. Rechargez-la depuis l’accueil." : "");
        } else {
            loginMessage.setText("Identifiants incorrects.");
        }
    }

    @FXML private void logoutAdministration() { goHome(); }

    private void refreshQuestionList() {
        questionList.getSelectionModel().clearSelection();
        clearFields();
        List<Question> visible = questionsFor(adminTheme.getValue());
        questionList.getItems().setAll(visible);
        questionCount.setText(visible.size() + (visible.size() == 1 ? " question" : " questions"));
        questionEditor.setDisable(busy || bank == null);
    }

    private void selectQuestion(Question question) {
        editing = question;
        questionTitle.setText(question.getPrompt());
        questionTopic.setValue(topicFor(question));
        List<String> answerTexts = new ArrayList<>();
        String correctAnswer = null;
        for (Reponse answer : question.getAnswers()) {
            answerTexts.add(answer.getContenu());
            if (answer.isValide() && correctAnswer == null) {
                correctAnswer = answer.getContenu();
            }
        }
        questionAnswers.setText(String.join("\n", answerTexts));
        questionCorrectAnswer.setText(Objects.toString(correctAnswer, ""));
        questionExplanation.setText(Objects.toString(question.getExplanation(), ""));
        administrationMessage.setText("Question sélectionnée. Modifiez-la puis enregistrez.");
    }

    @FXML private void newQuestion() {
        questionList.getSelectionModel().clearSelection();
        clearFields();
        questionTitle.requestFocus();
        administrationMessage.setText("Nouvelle question : choisissez son sujet et indiquez ses réponses.");
    }

    private void clearFields() {
        editing = null;
        questionTitle.clear();
        questionTopic.setValue(noTopic);
        questionAnswers.clear();
        questionCorrectAnswer.clear();
        questionExplanation.clear();
    }

    @FXML private void saveQuestion() {
        // Sans question sélectionnée, l’identifiant 0 indique à la BDD qu’il faut en créer une.
        int id = editing == null ? 0 : editing.getId();
        String type = editing == null ? "QCM" : editing.getType();
        String correct = questionCorrectAnswer.getText().strip();
        List<Reponse> answers = new ArrayList<>();
        for (String line : questionAnswers.getText().split("\r\n|\r|\n")) {
            String text = line.strip();
            if (!text.isEmpty()) {
                answers.add(new Reponse(answerType(text, type), text, text.equals(correct)));
            }
        }
        String explanation = questionExplanation.getText().strip();
        Question question = new Question(id, type, questionTitle.getText().strip(),
            topicId(questionTopic.getValue()), explanation.isEmpty() ? null : explanation, answers);
        run(administrationMessage, "Enregistrement…", () -> bdd.save(question), loaded -> {
            applyBank(loaded);
            administrationMessage.setText(id == 0 ? "Question ajoutée." : "Question modifiée.");
        });
    }

    // Une réponse dont le texte n’a pas changé garde son type d’origine.
    private String answerType(String text, String defaultType) {
        if (editing != null) {
            for (Reponse answer : editing.getAnswers()) {
                if (answer.getContenu().equals(text)) {
                    return answer.getType();
                }
            }
        }
        return defaultType;
    }

    @FXML private void deleteQuestion() {
        Question q = questionList.getSelectionModel().getSelectedItem();
        if (q == null) {
            administrationMessage.setText("Sélectionnez une question à supprimer.");
            return;
        }
        Alert confirmation = new Alert(Alert.AlertType.CONFIRMATION, q.getPrompt(), ButtonType.CANCEL, ButtonType.OK);
        confirmation.setTitle("Supprimer la question");
        confirmation.setHeaderText("Supprimer définitivement cette question et ses réponses ?");
        if (confirmation.showAndWait().orElse(ButtonType.CANCEL) == ButtonType.OK) {
            run(administrationMessage, "Suppression…", () -> bdd.delete(q.getId()), loaded -> {
                applyBank(loaded);
                administrationMessage.setText("Question supprimée.");
            });
        }
    }

    @FXML private void importQuestions() {
        Dialog<String> dialog = new Dialog<>();
        dialog.setTitle("Importer un quiz");
        dialog.initOwner(administrationView.getScene().getWindow());
        TextField address = new TextField();
        address.setPromptText("https://exemple.fr/export");
        ComboBox<BDD.Sujet> destination = new ComboBox<>();
        destination.getItems().setAll(questionTopic.getItems());
        destination.setValue(noTopic);
        destination.setMaxWidth(Double.MAX_VALUE);
        Label urlLabel = new Label("URL de l’export JSON");
        urlLabel.setLabelFor(address);
        Label topicLabel = new Label("Sujet des questions importées");
        topicLabel.setLabelFor(destination);
        dialog.getDialogPane().setContent(new VBox(8, urlLabel, address, topicLabel, destination));
        dialog.getDialogPane().setPrefWidth(490);
        ButtonType importButton = new ButtonType("Importer", ButtonBar.ButtonData.OK_DONE);
        dialog.getDialogPane().getButtonTypes().setAll(ButtonType.CANCEL, importButton);
        dialog.getDialogPane().lookupButton(importButton).disableProperty().bind(address.textProperty().isEmpty());
        dialog.setResultConverter(button -> button == importButton ? address.getText().strip() : null);
        dialog.showAndWait().ifPresent(url -> {
            Integer topicId = topicId(destination.getValue());
            run(administrationMessage, "Import en cours…", () -> ImportateurQuiz.fetch(bdd, url, topicId), result -> {
                applyBank(result.getBank());
                administrationMessage.setText("Ajoutées : " + result.getAdded() + " · Doublons ignorés : " + result.getDuplicates());
            });
        });
    }

    private Integer topicId(BDD.Sujet topic) {
        if (topic == null || topic.getId() == noTopic.getId()) {
            return null;
        }
        return topic.getId();
    }

    private void showOnly(VBox view) {
        VBox[] vues = {dashboardView, quizView, loginView, administrationView};
        for (VBox candidate : vues) {
            candidate.setVisible(candidate == view);
            candidate.setManaged(candidate == view);
        }
    }

    private Button[] answerButtons() { return new Button[]{answerA, answerB, answerC, answerD}; }

    private void showQuestion() {
        Question q = quiz.get(index);
        BDD.Sujet topic = topicFor(q);
        quizProgress.setText("QUESTION " + (index + 1) + " / " + quiz.size() + " · "
            + (topic.getTheme() == null ? "Sans thème" : topic.getTheme().getLabel()));
        quizQuestion.setText(q.getPrompt());
        List<Reponse> reponses = q.getAnswers();
        Button[] buttons = answerButtons();
        for (int i = 0; i < buttons.length; i++) {
            Button b = buttons[i];
            boolean available = i < reponses.size();
            b.setVisible(available);
            b.setManaged(available);
            b.setDisable(!available);
            b.getStyleClass().removeAll("answer-correct", "answer-wrong");
            if (available) b.setText((char) ('A' + i) + "    " + reponses.get(i).getContenu());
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
        // On ne compte qu’un seul choix par question, même si on clique deux fois.
        if (answered || quiz.isEmpty() || index >= quiz.size()) return;
        Question q = quiz.get(index);
        List<Reponse> answers = q.getAnswers();
        if (choice >= answers.size()) return;
        answered = true;
        Button[] buttons = answerButtons();
        for (Button button : buttons) button.setDisable(true);
        for (int i = 0; i < answers.size(); i++) {
            if (answers.get(i).isValide()) buttons[i].getStyleClass().add("answer-correct");
        }
        boolean correct = answers.get(choice).isValide();
        if (correct) score++;
        else buttons[choice].getStyleClass().add("answer-wrong");
        quizFeedback.setText((correct ? "Bonne réponse !" : "Pas tout à fait.")
            + (q.getExplanation() == null ? "" : " " + q.getExplanation()));
        nextButton.setVisible(true);
        nextButton.setManaged(true);
        nextButton.setText(index == quiz.size() - 1 ? "Voir mon score" : "Continuer");
    }

    @FXML private void nextQuestion() {
        if (!answered) return;
        if (++index >= quiz.size()) {
            Alert alert = new Alert(Alert.AlertType.INFORMATION);
            alert.setTitle("Quiz terminé");
            alert.setHeaderText("Votre score : " + score + " / " + quiz.size());
            alert.showAndWait();
            goHome();
        } else {
            showQuestion();
        }
    }
}
