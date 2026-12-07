package com.cyberquest;

import java.io.BufferedReader;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

/** Accès JDBC au schéma d’Aisya. Aucune création de table au démarrage. */
class BDD {
    static class Theme {
        private int id;
        private String label;

        Theme(int id, String label) {
            this.id = id;
            this.label = label;
        }

        int getId() { return id; }
        String getLabel() { return label; }

        @Override
        public String toString() {
            return label;
        }
    }

    static class Sujet {
        private int id;
        private Theme theme;
        private String label;

        Sujet(int id, Theme theme, String label) {
            this.id = id;
            this.theme = theme;
            this.label = label;
        }

        int getId() { return id; }
        Theme getTheme() { return theme; }

        @Override
        public String toString() {
            if (theme == null) {
                return label;
            }
            return theme.getLabel() + " — " + label;
        }
    }

    static class BanqueQuestions {
        private List<Theme> themes;
        private List<Sujet> topics;
        private List<Question> questions;

        BanqueQuestions(List<Theme> themes, List<Sujet> topics, List<Question> questions) {
            this.themes = List.copyOf(themes);
            this.topics = List.copyOf(topics);
            this.questions = List.copyOf(questions);
        }

        List<Theme> getThemes() { return themes; }
        List<Sujet> getTopics() { return topics; }
        List<Question> getQuestions() { return questions; }
    }

    static class ResultatImport {
        private BanqueQuestions bank;
        private int added;
        private int duplicates;

        ResultatImport(BanqueQuestions bank, int added, int duplicates) {
            this.bank = bank;
            this.added = added;
            this.duplicates = duplicates;
        }

        BanqueQuestions getBank() { return bank; }
        int getAdded() { return added; }
        int getDuplicates() { return duplicates; }
    }

    private Connection connect() throws SQLException, IOException {
        Properties file = new Properties();
        Path config = Path.of(System.getProperty("user.home"), ".cyberquest", "database.properties");
        if (Files.isRegularFile(config)) {
            try (BufferedReader reader = Files.newBufferedReader(config)) {
                file.load(reader);
            }
        }
        // Les réglages de la VM peuvent remplacer ceux du fichier sans toucher au code.
        String url = setting(file, "url", "jdbc:mariadb://127.0.0.1:3306/quiz");
        Properties login = new Properties();
        login.setProperty("user", setting(file, "user", "quizz_user"));
        login.setProperty("password", setting(file, "password", ""));
        login.setProperty("connectTimeout", "5000");
        login.setProperty("socketTimeout", "10000");
        return DriverManager.getConnection(url, login);
    }

    private static String setting(Properties file, String name, String fallback) {
        return System.getenv().getOrDefault("CYBERQUEST_DB_" + name.toUpperCase(java.util.Locale.ROOT), file.getProperty(name, fallback));
    }

    BanqueQuestions load() throws SQLException, IOException {
        try (Connection c = connect()) {
            return load(c);
        }
    }

    private BanqueQuestions load(Connection c) throws SQLException {
        List<Theme> themes = new ArrayList<>();
        List<Sujet> topics = new ArrayList<>();
        List<Question> questions = new ArrayList<>();
        try (Statement s = c.createStatement(); ResultSet rows = s.executeQuery("SELECT idTheme, nomTheme FROM theme ORDER BY ordre")) {
            while (rows.next()) {
                themes.add(new Theme(rows.getInt(1), rows.getString(2)));
            }
        }
        try (Statement s = c.createStatement(); ResultSet rows = s.executeQuery("""
                SELECT s.idSujet, s.themeId, s.nomSujet FROM sujet s JOIN theme t ON t.idTheme = s.themeId
                ORDER BY t.ordre, s.ordre, s.idSujet
                """)) {
            while (rows.next()) {
                int themeId = rows.getInt(2);
                topics.add(new Sujet(rows.getInt(1), findTheme(themes, themeId), rows.getString(3)));
            }
        }
        try (Statement s = c.createStatement(); ResultSet rows = s.executeQuery("""
                SELECT q.idQuestion, q.typeQuestion, q.enonce, q.sujetId, q.explication,
                       r.idReponse, r.typeReponse, r.contenu, r.valide
                FROM question q LEFT JOIN sujet s ON s.idSujet = q.sujetId
                LEFT JOIN theme t ON t.idTheme = s.themeId
                LEFT JOIN reponse r ON r.questionId = q.idQuestion
                ORDER BY t.ordre IS NULL, t.ordre, s.ordre, s.idSujet, q.niveau, q.idQuestion, r.idReponse
                """)) {
            // La jointure donne une ligne par réponse. On regroupe les lignes de la même question.
            boolean hasRow = rows.next();
            while (hasRow) {
                int id = rows.getInt(1);
                String type = rows.getString(2);
                String prompt = rows.getString(3);
                Integer topicId = rows.getObject(4, Integer.class);
                String explanation = rows.getString(5);
                List<Reponse> answers = new ArrayList<>();
                do {
                    if (rows.getObject(6) != null) {
                        answers.add(new Reponse(rows.getString(7), rows.getString(8), rows.getBoolean(9)));
                    }
                    hasRow = rows.next();
                } while (hasRow && rows.getInt(1) == id);
                questions.add(new Question(id, type, prompt, topicId, explanation, answers));
            }
        }
        return new BanqueQuestions(themes, topics, questions);
    }

    private Theme findTheme(List<Theme> themes, int themeId) throws SQLException {
        for (Theme theme : themes) {
            if (theme.getId() == themeId) {
                return theme;
            }
        }
        throw new SQLException("Thème introuvable : " + themeId);
    }

    BanqueQuestions save(Question question) throws SQLException, IOException {
        question.validate();
        try (Connection c = connect()) {
            c.setAutoCommit(false);
            try {
                write(c, question, null);
                BanqueQuestions banque = load(c);
                c.commit();
                return banque;
            } catch (SQLException | RuntimeException e) {
                annuler(c, e);
                throw e;
            }
        }
    }

    BanqueQuestions delete(int id) throws SQLException, IOException {
        try (Connection c = connect()) {
            c.setAutoCommit(false);
            try {
                // MariaDB supprime aussi les réponses liées grâce à la clé étrangère.
                try (PreparedStatement s = c.prepareStatement("DELETE FROM question WHERE idQuestion = ?")) {
                    s.setInt(1, id);
                    requireExisting(s.executeUpdate() > 0);
                }
                BanqueQuestions banque = load(c);
                c.commit();
                return banque;
            } catch (SQLException | RuntimeException e) {
                annuler(c, e);
                throw e;
            }
        }
    }

    ResultatImport importQuestions(List<Question> questions, String url) throws SQLException, IOException {
        for (Question question : questions) {
            question.validate();
        }
        try (Connection c = connect()) {
            // Si une insertion échoue, on annule tout l’import, pas seulement la dernière question.
            c.setAutoCommit(false);
            try {
                int added = importerQuestions(c, questions, url);
                ResultatImport resultat = new ResultatImport(load(c), added, questions.size() - added);
                c.commit();
                return resultat;
            } catch (SQLException | RuntimeException e) {
                annuler(c, e);
                throw e;
            }
        }
    }

    private int importerQuestions(Connection c, List<Question> questions, String url) throws SQLException {
        int added = 0;
        Integer sourceId = null;
        try (PreparedStatement exists = c.prepareStatement("SELECT 1 FROM question WHERE enonce = ?")) {
            for (Question question : questions) {
                exists.setString(1, question.getPrompt());
                try (ResultSet row = exists.executeQuery()) {
                    if (row.next()) {
                        continue;
                    }
                }
                // Si tout est déjà en base, on ne crée pas de source pour rien.
                if (sourceId == null) {
                    sourceId = source(c, url);
                }
                write(c, question, sourceId);
                added++;
            }
        }
        return added;
    }

    private int source(Connection c, String url) throws SQLException {
        try (PreparedStatement s = c.prepareStatement("INSERT INTO source (nomSource, url) VALUES ('Import web', ?) ON DUPLICATE KEY UPDATE url = url")) {
            s.setString(1, url);
            s.executeUpdate();
        }
        try (PreparedStatement s = c.prepareStatement("SELECT idSource FROM source WHERE url = ?")) {
            s.setString(1, url);
            try (ResultSet row = s.executeQuery()) {
                if (!row.next()) throw new SQLException("Source introuvable.");
                return row.getInt(1);
            }
        }
    }

    private void write(Connection c, Question question, Integer sourceId) throws SQLException {
        int id = question.getId();
        if (id == 0) {
            id = insertQuestion(c, question, sourceId);
        } else {
            updateQuestion(c, question);
            // Les nouvelles réponses remplacent les anciennes dans la même transaction.
            try (PreparedStatement s = c.prepareStatement("DELETE FROM reponse WHERE questionId = ?")) {
                s.setInt(1, id);
                s.executeUpdate();
            }
        }
        insertAnswers(c, id, question.getAnswers());
    }

    private int insertQuestion(Connection c, Question question, Integer sourceId) throws SQLException {
        String sql = "INSERT INTO question (typeQuestion, enonce, sujetId, explication, sourceId) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement s = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            s.setString(1, question.getType());
            s.setString(2, question.getPrompt());
            s.setObject(3, question.getTopicId(), Types.INTEGER);
            s.setString(4, question.getExplanation());
            s.setObject(5, sourceId, Types.INTEGER);
            s.executeUpdate();
            try (ResultSet keys = s.getGeneratedKeys()) {
                if (!keys.next()) {
                    throw new SQLException("Identifiant de question manquant.");
                }
                return keys.getInt(1);
            }
        }
    }

    private void updateQuestion(Connection c, Question question) throws SQLException {
        // On garde la question verrouillée le temps de remplacer ses réponses.
        try (PreparedStatement lock = c.prepareStatement("SELECT idQuestion FROM question WHERE idQuestion = ? FOR UPDATE")) {
            lock.setInt(1, question.getId());
            try (ResultSet row = lock.executeQuery()) {
                requireExisting(row.next());
            }
        }
        try (PreparedStatement s = c.prepareStatement("UPDATE question SET enonce = ?, sujetId = ?, explication = ? WHERE idQuestion = ?")) {
            s.setString(1, question.getPrompt());
            s.setObject(2, question.getTopicId(), Types.INTEGER);
            s.setString(3, question.getExplanation());
            s.setInt(4, question.getId());
            s.executeUpdate();
        }
    }

    private void insertAnswers(Connection c, int questionId, List<Reponse> answers) throws SQLException {
        try (PreparedStatement s = c.prepareStatement("INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES (?, ?, ?, ?)")) {
            for (Reponse answer : answers) {
                s.setInt(1, questionId);
                s.setString(2, answer.getType());
                s.setString(3, answer.getContenu());
                s.setBoolean(4, answer.isValide());
                s.executeUpdate();
            }
        }
    }

    private static void requireExisting(boolean exists) throws SQLException {
        if (!exists) {
            throw new SQLException("Cette question n’existe plus.", "02000");
        }
    }

    private void annuler(Connection c, Exception erreur) {
        try {
            c.rollback();
        } catch (SQLException e) {
            erreur.addSuppressed(e);
        }
    }
}
