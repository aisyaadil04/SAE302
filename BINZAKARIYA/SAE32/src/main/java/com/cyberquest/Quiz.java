package com.cyberquest;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.Scanner;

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
        if (!this.bdd.existeQuestion(q.getEnonce())) {
            this.questions.add(q);
            if (this.bdd != null) { 
                this.bdd.ajouterQ(q);
            }
        }
    }

    public void supprimerQ(Question q){
        if (this.bdd.existeQuestion(q.getEnonce())) {
            this.questions.remove(q);
            if (this.bdd != null) {
                this.bdd.supprimerQ(q);
            }
        }
    }
    
    public void afficher(){
        System.out.println("Quiz: " + this.titre + " | Questions: " + this.questions); 
    }
    
    public boolean verifierReponse(Question q, Reponse reponseChoisie) {
        if (reponseChoisie != null) {
            return reponseChoisie.isValide();
        }
        return false;
    }

    public void lancer() {
        if (this.questions.isEmpty()) {
            System.out.println("Le quiz est vide !");
            return;
        }

        Scanner scanner = new Scanner(System.in);
        int score = 0;

        System.out.println("\n--- DÉBUT DU QUIZ : " + this.titre + " ---");

        for (int i = 0; i < this.questions.size(); i++) {
            Question q = this.questions.get(i);
            System.out.println("\nQuestion " + (i + 1) + " : " + q.getEnonce());
            ArrayList<Reponse> reponses = q.getReponses();
            
            for (int j = 0; j < reponses.size(); j++) {
                System.out.println("  " + (j + 1) + ". " + reponses.get(j).getContenu());
            }

            System.out.print("Votre choix (numéro) : ");
            int choix = scanner.nextInt() - 1;

            if (choix >= 0 && choix < reponses.size()) {
                Reponse reponseChoisie = reponses.get(choix);
                if (verifierReponse(q, reponseChoisie)) {
                    System.out.println("✅ Bonne réponse !");
                    score++;
                } else {
                    System.out.println("❌ Mauvaise réponse.");
                }
            } else {
                System.out.println("Choix invalide, question passée.");
            }
        }

        System.out.println("\n--- FIN DU QUIZ ---");
        System.out.println("Votre score : " + score + " / " + this.questions.size());
        scanner.close();
    }
      
    public String getTitre(){ return titre; }
    public ArrayList<Question> getQuestions(){ return questions; }
    public void setTitre(String titre){ this.titre = titre; }
    public BDD getBdd() {
    	return this.bdd;
    }

    public void chargerDepuisBDD() {
        this.questions = this.bdd.getQuestions();
        System.out.println("Chargement depuis la BDD : " + this.questions.size() + " questions.");
    }

    // =========================================================
    // LA METHODE IMPORT QR EST DE RETOUR !
    // =========================================================
    public boolean importQR(String urlDuSite) {
        try {
            // 1. Création de l'URL (Cours Page 18)
            URL u = new URL(urlDuSite);

            // 2. Ouverture de la connexion (Cours Page 17)
            URLConnection c = u.openConnection();
            c.setConnectTimeout(60000);
            c.setReadTimeout(60000);
            System.out.println("Connexion JAVA réussie");

            // 3. Lecture du flux (Cours Page 16)
            BufferedReader in = new BufferedReader(
                new InputStreamReader(c.getInputStream(), "UTF-8")
            );

            // 4. Lecture du texte avec StringBuilder (Cours Page 3)
            StringBuilder sb = new StringBuilder();
            String inputLine;
            while ((inputLine = in.readLine()) != null) {
                sb.append(inputLine);
            }
            in.close();

            // 5. Transformation en JSON (Cours Page 10)
            String jsonText = sb.toString();
            JSONObject json = new JSONObject(jsonText);

            // 6. Parcours du tableau "quiz" (Cours Page 11)
            JSONArray tableauQuestions = json.getJSONArray("quiz");
            
            for (int i = 0; i < tableauQuestions.length(); i++) {
                JSONObject jsonQuestion = tableauQuestions.getJSONObject(i);
                
                String type = jsonQuestion.getString("type");
                String enonce = jsonQuestion.getString("enonce");
                
                Question q = new Question(type, enonce);
                
                // (Optionnel : Ici, tu pourrais aussi parser les réponses si le JSON les contient)
                if (jsonQuestion.has("reponses")) {
        		JSONArray tableauReponses = jsonQuestion.getJSONArray("reponses");
        		for (int j = 0; j < tableauReponses.length(); j++) {
            			JSONObject jsonRep = tableauReponses.getJSONObject(j);
            			String repType = jsonRep.getString("type");
            			String repContenu = jsonRep.getString("contenu");
            			boolean repValide = jsonRep.getBoolean("valide");
            
            			Reponse r = new Reponse(repType, repContenu, repValide);
            			q.ajouterReponse(r);
        		}
    		}
                this.ajouterQ(q);
            }

    System.out.println("Traitement JSON terminé : " + tableauQuestions.length() + " questions lues.");
return true;

} catch (Exception e) {
    System.out.println("Erreur lors de l'import : " + e.getMessage());
    return false;
}

}

}
