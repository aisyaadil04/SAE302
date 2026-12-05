package com.cyberquest;
public class Reponse {
    private int id;
    private String type;
    private String contenu;
    private boolean valide;

    public Reponse(String type, String contenu, boolean valide){
        this.type = type;
        this.contenu = contenu;
        this.valide = valide;
    }

    public int getId() { return this.id; }
    public String getType() { return this.type; }
    public String getContenu() { return this.contenu; }
    public boolean isValide() { return this.valide; }

    public void setId(int id) { this.id = id; }
    public void setType(String type) { this.type = type; }
    public void setContenu(String contenu) { this.contenu = contenu; }
    public void setValide(boolean valide) { this.valide = valide; }

    @Override
    public String toString() {
        return this.contenu + (this.valide ? " (Vrai)" : " (Faux)");
    }
}


