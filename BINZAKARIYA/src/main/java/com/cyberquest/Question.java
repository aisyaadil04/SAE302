
package com.cyberquest;
import java.util.ArrayList;

public class Question {
    private int id;
    private String type;
    private String enonce;
    private ArrayList<Reponse> reponses;

    public Question(String type, String enonce) {
        this.type = type;
        this.enonce = enonce;
        this.reponses = new ArrayList<>();
    }

    public void ajouterReponse(Reponse r) {
        this.reponses.add(r);
    }

    public void supprimerReponse(Reponse r) {
        this.reponses.remove(r);
    }

    public void afficher() {
        System.out.println("[" + this.type + "] " + this.enonce);
        for (int i = 0; i < this.reponses.size(); i++) {
            System.out.println("  " + (i + 1) + ". " + this.reponses.get(i).getContenu());
        }
    }

    public int getId() { return this.id; }
    public String getType() { return this.type; }
    public String getEnonce() { return this.enonce; }
    public ArrayList<Reponse> getReponses() { return this.reponses; }

    public void setId(int id) { this.id = id; }
    public void setType(String type) { this.type = type; }
    public void setEnonce(String enonce) { this.enonce = enonce; }
}
