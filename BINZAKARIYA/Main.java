public class Main {
    public static void main(String[] args) {
        // 1. On crée la connexion à la BDD
        BDD bdd = new BDD();
        
        // 2. On crée le Quiz en lui donnant la BDD
        Quiz monQuiz = new Quiz("Mon Super Quiz", bdd);
        
        // 3. On ajoute une question (elle ira dans la BDD !)
        Question q1 = new Question("QCM", "C'est quoi le phishing ?");
        monQuiz.ajouterQ(q1);
        
        // 4. On recharge depuis la BDD pour voir si ça a marché
        monQuiz.chargerDepuisBDD();
        monQuiz.afficher();
    }
}
