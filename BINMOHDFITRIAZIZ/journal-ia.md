# Journal d'utilisation de l'IA – Muhammad Danial A'qil BIN MOHD FITRI AZIZ

## 2026-11-30 – Création de la conception de base de l'application JavaFX

- **LLM utilisé :** ChatGPT

- **Objectif :** Utiliser l'IA pour réaliser uniquement la première conception fonctionnelle de l'application JavaFX CyberQuest. Pour cette étape, je voulais construire les écrans, les contrôles et la navigation de base, sans commencer le travail de mise en forme avec CSS.

- **Prompt :**

  > Je travaille sur l'application JavaFX de CyberQuest. Aide-moi à créer seulement la conception de base de l'interface, sans CSS pour le moment. Utilise JavaFX et FXML avec des composants simples et natifs. Je veux un écran d'accueil avec le nom du projet, une présentation courte, un bouton pour commencer un quiz, les thèmes de cybersécurité et un accès à l'administration. Je veux aussi prévoir un écran de quiz avec une question, quatre réponses, un retour indiquant si la réponse est correcte et un bouton pour continuer. Ajoute un écran de connexion administrateur puis une interface simple permettant de lister, ajouter, modifier et supprimer des questions. Utilise des questions locales de démonstration et garde la base de données pour une étape ultérieure. La priorité est la structure, les actions des boutons et la navigation entre les écrans, pas les couleurs ni le design CSS.

- **Réponse du LLM :** L'IA a proposé une application JavaFX organisée autour d'un fichier FXML et d'un contrôleur Java. La fenêtre contient un tableau de bord, un écran de quiz, une connexion administrateur et une interface de gestion des questions. Les boutons permettent de passer de l'accueil au quiz, de répondre aux questions, de consulter le score et d'ouvrir l'administration. Les questions utilisées sont locales afin de tester le fonctionnement avant la connexion à MariaDB.

- **Ce que j'en ai fait :** J'ai intégré la structure dans `src/main/resources/com/cyberquest/dashboard.fxml` et la logique dans `src/main/java/com/cyberquest/DashboardController.java`. J'ai vérifié le parcours de base : accueil, quiz avec feedback et score, connexion administrateur, puis ajout, modification et suppression de questions locales. Pour l'instant, je n'ai pas travaillé sur le CSS, les couleurs ou les effets visuels ; cette partie sera réalisée plus tard, après validation de la structure JavaFX. La connexion à MariaDB et l'importation des données seront également ajoutés dans une prochaine étape.
