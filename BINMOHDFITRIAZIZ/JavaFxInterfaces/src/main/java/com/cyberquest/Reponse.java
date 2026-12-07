package com.cyberquest;

import java.util.Objects;

class Reponse {
    private String type;
    private String contenu;
    private boolean valide;

    Reponse(String type, String contenu, boolean valide) {
        this.type = type;
        this.contenu = contenu;
        this.valide = valide;
    }

    String getType() {
        return type;
    }

    String getContenu() {
        return contenu;
    }

    boolean isValide() {
        return valide;
    }

    @Override
    public boolean equals(Object autre) {
        if (!(autre instanceof Reponse)) {
            return false;
        }
        Reponse reponse = (Reponse) autre;
        return Objects.equals(type, reponse.type) && Objects.equals(contenu, reponse.contenu) && valide == reponse.valide;
    }

    @Override
    public int hashCode() {
        return Objects.hash(type, contenu, valide);
    }
}
