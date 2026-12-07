package com.cyberquest;
import java.sql.*;
import java.util.ArrayList;

public class BDD {
    private String url = System.getenv("CYBERQUEST_DB_URL");
    private String utilisateur = System.getenv("CYBERQUEST_DB_USER");
    private String motDePasse = System.getenv("CYBERQUEST_DB_PASSWORD");
    private Connection conn;
  
    public Connection getConnection() throws SQLException {
        if (conn == null || conn.isClosed()) {
            conn = DriverManager.getConnection(url, utilisateur, motDePasse);
        }
        return conn;
    }
  
    public boolean existeQuestion(String enonce) {
        String sql = "SELECT idQuestion FROM question WHERE enonce = ?";
        try (PreparedStatement pstmt = getConnection().prepareStatement(sql)) {
            pstmt.setString(1, enonce);
            ResultSet rs = pstmt.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
            return false;
        }
    }
  
    public void ajouterQ(Question q) {
        if (existeQuestion(q.getEnonce())) {
            System.out.println("Question déjà présente, ignorée : " + q.getEnonce());
            return;
        }
        
        String sql = "INSERT INTO question (typeQuestion, enonce) VALUES (?, ?)";
        try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
            prepState.setString(1, q.getType());
            prepState.setString(2, q.getEnonce());
            prepState.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
            return;
        }
        q.setId(dernierId());
        for (Reponse r : q.getReponses()) {
            ajouterR(r, q.getId());
        }
    }

    public void supprimerQ(Question q) {
        String sql = "DELETE FROM question WHERE idQuestion = ?";
        try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
            prepState.setInt(1, q.getId());
            prepState.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }
  
    public ArrayList<Question> getQuestions() {
        ArrayList<Question> liste = new ArrayList<>();
        String sql = "SELECT idQuestion, typeQuestion, enonce FROM question ORDER BY idQuestion";
        try (PreparedStatement pstmt = getConnection().prepareStatement(sql)) {
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Question q = new Question(rs.getString("typeQuestion"), rs.getString("enonce"));
                q.setId(rs.getInt("idQuestion"));
                liste.add(q);
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        for (Question q : liste) {
            chargerReponses(q);
        }
        return liste;
    }

    public void ajouterR(Reponse r, int idQuestion) {
        String sql = "INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES (?, ?, ?, ?)";
        try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
            prepState.setInt(1, idQuestion);
            prepState.setString(2, r.getType());
            prepState.setString(3, r.getContenu());
            prepState.setBoolean(4, r.isValide());
            prepState.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
            return;
        }
        r.setId(dernierId());
    }

    private int dernierId() {
        String sql = "SELECT LAST_INSERT_ID() AS id";
        try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
            ResultSet rs = prepState.executeQuery();
            if (rs.next()) {
                return rs.getInt("id");
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        return -1;
    }
  
    private void chargerReponses(Question q) {
        String sql = "SELECT idReponse, typeReponse, contenu, valide FROM reponse WHERE questionId = ? ORDER BY idReponse";
        try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
            prepState.setInt(1, q.getId());
            ResultSet rs = prepState.executeQuery();
            while (rs.next()) {
                Reponse r = new Reponse(rs.getString("typeReponse"), rs.getString("contenu"), rs.getBoolean("valide"));
                r.setId(rs.getInt("idReponse"));
                q.ajouterReponse(r);
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }
	    // ==========================================
    // NOUVELLES MÉTHODES POUR EXPLOITER AISHA
    // ==========================================

    // --- THEMES ET SUJETS ---
    
    /* Retourne la liste des thèmes (id, nom) */
    public void afficherThemes() {
        String sql = "SELECT idTheme, nomTheme FROM theme ORDER BY ordre";
        try (PreparedStatement pstmt = getConnection().prepareStatement(sql)) {
            ResultSet rs = pstmt.executeQuery();
            System.out.println("--- THÈMES ---");
            while (rs.next()) {
                System.out.println(rs.getInt("idTheme") + " : " + rs.getString("nomTheme"));
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    // --- LIAISON QUESTION / SUJET ---
    
    /* Ajoute une question en la liant à un sujet */
    public void ajouterQAvecSujet(Question q, int sujetId) {
        if (existeQuestion(q.getEnonce())) {
            System.out.println("Question déjà présente, ignorée.");
            return;
        }
        String sql = "INSERT INTO question (typeQuestion, enonce, sujetId) VALUES (?, ?, ?)";
        try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
            prepState.setString(1, q.getType());
            prepState.setString(2, q.getEnonce());
            prepState.setInt(3, sujetId);
            prepState.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
            return;
        }
        q.setId(dernierId());
        for (Reponse r : q.getReponses()) {
            ajouterR(r, q.getId());
        }
    }

    // --- GESTION DES RÉPONSES ---

    /* Supprime une réponse spécifique */
    public void supprimerR(Reponse r) {
        String sql = "DELETE FROM reponse WHERE idReponse = ?";
        try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
            prepState.setInt(1, r.getId());
            prepState.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    /* Change le statut d'une réponse (vrai/faux) */
    public void setValideR(int idReponse, boolean valide) {
        String sql = "UPDATE reponse SET valide = ? WHERE idReponse = ?";
        try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
            prepState.setBoolean(1, valide);
            prepState.setInt(2, idReponse);
            prepState.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    // --- GESTION DU JOUEUR ET DES SCORES ---

    /* Crée un joueur et retourne son ID */
    public int creerJoueur(String pseudo) {
        // On génère un identifiant unique de 32 caractères (comme demandé par Aisha)
        String identifiant = java.util.UUID.randomUUID().toString().replace("-", "");
        String sql = "INSERT INTO joueur (identifiant) VALUES (?)";
        try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
            prepState.setString(1, identifiant);
            prepState.executeUpdate();
            return dernierId();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
            return -1;
        }
    }

    /* Enregistre le score d'un joueur pour un sujet donné */
    public void enregistrerScore(int joueurId, int sujetId, int score) {
        // On vérifie si une ligne existe déjà pour ce joueur et ce sujet
        String sqlCheck = "SELECT * FROM quizValide WHERE joueurId = ? AND sujetId = ? AND niveau = 1";
        try (PreparedStatement pstmt = getConnection().prepareStatement(sqlCheck)) {
            pstmt.setInt(1, joueurId);
            pstmt.setInt(2, sujetId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                // Mise à jour si le nouveau score est meilleur
                int ancienScore = rs.getInt("meilleurScore");
                if (score > ancienScore) {
                    String sqlUpdate = "UPDATE quizValide SET meilleurScore = ? WHERE joueurId = ? AND sujetId = ? AND niveau = 1";
                    try (PreparedStatement updateStmt = getConnection().prepareStatement(sqlUpdate)) {
                        updateStmt.setInt(1, score);
                        updateStmt.setInt(2, joueurId);
                        updateStmt.setInt(3, sujetId);
                        updateStmt.executeUpdate();
                    }
                }
            } else {
                // Insertion si c'est la première fois
                String sqlInsert = "INSERT INTO quizValide (joueurId, sujetId, niveau, valide, meilleurScore) VALUES (?, ?, 1, ?, ?)";
                try (PreparedStatement insertStmt = getConnection().prepareStatement(sqlInsert)) {
                    insertStmt.setInt(1, joueurId);
                    insertStmt.setInt(2, sujetId);
                    insertStmt.setBoolean(3, score >= 50); // Considéré comme validé si >= 50%
                    insertStmt.setInt(4, score);
                    insertStmt.executeUpdate();
                }
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }
	    // ==========================================
    // MÉTHODES DE MODIFICATION (SET)
    // ==========================================

    /* Modifie le type de la question. */
    public void setTypeQ(int id, String type) {
        modifierTexte("UPDATE question SET typeQuestion = ? WHERE idQuestion = ?", type, id);
    }
  
    /* Modifie l'énoncé de la question. */
    public void setEnonceQ(int id, String enonce) {
        modifierTexte("UPDATE question SET enonce = ? WHERE idQuestion = ?", enonce, id);
    }
  
    /* Modifie le type de la réponse. */
    public void setTypeR(int id, String type) {
        modifierTexte("UPDATE reponse SET typeReponse = ? WHERE idReponse = ?", type, id);
    }
  
    /* Modifie le contenu de la réponse. */
    public void setContenuR(int id, String contenu) {
        modifierTexte("UPDATE reponse SET contenu = ? WHERE idReponse = ?", contenu, id);
    }

    /* Méthode interne pour exécuter un UPDATE simple */
    private void modifierTexte(String sql, String valeur, int id) {
        try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
            prepState.setString(1, valeur);
            prepState.setInt(2, id);
            prepState.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }
}
