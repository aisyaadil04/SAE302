import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.URL;
import java.net.URLConnection;
import org.json.JSONArray;
import org.json.JSONObject;

public class Quiz {
    private String titre;
    private ArrayList<Question> questions;

    public Quiz(String titre){
        this.titre = titre;
        this.questions = new ArrayList<>;
    }

    public void ajouterQ(Question q){
        this.questions.add(q);
        //A remplacer par la méthode BDD
    };
    public void supprimerQ(Question q){
        this.questions.remove(q);
        //A remplacer par la méthode BDD
    };
    
    public void afficher(){
        System.out.println("Quiz:" + " " + this.titre + " " + "Questions:" + " " + this.questions); 
    };
    public void lancer();
  
    public String getTitre(){
        return titre;
    }

    public ArrayList<Question> getQuestions(){
        return questions;
    }

    public void setTitre(String titre){
        this.titre = titre;
    }

    public void importQR(String urlDuSite) {
        try {
            // 1. Création de l'URL (Page 18 du cours)
            URL u;
            try{
                u = new URL(urlDuSite);
            } catch (MalformedURLException e) {
                e.printStackTrace();
                u = null;
            }

            // 2. Ouverture de la connexion (Page 17 du cours)
            try {
                URLConnection c = u.openConnection();
                c.setConnectTimeout(60000); // Temps max pour se connecter
                c.setReadTimeout(60000);    // Temps max pour lire
                System.out.println("Connexion JAVA réussie");
            }
            // 3. Lecture du flux (Page 16 du cours)
            BufferedReader in = new BufferedReader(
                new InputStreamReader(c.getInputStream(), "UTF-8")
            );

            // 4. On lit la réponse et on la met dans un StringBuilder (Page 3 du cours)
            StringBuilder sb = new StringBuilder();
            String inputLine;
            while ((inputLine = in.readLine()) != null) {
                sb.append(inputLine);
            }
            in.close(); // Il faut bien fermer le flux de lecture (Page 16)

            // 5. On transforme le texte en objet JSON (Page 10 du cours)
            String jsonText = sb.toString();
            JSONObject json = new JSONObject(jsonText);

            // 6. On parcourt le tableau "quiz" (Page 11 du cours)
            JSONArray tableauQuestions = json.getJSONArray("quiz");
            
            for (int i = 0; i < tableauQuestions.length(); i++) {
                JSONObject jsonQuestion = tableauQuestions.getJSONObject(i);
                
                // On extrait les données
                String type = jsonQuestion.getString("type");
                String enonce = jsonQuestion.getString("enonce");
                
                // On crée notre objet Question
                Question q = new Question(type, enonce);
                this.ajouterQ(q); // On l'ajoute au quiz !
            }

            System.out.println("Importation réussie : " + tableauQuestions.length() + " questions ajoutées.");

        } catch (Exception e) {
            System.out.println("Erreur lors de l'import : " + e.getMessage());
        }
    }
}


