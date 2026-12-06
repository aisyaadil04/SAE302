package com.cyberquest;

import javafx.application.Application;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.stage.Stage;

public class Main extends Application {
    @Override 
    public void start(Stage stage) throws Exception {
        // 1. Initialiser la BDD et le Quiz
        BDD bdd = new BDD();
        Quiz monQuiz = new Quiz("CyberQuest", bdd);
        monQuiz.chargerDepuisBDD();
        // 2. Charger le FXML
        FXMLLoader loader = new FXMLLoader(getClass().getResource("/com/cyberquest/dashboard.fxml"));
        Parent root = loader.load();

        // 3. Récupérer le contrôleur et lui passer le Quiz
        DashboardController controller = loader.getController();
        controller.setQuiz(monQuiz); // Cette méthode doit être ajoutée dans le contrôleur

        Scene scene = new Scene(root, 800, 600);
        scene.getStylesheets().add(getClass().getResource("/com/cyberquest/style.css").toExternalForm());
        
        stage.setTitle("CyberQuest");
        stage.setScene(scene);
        stage.show();
    }
    
    public static void main(String[] args) { 
        launch(args); 
    }
}
