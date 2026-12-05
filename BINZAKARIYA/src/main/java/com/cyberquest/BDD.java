package com.cyberquest;
import java.sql.*;
import java.util.ArrayList;

public class BDD {
    private String url = "jdbc:mariadb://localhost:3306/quiz";
    private String utilisateur = "quizz_user";
    private String motDePasse = "MDP";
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
}
