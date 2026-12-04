import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.URL;
import java.net.URLConnection;
import java.net.MalformedURLException;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONObject;

public class Quiz {
    private String titre;
    private ArrayList<Question> questions;
    private BDD bdd;

    public Quiz(String titre, BDD bdd) {
        this.titre = titre;
        this.questions = new ArrayList<>();
        this.bdd = bdd;
    }

    public void ajouterQ(Question q){
        this.questions.add(q);
        this.bdd.ajouterQ(q);
    }
    
    public void supprimerQ(Question q){
        this.questions.remove(q);
        this.bdd.supprimerQ(q);
    }
    
    public void afficher(){
        System.out.println("Quiz: " + this.titre + " | Questions: " + this.questions); 
    }
    
    public void lancer() {
        // À implémenter plus tard
    }
  
    public String getTitre(){
        return titre;
    }

    public ArrayList<Question> getQuestions(){
        return questions;
    }

    public void setTitre(String titre){
        this.titre = titre;
    }

    public void chargerDepuisBDD() {
        this.questions = this.bdd.getQuestions();
        System.out.println("Chargement depuis la BDD : " + this.questions.size() + " questions.");
    }

    public void importQR(String urlDuSite) {
        try {
            // 1. Création de l'URL
            URL u = new URL(urlDuSite);

            // 2. Ouverture de la connexion
            URLConnection c = u.openConnection();
            c.setConnectTimeout(60000);
            c.setReadTimeout(60000);
            System.out.println("Connexion JAVA réussie");

            // 3. Lecture du flux
            BufferedReader in = new BufferedReader(
                new InputStreamReader(c.getInputStream(), "UTF-8")
            );

            // 4. Lecture du texte
            StringBuilder sb = new StringBuilder();
            String inputLine;
            while ((inputLine = in.readLine()) != null) {
                sb.append(inputLine);
            }
            in.close();

            // 5. Transformation en JSON
            String jsonText = sb.toString();
            JSONObject json = new JSONObject(jsonText);

            // 6. Parcours du tableau "quiz"
            JSONArray tableauQuestions = json.getJSONArray("quiz");
            
            for (int i = 0; i < tableauQuestions.length(); i++) {
                JSONObject jsonQuestion = tableauQuestions.getJSONObject(i);
                
                String type = jsonQuestion.getString("type");
                String enonce = jsonQuestion.getString("enonce");
                
                Question q = new Question(type, enonce);
                this.ajouterQ(q);
            }

            System.out.println("Importation réussie : " + tableauQuestions.length() + " questions ajoutées.");

        } catch (Exception e) {
            System.out.println("Erreur lors de l'import : " + e.getMessage());
        }
    }
}


