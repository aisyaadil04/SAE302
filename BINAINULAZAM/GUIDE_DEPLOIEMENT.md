# Guide de déploiement — CyberQuest

## 1. Objectif

Ce document explique comment déployer le site CyberQuest sur une machine virtuelle Debian et le connecter à MariaDB.

Le site utilise PHP pour récupérer les questions depuis MariaDB, puis JavaScript pour les afficher dans les quiz et examens.

## 2. Architecture

Le fonctionnement est le suivant :

Navigateur web
→ JavaScript (app.js)
→ API PHP (questions.php)
→ MariaDB (quiz)

L'API transmet les données au format JSON.

La banque de questions validée contient :
- 7 thèmes (mondes)
- 35 sujets (5 par monde)
- 280 questions (8 par sujet)
- 4 réponses par question
- 1 bonne réponse par question

Chaque question possède un niveau de difficulté et une explication.

## 3. Environnement utilisé

- Système : Debian
- Serveur web : Apache 2.4
- Langage serveur : PHP
- Base de données : MariaDB
- Frontend : HTML, CSS et JavaScript
- Gestion de versions : Git / GitHub

Dépôt :
https://github.com/aisyaadil04/SAE302

## 4. Organisation des fichiers

Sur la VM utilisée pour les tests :

/var/www/html/
├── api/
│   └── questions.php
├── cyberquest-v2/
│   ├── index.html
│   └── assets/
│       ├── app.js
│       ├── contenu.js
│       ├── ecrans.js
│       ├── illustrations.js
│       ├── style.css
│       └── favicon.svg
└── export/
    └── index.php

Le fichier privé de connexion MariaDB est situé à :

/var/www/cyberquest-config/db.php

Il ne doit pas être publié sur GitHub.

## 5. Installation des fichiers du site

Après récupération du dépôt Git :

sudo mkdir -p /var/www/html/cyberquest-v2

sudo cp -a BINAINULAZAM/maquette/. \
    /var/www/html/cyberquest-v2/

Installer également l'API PHP :

sudo mkdir -p /var/www/html/api

sudo cp BINAINULAZAM/api/questions.php \
    /var/www/html/api/questions.php

Ces commandes supposent que le terminal se trouve à la racine du dépôt.

## 6. Connexion à MariaDB

Le fichier questions.php réutilise la connexion PDO :

require_once '/var/www/cyberquest-config/db.php';

Ce fichier doit définir une variable $pdo permettant d'accéder à la base quiz.

Le compte MariaDB utilisé doit disposer des droits de lecture nécessaires sur les tables question, reponse, sujet et theme.

Les identifiants de connexion ne doivent pas apparaître dans les fichiers publics.

## 7. Fonctionnement de l'API

Endpoint du site :

/api/questions.php

L'API récupère :
- L'identifiant de la question
- Le thème et son ordre
- Le sujet et son ordre
- Le niveau de difficulté
- L'énoncé
- Les quatre propositions
- L'indice de la bonne réponse
- L'explication

Le résultat est retourné au format JSON sous la clé questions.

L'endpoint /export/ est distinct. Il conserve son format JSON pour l'importation des questions dans l'application JavaFX.

## 8. Fonctionnement de JavaScript

Au démarrage, app.js appelle chargerQuestionsBDD().

Cette fonction :
1. Interroge /api/questions.php.
2. Vérifie la structure des 280 questions.
3. Regroupe les questions par monde et sujet.
4. Remplace les questions de démonstration.
5. Affiche le site après le chargement.

Si le chargement échoue, un message d'erreur est affiché.

Les quiz utilisent le champ niveau pour sélectionner les questions adaptées.

Les règles existantes sont conservées :
- Facile : 2 questions
- Moyen : 3 questions
- Difficile : 4 questions
- Expert : 5 questions
- Deux tentatives par question en quiz
- Une seule tentative par question en examen
- Seuil de réussite du quiz : 50 %
- Seuil de réussite de l'examen : 70 %

Si nécessaire, les questions supplémentaires sont sélectionnées dans d'autres sujets du même monde, au même niveau de difficulté.

## 9. Vérifications techniques

Vérifier la syntaxe PHP :

php -l /var/www/html/api/questions.php

Tester la réponse HTTP de l'API :

curl -I http://localhost/api/questions.php

Tester le site :

curl -I http://localhost/cyberquest-v2/

Tester la récupération du nombre de questions :

curl -sS http://localhost/api/questions.php | \
python3 -c 'import json,sys; print(len(json.load(sys.stdin)["questions"]))'

Résultat attendu : 280

## 10. Tests réalisés

Les tests ont été effectués le 6 décembre 2026.

Résultats :
- API PHP : HTTP 200
- 280 questions récupérées
- 7 mondes et 35 sujets identifiés
- 280 questions avec quatre réponses
- 280 questions avec un indice de bonne réponse valide
- 280 questions avec explication
- Affichage des questions MariaDB dans le navigateur
- Validation des réponses
- Attribution des XP
- Déblocage des niveaux
- Quiz Expert : 5 questions, résultat affiché
- Examen blanc : 40 questions, résultat affiché
- Vrai examen : 40 questions, résultat affiché

Les examens ont également été testés à l'aide de la console JavaScript du navigateur afin d'éviter de répondre manuellement à 40 questions.

## 11. Limites actuelles

Le profil joueur est encore un profil de démonstration défini dans app.js.

La progression et les XP ne sont pas persistés dans MariaDB et sont réinitialisés lors du rechargement du site.

L'accès à l'API nécessite un serveur Apache/PHP fonctionnel et une connexion MariaDB correctement configurée.

Le chargement utilise l'URL relative /api/questions.php : le site et l'API doivent être accessibles depuis la même origine, sauf configuration supplémentaire.

## 12. Sécurité

- Ne jamais publier les mots de passe MariaDB.
- Conserver db.php hors du répertoire web public.
- Utiliser un compte MariaDB avec les seuls droits nécessaires.
- Ne pas publier les fichiers de configuration contenant des secrets.
- Vérifier les modifications Git avant chaque commit.
