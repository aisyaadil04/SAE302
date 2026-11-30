import java.sql.;
import java.util.ArrayList;

public class BDD {
  // Informations de connexion.
  private String url = "jdbc:mariadb://localhost:3306/quiz";
  private String utilisateur = "quizz_user";
  private String motDePasse = "MDP"; //MDP = mot de passe de connexion au BDD
  private Connection conn;
  
/* Initie la connexion à la BDD (une seule fois, puis la réutilise). */
public Connection getConnection() throws SQLException {
  if (conn == null || conn.isClosed()) {
    conn = DriverManager.getConnection(url, utilisateur, motDePasse);
  }
  return conn;
}
  
// Questions
/* Retourne vrai si une question avec cet énoncé est déjà dans la BDD. */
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
  
/*Ajoute la question puis toutes ses réponses. Si l'énoncé existe déjà (doublon), rien n'est ajouté.*/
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

/* Supprime la question (ses réponses sont supprimées avec : ON DELETE CASCADE). */
public void supprimerQ(Question q) {
  String sql = "DELETE FROM question WHERE idQuestion = ?";
  try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
    prepState.setInt(1, q.getId());
    prepState.executeUpdate();
  } catch (SQLException e) {
    System.out.println(e.getMessage());
  }
}
  
/* Modifie le type de la question. */
public void setTypeQ(int id, String type) {
  modifierTexte("UPDATE question SET typeQuestion = ? WHERE idQuestion = ?", type, id);
}
  
/* Modifie l'énoncé de la question. */
public void setEnonceQ(int id, String enonce) {
  modifierTexte("UPDATE question SET enonce = ? WHERE idQuestion = ?", enonce, id);
}
  
/* Indique que la question numéro idQuestion vient de la source numéro idSource. */
public void setSourceQ(int idQuestion, int idSource) {
  String sql = "UPDATE question SET sourceId = ? WHERE idQuestion = ?";
  try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
    prepState.setInt(1, idSource);
    prepState.setInt(2, idQuestion);
    prepState.executeUpdate();
  } catch (SQLException e) {
    System.out.println(e.getMessage());
  }
}
  
/* Retourne toutes les questions avec leurs réponses. */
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

// Réponses
/* Ajoute une réponse à la question numéro idQuestion (qui est déjà dans la BDD). */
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
  
/* Supprime la réponse. */
public void supprimerR(Reponse r) {
  String sql = "DELETE FROM reponse WHERE idReponse = ?";
  try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
    prepState.setInt(1, r.getId());
    prepState.executeUpdate();
  } catch (SQLException e) {
    System.out.println(e.getMessage());
  }
}
  
/* Modifie le type de la réponse numéro id. */
public void setTypeR(int id, String type) {
  modifierTexte("UPDATE reponse SET typeReponse = ? WHERE idReponse = ?", type, id);
}
  
/* Modifie le contenu de la réponse numéro id. */
public void setContenuR(int id, String contenu) {
  modifierTexte("UPDATE reponse SET contenu = ? WHERE idReponse = ?", contenu, id);
}

// Sources (sites des autres groupes, pour l'import)
/* Enregistre le site d'un autre groupe (adresse de son /export). */
public void ajouterSource(String nom, String urlExport) {
  String sql = "INSERT INTO source (nomSource, url) VALUES (?, ?)";
  try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
    prepState.setString(1, nom);
    prepState.setString(2, urlExport);
    prepState.executeUpdate();
  } catch (SQLException e) {
    System.out.println(e.getMessage());
  }
}
  
/* Retourne les adresses de toutes les sources. */
public ArrayList<String> getUrlsSources() {
  ArrayList<String> urls = new ArrayList<>();
  String sql = "SELECT url FROM source ORDER BY idSource";
  try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
    ResultSet rs = prepState.executeQuery();
    while (rs.next()) {
      urls.add(rs.getString("url"));
    }
  } catch (SQLException e) {
    System.out.println(e.getMessage());
  }
  return urls;
}
  
/* Retourne le numéro de la source ayant cette adresse, ou -1 si elle n'existe pas. */
public int getIdSource(String urlExport) {
  String sql = "SELECT idSource FROM source WHERE url = ?";
  try (PreparedStatement prepState = getConnection().prepareStatement(sql)) {
    prepState.setString(1, urlExport);
    ResultSet rs = prepState.executeQuery();
    if (rs.next()) {
      return rs.getInt("idSource");
    }
  } catch (SQLException e) {
    System.out.println(e.getMessage());
  }
  return -1;
}

// Méthodes internes
/* Retourne le numéro automatique donné par la BDD au dernier INSERT de cette connexion. */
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
  
/* Ajoute à la question q ses réponses lues dans la BDD. */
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
  
/* Exécute un UPDATE de la forme : UPDATE ... SET colonne = ? WHERE id = ?. */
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
