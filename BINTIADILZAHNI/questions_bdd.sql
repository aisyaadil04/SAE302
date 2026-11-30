USE quiz;
SET NAMES utf8mb4;

DELETE FROM question WHERE sourceId IS NULL;
DELETE FROM sujet;
ALTER TABLE sujet AUTO_INCREMENT = 1;

-- Monde 1 : Architecture d'Internet
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 1), 1, 'Les protocoles');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 1), 2, 'Le DNS');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 1), 3, 'Les routeurs');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 1), 4, 'Les adresses IP');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 1), 5, 'Les paquets');

-- Monde 2 : Cyberattaques
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 2), 1, 'Le phishing');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 2), 2, 'Les rançongiciels');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 2), 3, 'Les faux appels');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 2), 4, 'Les offres pièges');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 2), 5, 'Réagir à une attaque');

-- Monde 3 : Mots de passe
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 3), 1, 'Une phrase solide');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 3), 2, 'Un compte, un mot de passe');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 3), 3, 'Le coffre-fort');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 3), 4, 'La double authentification');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 3), 5, 'Récupérer son compte');

-- Monde 4 : Sécurité du matériel
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 4), 1, 'Verrouiller son ordinateur');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 4), 2, 'Les mises à jour');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 4), 3, 'Les clés USB');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 4), 4, 'Protéger son téléphone');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 4), 5, 'Installer un logiciel');

-- Monde 5 : Sécurité en ligne
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 5), 1, 'Les liens suspects');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 5), 2, 'Comprendre HTTPS');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 5), 3, 'Les extensions');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 5), 4, 'Les permissions');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 5), 5, 'Les appareils partagés');

-- Monde 6 : Sécurité des données
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 6), 1, 'Sauvegarder ses fichiers');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 6), 2, 'Sa vie privée');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 6), 3, 'Le chiffrement');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 6), 4, 'Partager un document');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 6), 5, 'Restaurer ses données');

-- Monde 7 : Courrier électronique
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 7), 1, 'Les messages urgents');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 7), 2, 'Les pièces jointes');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 7), 3, 'Vérifier l''expéditeur');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 7), 4, 'Les comptes piratés');
INSERT INTO sujet (themeId, ordre, nomSujet) VALUES ((SELECT idTheme FROM theme WHERE ordre = 7), 5, 'Vérifier un lien');

-- Monde 1 / Sujet 1 : Les protocoles
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert un protocole sur Internet ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 1), 1, 'Un protocole est un ensemble de règles communes (HTTP, DNS, IP...) qui permet à des appareils différents de se comprendre.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'À protéger un ordinateur contre les virus', FALSE),
  (@q, 'texte', 'À fixer les règles que deux appareils suivent pour communiquer', TRUE),
  (@q, 'texte', 'À stocker les pages d''un site web', FALSE),
  (@q, 'texte', 'À augmenter la vitesse de la connexion', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Parmi ces sigles, lequel désigne un protocole utilisé pour afficher les pages web ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 1), 1, 'HTTP (et HTTPS, sa version chiffrée) transporte les pages web entre le navigateur et le serveur.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'USB', FALSE),
  (@q, 'texte', 'HDMI', FALSE),
  (@q, 'texte', 'PDF', FALSE),
  (@q, 'texte', 'HTTP', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel protocole sert à envoyer des e-mails vers un serveur de messagerie ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 1), 2, 'SMTP transmet les messages entre serveurs. IMAP ou POP3 servent ensuite à les lire.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'SMTP', TRUE),
  (@q, 'texte', 'DNS', FALSE),
  (@q, 'texte', 'HTTP', FALSE),
  (@q, 'texte', 'SSH', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel protocole permet d''administrer un serveur à distance avec un échange chiffré ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 1), 2, 'Telnet et FTP envoient tout en clair, mots de passe compris. SSH chiffre l''échange.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Telnet', FALSE),
  (@q, 'texte', 'FTP', FALSE),
  (@q, 'texte', 'SSH', TRUE),
  (@q, 'texte', 'HTTP', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi préfère-t-on SFTP à FTP pour transférer des fichiers sensibles ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 1), 3, 'SFTP (basé sur SSH) chiffre l''échange. Avec FTP, une personne qui écoute le réseau peut lire les identifiants.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'FTP est trop lent pour les gros fichiers', FALSE),
  (@q, 'texte', 'FTP ne fonctionne que sous Windows', FALSE),
  (@q, 'texte', 'FTP envoie les identifiants et les fichiers en clair sur le réseau', TRUE),
  (@q, 'texte', 'FTP est interdit par la loi', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un site passe de HTTP à HTTPS. Que change réellement ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 1), 3, 'HTTPS protège le trajet des données, pas le serveur lui-même ni l''honnêteté du site.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les échanges entre le navigateur et le serveur sont chiffrés', TRUE),
  (@q, 'texte', 'Le serveur du site est protégé contre le piratage', FALSE),
  (@q, 'texte', 'Le site est automatiquement vérifié contre les contenus malveillants', FALSE),
  (@q, 'texte', 'Le site devient forcément plus rapide', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle est la différence essentielle entre TCP et UDP ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 1), 4, 'UDP est plus léger et sert au streaming, aux appels ou au DNS. TCP est utilisé quand la fiabilité compte (web, e-mail). Aucun des deux ne chiffre.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'TCP est chiffré, UDP ne l''est pas', FALSE),
  (@q, 'texte', 'UDP ne fonctionne qu''en Wi-Fi', FALSE),
  (@q, 'texte', 'TCP sert uniquement aux e-mails, UDP uniquement au web', FALSE),
  (@q, 'texte', 'TCP vérifie que les données sont bien reçues, UDP les envoie sans garantie', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel est l''intérêt d''organiser les protocoles en couches (modèle TCP/IP) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 1), 4, 'Par exemple, on peut changer de Wi-Fi à Ethernet sans modifier le navigateur.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Cela chiffre automatiquement toutes les données', FALSE),
  (@q, 'texte', 'Chaque couche a un rôle précis et peut évoluer sans changer les autres', TRUE),
  (@q, 'texte', 'Cela supprime le besoin d''adresses IP', FALSE),
  (@q, 'texte', 'Cela limite la vitesse du réseau', FALSE);

-- Monde 1 / Sujet 2 : Le DNS
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que fait le DNS ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 2), 1, 'Le DNS est l''annuaire d''Internet : il retrouve l''adresse IP qui correspond à un nom comme www.exemple.fr. Donner une adresse IP aux appareils d''un réseau local est le rôle du DHCP.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il chiffre les échanges avec le site', FALSE),
  (@q, 'texte', 'Il traduit le nom d''un site en adresse IP', TRUE),
  (@q, 'texte', 'Il bloque les sites dangereux', FALSE),
  (@q, 'texte', 'Il donne une adresse IP à chaque appareil du réseau local', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Sans DNS, que faudrait-il saisir pour accéder à un site ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 2), 1, 'Le DNS évite de retenir des adresses IP comme 203.0.113.10 en utilisant des noms faciles à mémoriser.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Son mot de passe', FALSE),
  (@q, 'texte', 'Son numéro de téléphone', FALSE),
  (@q, 'texte', 'Le nom de son hébergeur', FALSE),
  (@q, 'texte', 'Son adresse IP', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel enregistrement DNS associe un nom de domaine à une adresse IPv4 ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 2), 2, 'MX désigne les serveurs de messagerie, NS les serveurs DNS du domaine et CNAME un alias vers un autre nom.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''enregistrement A', TRUE),
  (@q, 'texte', 'L''enregistrement MX', FALSE),
  (@q, 'texte', 'L''enregistrement NS', FALSE),
  (@q, 'texte', 'L''enregistrement CNAME', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi un navigateur ou un système garde-t-il en mémoire les réponses DNS (cache DNS) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 2), 2, 'Le cache garde la réponse pendant une durée limitée (le TTL), ce qui accélère les visites répétées.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour chiffrer les pages visitées', FALSE),
  (@q, 'texte', 'Pour bloquer les publicités', FALSE),
  (@q, 'texte', 'Pour éviter de redemander la même adresse et aller plus vite', TRUE),
  (@q, 'texte', 'Pour sauvegarder les mots de passe', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que l''empoisonnement du cache DNS ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 2), 3, 'L''utilisateur tape la bonne adresse mais arrive sur une copie frauduleuse, car le DNS a renvoyé la mauvaise adresse IP.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Saturer un serveur de milliers de requêtes', FALSE),
  (@q, 'texte', 'Chiffrer les requêtes DNS', FALSE),
  (@q, 'texte', 'Faire enregistrer de fausses réponses pour rediriger les visiteurs vers un faux site', TRUE),
  (@q, 'texte', 'Supprimer tous les enregistrements d''un domaine', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous tapez la bonne adresse d''un site mais arrivez sur une copie frauduleuse. Quelle piste est plausible côté DNS ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 2), 3, 'Un serveur DNS malveillant peut renvoyer une fausse adresse IP. On vérifie les serveurs DNS configurés sur l''appareil et la box.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les réglages DNS de l''appareil ou de la box ont été modifiés', TRUE),
  (@q, 'texte', 'Votre clavier est infecté', FALSE),
  (@q, 'texte', 'Le câble réseau est défectueux', FALSE),
  (@q, 'texte', 'Votre écran est mal réglé', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel est l''intérêt de DNSSEC ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 2), 4, 'DNSSEC ajoute des signatures aux réponses DNS. Il garantit leur authenticité, mais ne les chiffre pas.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Chiffrer le contenu des pages web', FALSE),
  (@q, 'texte', 'Masquer l''adresse IP de l''utilisateur', FALSE),
  (@q, 'texte', 'Accélérer la résolution des noms', FALSE),
  (@q, 'texte', 'Authentifier les réponses DNS pour détecter si elles ont été falsifiées', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel est l''objectif du DNS over HTTPS (DoH) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 2), 4, 'Sans DoH, les requêtes DNS circulent en clair et révèlent les sites visités à qui observe le réseau.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Remplacer les adresses IP par des noms', FALSE),
  (@q, 'texte', 'Chiffrer les requêtes DNS pour que le réseau ne puisse pas les lire facilement', TRUE),
  (@q, 'texte', 'Bloquer automatiquement les sites malveillants', FALSE),
  (@q, 'texte', 'Rendre tous les sites plus rapides', FALSE);

-- Monde 1 / Sujet 3 : Les routeurs
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel est le rôle d''un routeur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 3), 1, 'Un routeur relie des réseaux entre eux et choisit le chemin que suivent les données. Votre box relie par exemple votre réseau à la maison à Internet.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Afficher les pages web', FALSE),
  (@q, 'texte', 'Faire circuler les données d''un réseau à un autre', TRUE),
  (@q, 'texte', 'Stocker les mots de passe du réseau', FALSE),
  (@q, 'texte', 'Imprimer des documents à distance', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel appareil de la maison joue généralement le rôle de routeur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 3), 1, 'La box relie le réseau local de la maison à Internet, et en général elle fait aussi office de point d''accès Wi-Fi.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''imprimante', FALSE),
  (@q, 'texte', 'Le téléviseur', FALSE),
  (@q, 'texte', 'La webcam', FALSE),
  (@q, 'texte', 'La box Internet', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que la passerelle par défaut (gateway) d''un ordinateur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 3), 2, 'Quand la destination n''est pas sur le réseau local, l''ordinateur confie le paquet à la passerelle, c''est-à-dire au routeur.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''adresse du routeur vers lequel il envoie le trafic destiné aux autres réseaux', TRUE),
  (@q, 'texte', 'Le mot de passe du réseau Wi-Fi', FALSE),
  (@q, 'texte', 'Le nom de l''ordinateur sur le réseau', FALSE),
  (@q, 'texte', 'L''adresse du serveur DNS', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi faut-il changer le mot de passe d''administration par défaut d''un routeur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 3), 2, 'Quelqu''un qui accède à l''administration du routeur peut changer ses réglages, y compris le DNS.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour que le Wi-Fi soit plus rapide', FALSE),
  (@q, 'texte', 'Parce que le mot de passe expire au bout d''une semaine', FALSE),
  (@q, 'texte', 'Les identifiants par défaut sont connus et publiés pour chaque modèle', TRUE),
  (@q, 'texte', 'Pour changer le nom du Wi-Fi', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle est la fonction du NAT sur une box ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 3), 3, 'Le NAT remplace l''adresse privée des appareils par l''adresse publique de la box pour sortir sur Internet.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Chiffrer le Wi-Fi', FALSE),
  (@q, 'texte', 'Bloquer les virus', FALSE),
  (@q, 'texte', 'Permettre à plusieurs appareils du réseau local de partager une seule adresse IP publique', TRUE),
  (@q, 'texte', 'Traduire les noms de sites en adresses IP', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi est-il important de mettre à jour le firmware d''un routeur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 3), 3, 'Un routeur est exposé à Internet : une faille non corrigée peut permettre de le prendre en main.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour corriger des failles que des attaquants pourraient exploiter à distance', TRUE),
  (@q, 'texte', 'Pour augmenter le nombre d''appareils connectables', FALSE),
  (@q, 'texte', 'Pour effacer l''historique de navigation', FALSE),
  (@q, 'texte', 'Pour changer l''adresse IP publique', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un routeur a plusieurs routes possibles vers un réseau. Comment choisit-il ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 3), 4, 'Le routeur applique la règle du préfixe le plus long : la route la plus précise l''emporte sur une route générale.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il choisit au hasard', FALSE),
  (@q, 'texte', 'Il demande à l''utilisateur', FALSE),
  (@q, 'texte', 'Il envoie le paquet à tous ses voisins', FALSE),
  (@q, 'texte', 'Il prend dans sa table de routage la route la plus précise qui correspond à l''adresse de destination', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que fait le champ TTL d''un paquet IP ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 3), 4, 'Le TTL évite qu''un paquet tourne indéfiniment dans une boucle de routage.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il chiffre le contenu du paquet', FALSE),
  (@q, 'texte', 'Il diminue à chaque routeur traversé et le paquet est détruit quand il atteint 0', TRUE),
  (@q, 'texte', 'Il indique la taille du paquet', FALSE),
  (@q, 'texte', 'Il donne l''heure d''envoi', FALSE);

-- Monde 1 / Sujet 4 : Les adresses IP
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert une adresse IP ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 4), 1, 'Comme une adresse postale, l''adresse IP indique où envoyer les données.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'À donner un nom à un site web', FALSE),
  (@q, 'texte', 'À identifier un appareil sur un réseau pour pouvoir lui envoyer des données', TRUE),
  (@q, 'texte', 'À mesurer la vitesse de la connexion', FALSE),
  (@q, 'texte', 'À chiffrer les messages', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Laquelle de ces adresses est une adresse IPv4 valide ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 4), 1, 'Une adresse IPv4 est composée de quatre nombres compris entre 0 et 255, séparés par des points.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', '256.300.1.1', FALSE),
  (@q, 'texte', 'www.exemple.fr', FALSE),
  (@q, 'texte', '192.168.', FALSE),
  (@q, 'texte', '192.168.1.10', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle est la différence entre une adresse IP publique et une adresse IP privée ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 4), 2, 'Les appareils d''une maison ont des adresses privées. La box a une adresse publique pour tout le foyer.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La publique est visible sur Internet, la privée n''est utilisée qu''au sein d''un réseau local', TRUE),
  (@q, 'texte', 'La privée est chiffrée, la publique ne l''est pas', FALSE),
  (@q, 'texte', 'La publique est réservée aux entreprises', FALSE),
  (@q, 'texte', 'Il n''y a aucune différence', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Laquelle de ces adresses est une adresse privée ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 4), 2, 'Les plages privées sont 10.0.0.0/8, 172.16.0.0/12 et 192.168.0.0/16.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', '8.8.8.8', FALSE),
  (@q, 'texte', '1.1.1.1', FALSE),
  (@q, 'texte', '192.168.0.25', TRUE),
  (@q, 'texte', '151.101.1.1', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi une adresse IP ne suffit-elle pas à identifier avec certitude une personne ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 4), 3, 'Une adresse IP identifie une connexion, pas directement une personne. Plusieurs personnes peuvent partager la même.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elle est toujours secrète', FALSE),
  (@q, 'texte', 'Elle change à chaque clic', FALSE),
  (@q, 'texte', 'Elle peut être partagée (box, NAT), changer, ou être masquée par un VPN', TRUE),
  (@q, 'texte', 'Elle ne contient que des lettres', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''un serveur DHCP ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 4), 3, 'Le DHCP évite de configurer à la main l''adresse IP, le masque et la passerelle de chaque appareil.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un serveur qui attribue automatiquement une adresse IP aux appareils qui rejoignent le réseau', TRUE),
  (@q, 'texte', 'Un serveur qui traduit les noms de sites en adresses IP', FALSE),
  (@q, 'texte', 'Un serveur qui chiffre les échanges', FALSE),
  (@q, 'texte', 'Un serveur qui sauvegarde les données', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie le suffixe /24 dans 192.168.1.0/24 ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 4), 4, 'Il reste 8 bits pour les appareils, soit 254 adresses utilisables pour des machines.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le réseau contient exactement 24 appareils', FALSE),
  (@q, 'texte', 'Le réseau passe par 24 routeurs', FALSE),
  (@q, 'texte', 'L''adresse utilise le port 24', FALSE),
  (@q, 'texte', 'Les 24 premiers bits identifient le réseau, soit un masque 255.255.255.0', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi IPv6 a-t-il été créé ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 4), 4, 'IPv4 offre environ 4,3 milliards d''adresses, ce qui ne suffit plus pour tous les appareils connectés.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'IPv4 est trop lent pour chiffrer', FALSE),
  (@q, 'texte', 'Les adresses IPv4 sont presque épuisées, et IPv6 offre un nombre immense d''adresses', TRUE),
  (@q, 'texte', 'Pour supprimer le DNS', FALSE),
  (@q, 'texte', 'Pour remplacer le Wi-Fi', FALSE);

-- Monde 1 / Sujet 5 : Les paquets
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que devient un fichier envoyé sur Internet ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 5), 1, 'Les paquets peuvent suivre des chemins différents et sont réassemblés par l''appareil qui les reçoit.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il est envoyé d''un seul bloc par un chemin unique', FALSE),
  (@q, 'texte', 'Il est découpé en petits paquets, qui sont remis dans l''ordre à l''arrivée', TRUE),
  (@q, 'texte', 'Il est copié sur tous les serveurs d''Internet', FALSE),
  (@q, 'texte', 'Il est transformé en image avant l''envoi', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que contient généralement un paquet ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 5), 1, 'L''en-tête contient notamment les adresses IP de source et de destination.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le fichier entier et un antivirus', FALSE),
  (@q, 'texte', 'Uniquement un mot de passe', FALSE),
  (@q, 'texte', 'Uniquement une image', FALSE),
  (@q, 'texte', 'Une partie des données et un en-tête avec des informations d''adressage', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que se passe-t-il si un paquet est perdu en route avec TCP ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 5), 2, 'TCP numérote les paquets et demande un nouvel envoi quand l''un d''eux manque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il est détecté puis renvoyé', TRUE),
  (@q, 'texte', 'Le fichier est définitivement corrompu', FALSE),
  (@q, 'texte', 'L''ordinateur redémarre', FALSE),
  (@q, 'texte', 'Le routeur est bloqué', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle commande permet de tester si une machine répond sur le réseau ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 5), 2, 'ping envoie de petits paquets ICMP et mesure le temps de réponse.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'dir', FALSE),
  (@q, 'texte', 'copy', FALSE),
  (@q, 'texte', 'ping', TRUE),
  (@q, 'texte', 'shutdown', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi les données qui circulent en clair sur un Wi-Fi public sont-elles un risque ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 5), 3, 'Le chiffrement (HTTPS, VPN) rend le contenu capturé illisible.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les paquets sont plus lourds', FALSE),
  (@q, 'texte', 'Le Wi-Fi public supprime des paquets', FALSE),
  (@q, 'texte', 'Une personne à proximité peut capturer les paquets et lire leur contenu', TRUE),
  (@q, 'texte', 'Le routeur lit les mots de passe', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que contient l''en-tête d''un paquet IP ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 5), 3, 'Les routeurs lisent l''en-tête pour décider où envoyer le paquet.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Notamment les adresses IP de la source et de la destination', TRUE),
  (@q, 'texte', 'Le mot de passe de l''utilisateur', FALSE),
  (@q, 'texte', 'L''historique de navigation', FALSE),
  (@q, 'texte', 'La photo de l''utilisateur', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que la fragmentation d''un paquet IP ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 5), 4, 'Le MTU est la taille maximale d''un paquet sur un lien. Les fragments sont réassemblés à l''arrivée.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Chiffrer le paquet en plusieurs morceaux', FALSE),
  (@q, 'texte', 'Supprimer les paquets en double', FALSE),
  (@q, 'texte', 'Compresser le paquet', FALSE),
  (@q, 'texte', 'Découper un paquet trop grand pour le lien (MTU) en plusieurs fragments', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel outil permet d''examiner les paquets qui passent sur un réseau (uniquement avec autorisation) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 1) AND ordre = 5), 4, 'Wireshark est un analyseur de paquets. On ne l''utilise que sur son propre réseau ou avec l''accord du propriétaire du réseau.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Paint', FALSE),
  (@q, 'texte', 'Wireshark', TRUE),
  (@q, 'texte', 'Excel', FALSE),
  (@q, 'texte', 'VLC', FALSE);

-- Monde 2 / Sujet 1 : Le phishing
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que le phishing (hameçonnage) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 1), 1, 'Le phishing imite un organisme connu (banque, administration, livreur) pour vous faire donner un mot de passe ou des données bancaires.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un virus qui efface les fichiers de l''ordinateur', FALSE),
  (@q, 'texte', 'Une tentative de vous tromper, souvent avec un faux message, pour obtenir vos informations', TRUE),
  (@q, 'texte', 'Une panne du réseau de l''entreprise', FALSE),
  (@q, 'texte', 'Une mise à jour obligatoire du système', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel message doit vous alerter ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 1), 1, 'Un organisme sérieux ne demande jamais votre mot de passe par message, et l''urgence est un signal d''alerte.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le reçu d''un achat que vous venez de faire', FALSE),
  (@q, 'texte', 'Une newsletter à laquelle vous êtes abonné', FALSE),
  (@q, 'texte', 'Un rappel d''un rendez-vous que vous avez pris', FALSE),
  (@q, 'texte', 'Une demande urgente de confirmer votre mot de passe', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que le spear phishing ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 1), 2, 'Le message cite votre nom, votre poste ou vos collègues, ce qui le rend plus crédible qu''un message générique.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un hameçonnage ciblé, préparé avec des informations sur la victime', TRUE),
  (@q, 'texte', 'Un hameçonnage envoyé à des millions de personnes', FALSE),
  (@q, 'texte', 'Un virus sur clé USB', FALSE),
  (@q, 'texte', 'Une attaque par saturation d''un site', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie « smishing » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 1), 2, 'L''appel téléphonique frauduleux s''appelle vishing. Le principe est toujours le même : un faux message qui pousse à agir.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un hameçonnage par e-mail', FALSE),
  (@q, 'texte', 'Un hameçonnage par appel téléphonique', FALSE),
  (@q, 'texte', 'Un hameçonnage par SMS', TRUE),
  (@q, 'texte', 'Un hameçonnage par courrier postal', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous recevez un e-mail de votre « banque » avec un lien. Quelle est la meilleure vérification ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 1), 3, 'Le cadenas ne prouve pas l''honnêteté d''un site, et le numéro du message peut être celui d''un escroc.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Cliquer sur le lien puis vérifier le cadenas', FALSE),
  (@q, 'texte', 'Répondre au message pour demander s''il est réel', FALSE),
  (@q, 'texte', 'Ne pas cliquer, et aller sur le site en tapant soi-même l''adresse ou en passant par l''appli officielle', TRUE),
  (@q, 'texte', 'Appeler le numéro indiqué dans le message', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi un e-mail de phishing peut-il sembler venir d''une adresse légitime ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 1), 3, 'Il faut lire l''adresse complète lettre par lettre. Un seul caractère changé suffit à tromper.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''expéditeur peut être falsifié, ou l''adresse peut ressembler beaucoup à la vraie', TRUE),
  (@q, 'texte', 'Les e-mails ne sont jamais filtrés', FALSE),
  (@q, 'texte', 'Le pirate possède la banque', FALSE),
  (@q, 'texte', 'Les adresses e-mail sont toutes officielles', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une attaque « adversary-in-the-middle » sur une page de connexion ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 1), 4, 'C''est pourquoi un code reçu par SMS ne protège pas totalement du phishing.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un pirate devine le mot de passe en essayant des combinaisons', FALSE),
  (@q, 'texte', 'Un virus se copie dans le navigateur', FALSE),
  (@q, 'texte', 'Un câble réseau est coupé', FALSE),
  (@q, 'texte', 'Un faux site relaie la connexion au vrai site en temps réel, et vole aussi le code à usage unique et la session', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel moyen de connexion résiste le mieux au phishing ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 1), 4, 'Une clé FIDO2 ou une passkey ne fonctionne que sur le vrai site : un faux site ne peut pas obtenir la réponse.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un code reçu par SMS', FALSE),
  (@q, 'texte', 'Une clé de sécurité physique ou une passkey, liée au site légitime', TRUE),
  (@q, 'texte', 'Une question secrète', FALSE),
  (@q, 'texte', 'Un mot de passe de 8 caractères', FALSE);

-- Monde 2 / Sujet 2 : Les rançongiciels
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que fait un rançongiciel ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 2), 1, 'Une sauvegarde séparée de l''ordinateur est la meilleure protection, car elle permet de récupérer ses fichiers sans payer.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il accélère l''ordinateur', FALSE),
  (@q, 'texte', 'Il bloque ou chiffre vos fichiers et réclame de l''argent pour les rendre', TRUE),
  (@q, 'texte', 'Il affiche seulement des publicités', FALSE),
  (@q, 'texte', 'Il supprime les courriers indésirables', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que voyez-vous quand un rançongiciel a agi ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 2), 1, 'La demande de rançon est souvent accompagnée d''un compte à rebours pour pousser à payer vite.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Une publicité pour un forfait mobile', FALSE),
  (@q, 'texte', 'Un avertissement de batterie faible', FALSE),
  (@q, 'texte', 'Un message de mise à jour du système', FALSE),
  (@q, 'texte', 'Un message disant que vos fichiers sont chiffrés et réclamant un paiement', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle est la meilleure protection contre la perte de données due à un rançongiciel ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 2), 2, 'Si les fichiers sont chiffrés, on restaure une copie saine sans payer.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Des sauvegardes régulières, stockées hors ligne ou sur un support séparé', TRUE),
  (@q, 'texte', 'Changer le fond d''écran', FALSE),
  (@q, 'texte', 'Redémarrer souvent l''ordinateur', FALSE),
  (@q, 'texte', 'Désactiver le pare-feu', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Comment un rançongiciel arrive-t-il souvent sur un ordinateur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 2), 2, 'L''e-mail piégé reste l''une des portes d''entrée principales, avec les failles non corrigées.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'En éteignant l''ordinateur', FALSE),
  (@q, 'texte', 'Par la prise électrique', FALSE),
  (@q, 'texte', 'Par une pièce jointe ou un lien piégé ouvert par l''utilisateur', TRUE),
  (@q, 'texte', 'En changeant la luminosité de l''écran', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Faut-il payer la rançon ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 2), 3, 'Les autorités déconseillent de payer. Il vaut mieux déposer plainte et restaurer une sauvegarde.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Oui, c''est le seul moyen sûr de récupérer ses fichiers', FALSE),
  (@q, 'texte', 'Oui, mais seulement la moitié de la somme', FALSE),
  (@q, 'texte', 'En général non : aucune garantie de récupérer ses fichiers, et cela finance les criminels', TRUE),
  (@q, 'texte', 'Oui, c''est ce que recommande la police', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi faut-il isoler rapidement une machine infectée dans un réseau d''entreprise ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 2), 3, 'Il faut la déconnecter du réseau (câble, Wi-Fi) puis prévenir le service informatique.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour empêcher le rançongiciel de se propager aux autres machines et aux partages de fichiers', TRUE),
  (@q, 'texte', 'Pour économiser de l''électricité', FALSE),
  (@q, 'texte', 'Pour la réinitialiser plus vite', FALSE),
  (@q, 'texte', 'Pour effacer les preuves', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que la « double extorsion » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 2), 4, 'Même avec une sauvegarde, le chantage à la publication des données reste possible.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Demander la rançon à deux personnes différentes', FALSE),
  (@q, 'texte', 'Chiffrer les fichiers deux fois', FALSE),
  (@q, 'texte', 'Attaquer la même victime deux jours de suite', FALSE),
  (@q, 'texte', 'Chiffrer les données et les voler, puis menacer de les publier si la rançon n''est pas payée', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi une sauvegarde connectée en permanence au réseau peut-elle être inutile face à un rançongiciel ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 2), 4, 'Il faut une copie hors ligne ou protégée contre les modifications (règle 3-2-1).');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les sauvegardes sont toujours chiffrées', FALSE),
  (@q, 'texte', 'Le rançongiciel peut aussi chiffrer ou supprimer les sauvegardes accessibles', TRUE),
  (@q, 'texte', 'Elles sont trop lourdes pour être restaurées', FALSE),
  (@q, 'texte', 'Elles s''effacent d''elles-mêmes', FALSE);

-- Monde 2 / Sujet 3 : Les faux appels
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelqu''un vous appelle en se disant « conseiller de votre banque » et vous demande votre code confidentiel. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 3), 1, 'Une banque ne demande jamais votre code confidentiel par téléphone. Les escrocs créent l''urgence pour vous empêcher de réfléchir.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je le donne pour régler le problème rapidement', FALSE),
  (@q, 'texte', 'Je raccroche et je rappelle ma banque avec le numéro officiel', TRUE),
  (@q, 'texte', 'Je donne seulement la moitié du code', FALSE),
  (@q, 'texte', 'Je demande à la personne de rappeler plus tard', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un inconnu vous appelle en se disant « support technique » pour un virus sur votre ordinateur. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 3), 1, 'C''est une arnaque très répandue : le faux technicien veut prendre le contrôle de votre ordinateur ou vous faire payer.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je lui donne l''accès à distance', FALSE),
  (@q, 'texte', 'Je lui donne mon mot de passe', FALSE),
  (@q, 'texte', 'Je lui demande de me rappeler', FALSE),
  (@q, 'texte', 'Je raccroche : un support technique n''appelle pas les particuliers de cette façon', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que le vishing ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 3), 2, 'Le « v » vient de « voice ». Le but est le même que le phishing : vous faire donner des informations ou de l''argent.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un hameçonnage par téléphone', TRUE),
  (@q, 'texte', 'Un hameçonnage par SMS', FALSE),
  (@q, 'texte', 'Un hameçonnage par e-mail', FALSE),
  (@q, 'texte', 'Un virus sur Windows', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'L''appelant connaît votre nom et votre banque. Est-ce une preuve qu''il est légitime ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 3), 2, 'Connaître quelques informations sur vous ne prouve rien. Rappelez vous-même le numéro officiel.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Oui, seule votre banque les connaît', FALSE),
  (@q, 'texte', 'Oui, s''il est poli', FALSE),
  (@q, 'texte', 'Non : ces informations s''obtiennent facilement (fuites de données, réseaux sociaux)', TRUE),
  (@q, 'texte', 'Oui, si son numéro s''affiche', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi le numéro affiché sur votre téléphone n''est-il pas une preuve fiable ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 3), 3, 'Raccrochez et rappelez vous-même le numéro officiel plutôt que de rappeler celui qui s''affiche.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il est toujours exact', FALSE),
  (@q, 'texte', 'Il est chiffré par l''opérateur', FALSE),
  (@q, 'texte', 'Il peut être usurpé (spoofing) pour imiter le numéro de votre banque', TRUE),
  (@q, 'texte', 'Il est imposé par la loi', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un appelant vous demande le code reçu par SMS « pour annuler une opération ». Que se passe-t-il en réalité ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 3), 3, 'Un code reçu par SMS est personnel et ne se communique à personne, même à un « conseiller ».');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il utilise votre code pour valider une opération ou prendre le contrôle de votre compte', TRUE),
  (@q, 'texte', 'Il annule vraiment l''opération', FALSE),
  (@q, 'texte', 'Il le garde pour votre sécurité', FALSE),
  (@q, 'texte', 'Il ne s''en sert pas', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que l''ingénierie sociale ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 3), 4, 'Les leviers courants sont l''urgence, l''autorité, la peur et la confiance.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Une attaque qui exploite uniquement une faille logicielle', FALSE),
  (@q, 'texte', 'Un logiciel qui bloque les appels indésirables', FALSE),
  (@q, 'texte', 'Une méthode de sauvegarde', FALSE),
  (@q, 'texte', 'Manipuler psychologiquement une personne pour obtenir des informations ou une action', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un faux technicien vous fait installer un logiciel de prise de contrôle à distance. Quel est le risque ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 3), 4, 'N''installez jamais un logiciel de contrôle à distance à la demande d''un inconnu.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il accélère l''ordinateur', FALSE),
  (@q, 'texte', 'Il peut voir et contrôler votre ordinateur, accéder à vos comptes et installer des logiciels malveillants', TRUE),
  (@q, 'texte', 'Il ne peut rien voir', FALSE),
  (@q, 'texte', 'Il supprime seulement les publicités', FALSE);

-- Monde 2 / Sujet 4 : Les offres pièges
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un message annonce « Vous avez gagné un smartphone ! Cliquez ici pour le recevoir. » Quelle est la bonne réaction ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 4), 1, 'Un gain inattendu accompagné d''un appel à agir vite est un signe classique d''arnaque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Cliquer vite avant que l''offre disparaisse', FALSE),
  (@q, 'texte', 'Ne pas cliquer et supprimer le message', TRUE),
  (@q, 'texte', 'Transférer le message à ses amis', FALSE),
  (@q, 'texte', 'Répondre en donnant son adresse pour la livraison', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un site vend un smartphone dernier cri à 20 € au lieu de 900 €. Que penser ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 4), 1, 'Un prix très inférieur au marché sert d''appât pour récupérer vos données bancaires.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'C''est une bonne affaire à saisir vite', FALSE),
  (@q, 'texte', 'C''est une fin de série', FALSE),
  (@q, 'texte', 'Le site a fait une erreur', FALSE),
  (@q, 'texte', 'Le prix est trop beau pour être vrai : c''est probablement une arnaque', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel moyen de paiement est le plus risqué sur un site inconnu ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 4), 2, 'Un virement ou une carte cadeau est très difficile à récupérer en cas d''arnaque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un virement ou l''envoi de cartes cadeaux', TRUE),
  (@q, 'texte', 'Une carte bancaire avec authentification 3-D Secure', FALSE),
  (@q, 'texte', 'Un paiement via l''application de sa banque', FALSE),
  (@q, 'texte', 'Un paiement avec une carte virtuelle à usage unique', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel élément doit vous faire douter d''une boutique en ligne inconnue ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 4), 2, 'Les mentions légales (société, adresse, contact) sont obligatoires pour un site marchand.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Une page de contact avec une adresse postale', FALSE),
  (@q, 'texte', 'Des conditions de vente claires', FALSE),
  (@q, 'texte', 'Aucune mention légale ni adresse de l''entreprise', TRUE),
  (@q, 'texte', 'La possibilité de retourner un article', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une arnaque à l''abonnement piège ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 4), 3, 'Lisez les conditions et notez la date de fin d''essai avant de donner vos coordonnées bancaires.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un abonnement entièrement gratuit', FALSE),
  (@q, 'texte', 'Un abonnement qui dure toute la vie', FALSE),
  (@q, 'texte', 'Un essai « gratuit » qui demande la carte bancaire puis déclenche un abonnement payant', TRUE),
  (@q, 'texte', 'Une offre de réduction pour les étudiants', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un SMS de livraison demande 1,99 € de frais. Pourquoi est-ce dangereux ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 4), 3, 'Le petit montant sert à mettre en confiance. Allez sur le site officiel du transporteur pour suivre un colis.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le formulaire de paiement vole vos données de carte bancaire', TRUE),
  (@q, 'texte', 'Les frais sont réellement dus', FALSE),
  (@q, 'texte', 'Le montant est trop faible pour être une arnaque', FALSE),
  (@q, 'texte', 'Il n''y a aucun risque', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi les arnaques exigent-elles souvent un paiement par carte cadeau ou cryptomonnaie ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 4), 4, 'Un paiement par carte bancaire peut souvent être contesté, ce qui n''est pas le cas des cartes cadeaux.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Ils coûtent moins cher', FALSE),
  (@q, 'texte', 'La loi l''impose', FALSE),
  (@q, 'texte', 'Ils sont plus rapides pour la victime', FALSE),
  (@q, 'texte', 'Ces paiements sont difficiles à tracer et à annuler', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que le « typosquatting » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 4), 4, 'Par exemple « exmple.fr » à la place de « exemple.fr ». Un faux site peut ressembler au vrai à l''identique.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Taper très vite sur un clavier', FALSE),
  (@q, 'texte', 'Enregistrer des noms de domaine proches de vrais sites (avec une faute de frappe) pour tromper les visiteurs', TRUE),
  (@q, 'texte', 'Chiffrer un site entier', FALSE),
  (@q, 'texte', 'Supprimer un nom de domaine', FALSE);

-- Monde 2 / Sujet 5 : Réagir à une attaque
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous pensez avoir cliqué sur un lien piégé. Quelle est la première bonne réaction ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 5), 1, 'Isoler l''appareil limite la propagation, et prévenir vite permet d''agir (changer les mots de passe depuis un appareil sain, analyser la machine).');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Continuer à travailler normalement', FALSE),
  (@q, 'texte', 'Déconnecter l''appareil du réseau et prévenir le service informatique', TRUE),
  (@q, 'texte', 'Envoyer le lien à des collègues pour qu''ils vérifient', FALSE),
  (@q, 'texte', 'Supprimer le message sans rien dire', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous avez donné votre mot de passe sur un faux site. Que faites-vous en premier ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 5), 1, 'Plus on attend, plus l''attaquant a de temps pour se connecter. Activez aussi la double authentification.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Rien, car personne ne le saura', FALSE),
  (@q, 'texte', 'Éteindre la box', FALSE),
  (@q, 'texte', 'Attendre de voir s''il se passe quelque chose', FALSE),
  (@q, 'texte', 'Le changer immédiatement sur le vrai site, et partout où il est réutilisé', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Après un piratage de compte, que faut-il activer ensuite ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 5), 2, 'La double authentification empêche l''attaquant de revenir avec le mot de passe seul.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La double authentification, et vérifier les appareils connectés', TRUE),
  (@q, 'texte', 'Rien de plus', FALSE),
  (@q, 'texte', 'La navigation privée', FALSE),
  (@q, 'texte', 'Le même mot de passe sur tous les sites', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel site public français aide les victimes d''actes de cybermalveillance ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 5), 2, 'Ce site propose un diagnostic, des conseils et une mise en relation avec des professionnels près de chez soi.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'impots.gouv.fr', FALSE),
  (@q, 'texte', 'ameli.fr', FALSE),
  (@q, 'texte', 'cybermalveillance.gouv.fr', TRUE),
  (@q, 'texte', 'meteofrance.fr', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous avez saisi votre numéro de carte bancaire sur un faux site. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 5), 3, 'Faire opposition bloque la carte avant que l''escroc ne puisse l''utiliser. Contactez ensuite la banque pour contester d''éventuels débits.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Attendre de voir s''il y a des débits', FALSE),
  (@q, 'texte', 'Changer le mot de passe du site', FALSE),
  (@q, 'texte', 'Faire opposition immédiatement auprès de la banque', TRUE),
  (@q, 'texte', 'Supprimer l''historique de navigation', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi garder des preuves (captures d''écran, e-mail d''origine) après une attaque ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 5), 3, 'Les preuves aident à contester une opération et à identifier les responsables.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour porter plainte et aider la banque ou les enquêteurs', TRUE),
  (@q, 'texte', 'Pour pouvoir les réutiliser', FALSE),
  (@q, 'texte', 'Pour éviter d''attraper un virus', FALSE),
  (@q, 'texte', 'Cela ne sert à rien', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Dans la gestion d''un incident, que signifie « contenir » avant « éradiquer » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 5), 4, 'Les étapes classiques sont : préparer, détecter, contenir, éradiquer, récupérer, puis tirer les enseignements.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Effacer tous les fichiers immédiatement', FALSE),
  (@q, 'texte', 'Ignorer l''incident', FALSE),
  (@q, 'texte', 'Payer l''attaquant', FALSE),
  (@q, 'texte', 'Limiter la propagation en isolant les systèmes avant de supprimer la cause et de restaurer', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi vaut-il mieux déconnecter du réseau une machine suspecte plutôt que de l''éteindre brutalement, si une analyse est prévue ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 2) AND ordre = 5), 4, 'On isole la machine du réseau, puis on suit les consignes du service informatique qui décidera de l''analyse.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Risque d''explosion de la batterie', FALSE),
  (@q, 'texte', 'La mémoire vive peut contenir des preuves qui disparaissent à l''extinction', TRUE),
  (@q, 'texte', 'L''ordinateur ne se rallumerait plus', FALSE),
  (@q, 'texte', 'Les virus se multiplient à l''extinction', FALSE);

-- Monde 3 / Sujet 1 : Une phrase solide
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Lequel de ces mots de passe est le plus solide ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 1), 1, 'Plus un mot de passe est long, plus il est difficile à deviner. Une phrase longue, facile à retenir et unique est un excellent choix.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', '123456', FALSE),
  (@q, 'texte', 'Mon chat dort trois heures sur le canapé', TRUE),
  (@q, 'texte', 'azerty', FALSE),
  (@q, 'texte', 'motdepasse2024', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qui rend un mot de passe difficile à deviner ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 1), 1, 'Les informations personnelles (date, prénom, animal) sont les premières que les attaquants essaient.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Une date de naissance', FALSE),
  (@q, 'texte', 'Le nom de son animal', FALSE),
  (@q, 'texte', 'Un mot du dictionnaire suivi d''un chiffre', FALSE),
  (@q, 'texte', 'Sa longueur et son caractère imprévisible', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel mot de passe est le plus faible ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 1), 2, 'Prénom plus année de naissance plus un symbole est très prévisible : les attaquants testent ces formes en premier.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Marie2005!', TRUE),
  (@q, 'texte', 'cheval-lune-brique-orage', FALSE),
  (@q, 'texte', 'Le café du matin me rend heureux', FALSE),
  (@q, 'texte', 'Un mot de passe de 20 caractères aléatoires généré par un gestionnaire', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi « P@ssw0rd » est-il un mauvais mot de passe malgré les symboles ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 1), 2, 'Remplacer « a » par « @ » ou « o » par « 0 » n''apporte presque rien : ces astuces sont déjà dans les dictionnaires d''attaque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il est trop long', FALSE),
  (@q, 'texte', 'Il ne contient pas de majuscule', FALSE),
  (@q, 'texte', 'Ces substitutions classiques sont connues des attaquants et présentes dans leurs listes', TRUE),
  (@q, 'texte', 'Il contient trop de chiffres', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une attaque par force brute ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 1), 3, 'Plus le mot de passe est long, plus le nombre de combinaisons à tester devient énorme.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Voler le mot de passe par un faux e-mail', FALSE),
  (@q, 'texte', 'Deviner le mot de passe en observant l''écran', FALSE),
  (@q, 'texte', 'Essayer systématiquement de nombreuses combinaisons jusqu''à trouver le bon mot de passe', TRUE),
  (@q, 'texte', 'Casser le clavier de l''utilisateur', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi recommande-t-on une phrase de passe de plusieurs mots au hasard ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 1), 3, 'Quatre ou cinq mots tirés au hasard offrent beaucoup de combinaisons et restent plus faciles à retenir qu''une suite de symboles.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elle est longue donc difficile à deviner, tout en restant facile à mémoriser', TRUE),
  (@q, 'texte', 'Elle est plus courte qu''un mot de passe classique', FALSE),
  (@q, 'texte', 'Elle est imposée par la loi', FALSE),
  (@q, 'texte', 'Elle ne peut pas contenir d''espaces', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que mesure l''entropie d''un mot de passe ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 1), 4, 'Plus l''entropie est élevée, plus le nombre d''essais nécessaires pour le trouver est grand. Un mot de passe choisi au hasard en a plus qu''un mot de passe « malin » mais prévisible.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Sa date d''expiration', FALSE),
  (@q, 'texte', 'Sa longueur exacte', FALSE),
  (@q, 'texte', 'Son niveau de chiffrement', FALSE),
  (@q, 'texte', 'Son imprévisibilité, exprimée en bits', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une attaque par dictionnaire ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 1), 4, 'Les listes contiennent des millions de mots de passe réellement utilisés, issus de fuites de données.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Lire un dictionnaire pour trouver des idées', FALSE),
  (@q, 'texte', 'Tester des mots de passe courants et leurs variantes à partir d''une liste', TRUE),
  (@q, 'texte', 'Voler le dictionnaire de l''utilisateur', FALSE),
  (@q, 'texte', 'Envoyer un dictionnaire par e-mail', FALSE);

-- Monde 3 / Sujet 2 : Un compte, un mot de passe
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi faut-il un mot de passe différent pour chaque compte ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 2), 1, 'Les pirates essaient un mot de passe volé sur d''autres sites. Avec un mot de passe unique par compte, une fuite reste limitée.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour avoir moins de mots de passe à retenir', FALSE),
  (@q, 'texte', 'Si l''un est volé, les autres comptes restent protégés', TRUE),
  (@q, 'texte', 'Parce que tous les sites l''exigent', FALSE),
  (@q, 'texte', 'Pour que les mots de passe expirent plus vite', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Votre mot de passe est réutilisé sur 5 sites et l''un d''eux est piraté. Que risquez-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 2), 1, 'Les attaquants testent automatiquement les identifiants volés sur d''autres services.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Rien, les autres sites sont protégés', FALSE),
  (@q, 'texte', 'Seulement le site piraté', FALSE),
  (@q, 'texte', 'Un virus sur votre ordinateur', FALSE),
  (@q, 'texte', 'Que les quatre autres comptes soient aussi attaqués', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que le « credential stuffing » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 2), 2, 'L''attaque est automatisée et réussit à cause de la réutilisation des mots de passe.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Tester sur de nombreux sites des identifiants volés ailleurs', TRUE),
  (@q, 'texte', 'Remplir automatiquement un formulaire', FALSE),
  (@q, 'texte', 'Stocker ses mots de passe dans un fichier', FALSE),
  (@q, 'texte', 'Chiffrer ses identifiants', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel service permet de vérifier si votre adresse e-mail apparaît dans une fuite de données ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 2), 2, 'Si votre adresse apparaît dans une fuite, changez le mot de passe du compte concerné et partout où il est réutilisé.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Wikipédia', FALSE),
  (@q, 'texte', 'YouTube', FALSE),
  (@q, 'texte', 'Have I Been Pwned', TRUE),
  (@q, 'texte', 'Google Maps', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Votre adresse apparaît dans une fuite avec un mot de passe que vous utilisez encore. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 2), 3, 'Un mot de passe fuité doit être considéré comme connu de tous.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Ne rien faire', FALSE),
  (@q, 'texte', 'Supprimer son adresse e-mail', FALSE),
  (@q, 'texte', 'Le changer partout où il est utilisé, avec un mot de passe unique pour chaque compte', TRUE),
  (@q, 'texte', 'Changer seulement la dernière lettre', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi changer « Motdepasse1 » en « Motdepasse2 » est-il peu efficace ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 2), 3, 'Un nouveau mot de passe doit être sans rapport avec l''ancien.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les attaquants testent ces variantes évidentes', TRUE),
  (@q, 'texte', 'C''est trop long à retenir', FALSE),
  (@q, 'texte', 'Le site refuse les chiffres', FALSE),
  (@q, 'texte', 'Le mot de passe devient plus lisible', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert le « sel » (salt) ajouté à un mot de passe côté serveur avant le hachage ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 2), 4, 'Le sel est une valeur aléatoire différente pour chaque utilisateur, ce qui ralentit les attaques par tables précalculées.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'À rendre le mot de passe plus salé à lire', FALSE),
  (@q, 'texte', 'À supprimer le mot de passe après utilisation', FALSE),
  (@q, 'texte', 'À envoyer le mot de passe par e-mail', FALSE),
  (@q, 'texte', 'À éviter que deux mots de passe identiques donnent la même empreinte', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi un site ne doit-il jamais stocker les mots de passe en clair ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 2), 4, 'On stocke une empreinte du mot de passe (hachage avec sel), pas le mot de passe lui-même.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Cela prend trop de place', FALSE),
  (@q, 'texte', 'En cas de fuite, ils seraient immédiatement utilisables : il faut les hacher', TRUE),
  (@q, 'texte', 'Les caractères spéciaux sont interdits', FALSE),
  (@q, 'texte', 'Cela ralentit le site', FALSE);

-- Monde 3 / Sujet 3 : Le coffre-fort
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert un gestionnaire de mots de passe ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 3), 1, 'Il retient les mots de passe à votre place, et vous n''avez plus qu''un seul mot de passe principal solide à retenir.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'À deviner les mots de passe oubliés des autres utilisateurs', FALSE),
  (@q, 'texte', 'À stocker ses mots de passe de façon chiffrée et à en générer de solides', TRUE),
  (@q, 'texte', 'À envoyer ses mots de passe à ses contacts', FALSE),
  (@q, 'texte', 'À remplacer l''antivirus', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que faut-il retenir quand on utilise un gestionnaire de mots de passe ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 3), 1, 'Le mot de passe principal ouvre le coffre : il doit être long, unique et ne jamais être noté en clair.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Tous ses mots de passe', FALSE),
  (@q, 'texte', 'Aucun mot de passe', FALSE),
  (@q, 'texte', 'Le dernier mot de passe créé', FALSE),
  (@q, 'texte', 'Un seul mot de passe principal solide', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Comment utiliser le générateur d''un gestionnaire de mots de passe ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 3), 2, 'Comme le gestionnaire le retient, il n''y a aucune raison de choisir un mot de passe facile.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Créer un mot de passe long et aléatoire, différent pour chaque compte', TRUE),
  (@q, 'texte', 'Générer le même mot de passe pour tous les comptes', FALSE),
  (@q, 'texte', 'Partager le mot de passe avec ses amis', FALSE),
  (@q, 'texte', 'Générer un mot de passe court pour s''en souvenir', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Où est-il déconseillé d''enregistrer ses mots de passe dans le navigateur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 3), 2, 'Sur un appareil partagé, la personne suivante peut utiliser les mots de passe enregistrés.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Sur son téléphone personnel protégé par un code', FALSE),
  (@q, 'texte', 'Dans un gestionnaire chiffré', FALSE),
  (@q, 'texte', 'Sur un ordinateur partagé ou public', TRUE),
  (@q, 'texte', 'Dans un coffre-fort dédié', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel risque reste présent même avec un gestionnaire de mots de passe ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 3), 3, 'On protège aussi le gestionnaire par une double authentification.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Aucun risque', FALSE),
  (@q, 'texte', 'Le gestionnaire efface les mots de passe tout seul', FALSE),
  (@q, 'texte', 'Si le mot de passe principal est faible ou volé, tout le coffre est exposé', TRUE),
  (@q, 'texte', 'Les mots de passe deviennent identiques', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi ne faut-il pas noter ses mots de passe dans un fichier « mots_de_passe.txt » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 3), 3, 'Un fichier en clair n''offre aucune protection. Un gestionnaire chiffre son contenu.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il est lisible par toute personne ou tout logiciel malveillant qui accède à l''appareil', TRUE),
  (@q, 'texte', 'Il prend trop de place', FALSE),
  (@q, 'texte', 'Il est chiffré automatiquement', FALSE),
  (@q, 'texte', 'Il efface les mots de passe', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie « zero-knowledge » pour un gestionnaire de mots de passe ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 3), 4, 'Même si le fournisseur est piraté, les données volées restent chiffrées.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le gestionnaire n''enregistre aucun mot de passe', FALSE),
  (@q, 'texte', 'Il ne conserve aucune donnée', FALSE),
  (@q, 'texte', 'Le coffre est effacé à chaque utilisation', FALSE),
  (@q, 'texte', 'Le fournisseur ne peut pas lire votre coffre : il est chiffré avec une clé qu''il ne connaît pas', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que se passe-t-il souvent si l''on oublie le mot de passe principal d''un gestionnaire zero-knowledge ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 3), 4, 'Puisque le fournisseur ne connaît pas la clé, il ne peut pas déchiffrer le coffre à votre place.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le fournisseur le réinitialise toujours', FALSE),
  (@q, 'texte', 'Le coffre est irrécupérable sans clé de récupération : il faut conserver une clé de secours', TRUE),
  (@q, 'texte', 'Le coffre est envoyé par e-mail', FALSE),
  (@q, 'texte', 'Les mots de passe sont affichés en clair', FALSE);

-- Monde 3 / Sujet 4 : La double authentification
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''ajoute la double authentification ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 4), 1, 'Même si votre mot de passe est volé, un pirate ne peut pas se connecter sans ce deuxième élément.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un deuxième mot de passe identique au premier', FALSE),
  (@q, 'texte', 'Une deuxième preuve d''identité en plus du mot de passe, par exemple un code reçu sur le téléphone', TRUE),
  (@q, 'texte', 'Une deuxième adresse e-mail', FALSE),
  (@q, 'texte', 'Une sauvegarde automatique du compte', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel est un exemple de deuxième facteur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 4), 1, 'Les deux facteurs doivent être de nature différente : ce que l''on sait (mot de passe) et ce que l''on possède (téléphone, clé).');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Son nom d''utilisateur', FALSE),
  (@q, 'texte', 'Une seconde copie du mot de passe', FALSE),
  (@q, 'texte', 'Son adresse e-mail', FALSE),
  (@q, 'texte', 'Un code généré par une application d''authentification', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel deuxième facteur est généralement plus sûr qu''un SMS ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 4), 2, 'Les SMS peuvent être interceptés ou détournés. Une application ou une clé physique sont plus robustes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Une application d''authentification ou une clé de sécurité', TRUE),
  (@q, 'texte', 'Une question secrète', FALSE),
  (@q, 'texte', 'Un code envoyé par e-mail', FALSE),
  (@q, 'texte', 'Un deuxième SMS', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi la double authentification protège-t-elle même si votre mot de passe a fuité ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 4), 2, 'C''est pourquoi on l''active sur tous les comptes importants (messagerie, banque, réseaux sociaux).');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elle efface les mots de passe volés', FALSE),
  (@q, 'texte', 'Elle change automatiquement le mot de passe', FALSE),
  (@q, 'texte', 'L''attaquant a aussi besoin du second facteur, que vous seul possédez', TRUE),
  (@q, 'texte', 'Elle bloque tous les sites', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous recevez un code de double authentification que vous n''avez pas demandé. Que signifie-t-il ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 4), 3, 'Ne communiquez jamais le code, et changez le mot de passe du compte concerné.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'C''est une mise à jour du site', FALSE),
  (@q, 'texte', 'C''est un cadeau du site', FALSE),
  (@q, 'texte', 'Quelqu''un essaie peut-être de se connecter avec votre mot de passe : il faut le changer', TRUE),
  (@q, 'texte', 'C''est une erreur sans importance', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi conserver les codes de secours de la double authentification ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 4), 3, 'Ils se rangent en lieu sûr, par exemple imprimés ou dans le gestionnaire de mots de passe.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour retrouver l''accès au compte si on perd son téléphone', TRUE),
  (@q, 'texte', 'Pour les partager avec ses amis', FALSE),
  (@q, 'texte', 'Pour désactiver la sécurité', FALSE),
  (@q, 'texte', 'Pour augmenter son score', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle est la faiblesse d''une double authentification par SMS ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 4), 4, 'Dans le SIM swapping, un fraudeur obtient une SIM qui reprend votre numéro et reçoit vos codes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les SMS sont toujours chiffrés de bout en bout', FALSE),
  (@q, 'texte', 'Elle exige une connexion Internet permanente', FALSE),
  (@q, 'texte', 'Elle ne marche qu''en France', FALSE),
  (@q, 'texte', 'Le numéro peut être détourné (SIM swapping) ou les SMS interceptés', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''un code TOTP ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 4), 4, 'Une application d''authentification génère un nouveau code toutes les 30 secondes environ, sans réseau.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un code envoyé par courrier postal', FALSE),
  (@q, 'texte', 'Un code à usage unique et temporaire, calculé à partir d''un secret partagé et de l''heure', TRUE),
  (@q, 'texte', 'Un mot de passe permanent', FALSE),
  (@q, 'texte', 'Un code qui ne change jamais', FALSE);

-- Monde 3 / Sujet 5 : Récupérer son compte
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous avez oublié votre mot de passe. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 5), 1, 'Allez vous-même sur le site officiel en tapant son adresse, sans passer par un lien reçu dans un message.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je clique sur le lien d''un e-mail reçu qui promet de récupérer mon compte', FALSE),
  (@q, 'texte', 'J''utilise la fonction « mot de passe oublié » sur le site officiel', TRUE),
  (@q, 'texte', 'Je demande de l''aide à un inconnu qui me contacte en ligne', FALSE),
  (@q, 'texte', 'J''utilise le mot de passe d''un autre de mes comptes', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle information sert souvent à récupérer un compte ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 5), 1, 'Pensez à garder ces informations à jour pour ne pas perdre l''accès à vos comptes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Son signe astrologique', FALSE),
  (@q, 'texte', 'Sa couleur préférée', FALSE),
  (@q, 'texte', 'Son adresse IP', FALSE),
  (@q, 'texte', 'Une adresse e-mail ou un numéro de téléphone de récupération à jour', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi les questions secrètes (par exemple « nom de jeune fille de votre mère ») sont-elles peu sûres ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 5), 2, 'Si vous devez en utiliser une, répondez par un mot de passe aléatoire plutôt que par la vraie réponse.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les réponses se devinent ou se trouvent facilement (réseaux sociaux, état civil)', TRUE),
  (@q, 'texte', 'Elles sont trop longues', FALSE),
  (@q, 'texte', 'Elles sont obligatoires', FALSE),
  (@q, 'texte', 'Elles sont toujours chiffrées', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous recevez un e-mail de réinitialisation de mot de passe que vous n''avez pas demandé. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 5), 2, 'Quelqu''un a peut-être saisi votre adresse sur le site. Changez votre mot de passe si vous avez un doute.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je clique pour voir ce qui se passe', FALSE),
  (@q, 'texte', 'Je transfère le message à mes contacts', FALSE),
  (@q, 'texte', 'Je ne clique pas sur le lien, et je vérifie la sécurité de mon compte depuis le site officiel', TRUE),
  (@q, 'texte', 'Je réponds à l''expéditeur', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel risque si l''adresse e-mail de récupération d''un compte est elle-même piratée ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 5), 3, 'La messagerie est la clé de nombreux autres comptes : elle mérite le mot de passe le plus solide et la double authentification.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Aucun risque', FALSE),
  (@q, 'texte', 'Seulement la perte de quelques e-mails', FALSE),
  (@q, 'texte', 'L''attaquant peut réinitialiser les mots de passe de tous les comptes qui y sont liés', TRUE),
  (@q, 'texte', 'Le compte est supprimé', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Après avoir récupéré un compte piraté, que faut-il vérifier ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 5), 3, 'L''attaquant a pu laisser des moyens de revenir (redirection, numéro de récupération ajouté).');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les appareils connectés, les règles de redirection d''e-mails et les informations de récupération modifiées', TRUE),
  (@q, 'texte', 'La météo', FALSE),
  (@q, 'texte', 'La couleur du thème', FALSE),
  (@q, 'texte', 'Le fond d''écran', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi le lien de réinitialisation d''un mot de passe expire-t-il rapidement ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 5), 4, 'Le lien ne doit fonctionner qu''une fois et seulement pendant une courte durée.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour économiser de la place sur le serveur', FALSE),
  (@q, 'texte', 'Parce que la loi l''impose', FALSE),
  (@q, 'texte', 'À cause d''un bug du site', FALSE),
  (@q, 'texte', 'Pour limiter le temps pendant lequel un attaquant pourrait l''utiliser', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une passkey (clé d''accès) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 3) AND ordre = 5), 4, 'La passkey est liée au site légitime, ce qui la rend résistante au phishing.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un mot de passe très long', FALSE),
  (@q, 'texte', 'Un identifiant basé sur une paire de clés cryptographiques, déverrouillé par biométrie ou code, sans mot de passe à saisir', TRUE),
  (@q, 'texte', 'Une clé USB en bois', FALSE),
  (@q, 'texte', 'Un code SMS permanent', FALSE);

-- Monde 4 / Sujet 1 : Verrouiller son ordinateur
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que faut-il faire en quittant son poste quelques minutes ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 1), 1, 'Une session ouverte donne accès à vos fichiers et à vos comptes à toute personne qui passe.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le laisser tel quel, c''est rapide', FALSE),
  (@q, 'texte', 'Verrouiller la session (par exemple avec Windows + L sous Windows)', TRUE),
  (@q, 'texte', 'Baisser seulement la luminosité de l''écran', FALSE),
  (@q, 'texte', 'Fermer uniquement la fenêtre du navigateur', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel raccourci verrouille rapidement une session Windows ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 1), 1, 'Sur un Mac, le raccourci est Ctrl + Cmd + Q.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Ctrl + C', FALSE),
  (@q, 'texte', 'Alt + F4', FALSE),
  (@q, 'texte', 'Ctrl + Z', FALSE),
  (@q, 'texte', 'Windows + L', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi activer le verrouillage automatique après quelques minutes d''inactivité ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 1), 2, 'C''est un filet de sécurité qui protège même quand on s''éloigne distraitement.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Au cas où l''on oublie de verrouiller la session', TRUE),
  (@q, 'texte', 'Pour économiser de la place sur le disque', FALSE),
  (@q, 'texte', 'Pour accélérer l''ordinateur', FALSE),
  (@q, 'texte', 'Pour installer des mises à jour', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi activer le chiffrement du disque (BitLocker, FileVault) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 1), 2, 'Sans chiffrement, un voleur peut lire le disque en le branchant sur un autre ordinateur.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour que l''ordinateur démarre plus vite', FALSE),
  (@q, 'texte', 'Pour remplacer l''antivirus', FALSE),
  (@q, 'texte', 'Si l''ordinateur est volé, les données restent illisibles sans la clé', TRUE),
  (@q, 'texte', 'Pour libérer de la place', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Votre ordinateur portable est volé. Qu''est-ce qui protège le mieux vos fichiers ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 1), 3, 'Le mot de passe seul ne suffit pas : on peut retirer le disque. Le chiffrement protège les données elles-mêmes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un fond d''écran personnalisé', FALSE),
  (@q, 'texte', 'Votre nom collé sur l''appareil', FALSE),
  (@q, 'texte', 'Un disque chiffré et une session protégée par un mot de passe', TRUE),
  (@q, 'texte', 'Un autocollant « propriété privée »', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi est-il risqué d''utiliser un compte administrateur pour l''usage de tous les jours ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 1), 3, 'On utilise un compte standard au quotidien et l''administrateur seulement quand c''est nécessaire.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un logiciel malveillant hérite de droits élevés et peut modifier tout le système', TRUE),
  (@q, 'texte', 'L''ordinateur devient plus lent', FALSE),
  (@q, 'texte', 'Les mises à jour sont bloquées', FALSE),
  (@q, 'texte', 'L''accès à Internet est coupé', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie le principe du moindre privilège ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 1), 4, 'Moins de droits, c''est moins de dégâts possibles si un compte ou un logiciel est compromis.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Donner tous les droits à tout le monde', FALSE),
  (@q, 'texte', 'Supprimer tous les comptes utilisateurs', FALSE),
  (@q, 'texte', 'Limiter le temps de connexion', FALSE),
  (@q, 'texte', 'N''accorder que les droits nécessaires pour réaliser une tâche', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel est le rôle d''un pare-feu (firewall) local ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 1), 4, 'Il bloque les connexions non autorisées vers et depuis l''ordinateur, mais il ne remplace pas un antivirus.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Chiffrer le disque dur', FALSE),
  (@q, 'texte', 'Filtrer les connexions réseau entrantes et sortantes selon des règles', TRUE),
  (@q, 'texte', 'Supprimer les virus déjà installés', FALSE),
  (@q, 'texte', 'Sauvegarder les fichiers', FALSE);

-- Monde 4 / Sujet 2 : Les mises à jour
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi faut-il installer les mises à jour ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 2), 1, 'Une faille connue et non corrigée est une porte ouverte pour les attaquants.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elles ralentissent volontairement l''appareil', FALSE),
  (@q, 'texte', 'Elles corrigent des failles de sécurité que des attaquants pourraient exploiter', TRUE),
  (@q, 'texte', 'Elles servent uniquement à changer l''apparence', FALSE),
  (@q, 'texte', 'Elles ne concernent que les jeux vidéo', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que faire quand le système propose une mise à jour de sécurité ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 2), 1, 'Redémarrez l''appareil si c''est demandé : la mise à jour n''est parfois appliquée qu''après le redémarrage.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''ignorer pendant des mois', FALSE),
  (@q, 'texte', 'Désactiver définitivement les mises à jour', FALSE),
  (@q, 'texte', 'Attendre qu''un virus arrive', FALSE),
  (@q, 'texte', 'L''installer dès que possible', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi activer les mises à jour automatiques ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 2), 2, 'Une mise à jour automatique réduit le temps pendant lequel l''appareil reste vulnérable.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour ne pas oublier d''installer les correctifs de sécurité', TRUE),
  (@q, 'texte', 'Pour changer l''apparence de l''appareil', FALSE),
  (@q, 'texte', 'Pour voir plus de publicités', FALSE),
  (@q, 'texte', 'Pour économiser la batterie', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un logiciel n''est plus mis à jour par son éditeur (fin de support). Que faire ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 2), 2, 'Les failles découvertes après la fin du support ne sont plus corrigées.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Continuer à l''utiliser sans rien changer', FALSE),
  (@q, 'texte', 'Désactiver Internet sur toute la maison', FALSE),
  (@q, 'texte', 'Le remplacer par une version ou un logiciel encore supporté', TRUE),
  (@q, 'texte', 'Le renommer', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une faille « zero-day » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 2), 3, 'L''éditeur n''a eu « zéro jour » pour la corriger. On se protège en gardant tout à jour et en limitant l''exposition.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Une faille corrigée le jour même', FALSE),
  (@q, 'texte', 'Un virus qui s''active le lundi', FALSE),
  (@q, 'texte', 'Une faille inconnue de l''éditeur, exploitée avant la publication d''un correctif', TRUE),
  (@q, 'texte', 'Une panne de batterie', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi les objets connectés (caméra, ampoule, prise) doivent-ils aussi être mis à jour ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 2), 3, 'Un objet connecté oublié et non mis à jour peut devenir un point d''entrée dans le réseau de la maison.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Leur firmware peut contenir des failles exploitables à distance', TRUE),
  (@q, 'texte', 'Pour changer leur couleur', FALSE),
  (@q, 'texte', 'Ils n''ont pas besoin de mise à jour', FALSE),
  (@q, 'texte', 'Ils fonctionnent sans Internet', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi installer rapidement un correctif de sécurité après sa publication ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 2), 4, 'Dès qu''un correctif est publié, la faille devient publique, et les attaques augmentent.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le correctif expire au bout d''un jour', FALSE),
  (@q, 'texte', 'C''est obligatoire par la loi', FALSE),
  (@q, 'texte', 'Le correctif devient payant', FALSE),
  (@q, 'texte', 'Les attaquants analysent les correctifs pour exploiter la faille sur les systèmes non mis à jour', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Où faut-il télécharger une mise à jour du firmware d''un routeur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 2), 4, 'Un faux firmware peut contenir un logiciel malveillant qui prend le contrôle du routeur.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Via un lien reçu dans un message', FALSE),
  (@q, 'texte', 'Sur le site officiel du fabricant ou depuis l''interface d''administration', TRUE),
  (@q, 'texte', 'Sur un forum quelconque', FALSE),
  (@q, 'texte', 'Sur une clé USB trouvée', FALSE);

-- Monde 4 / Sujet 3 : Les clés USB
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous trouvez une clé USB dans la rue. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 3), 1, 'Une clé piégée peut installer un logiciel malveillant dès qu''elle est branchée, même pour la formater.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je la branche sur mon ordinateur pour retrouver son propriétaire', FALSE),
  (@q, 'texte', 'Je ne la branche pas et je la remets à un responsable', TRUE),
  (@q, 'texte', 'Je la branche sur un vieil ordinateur sans importance', FALSE),
  (@q, 'texte', 'Je la formate puis je la garde', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel risque présente une clé USB inconnue ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 3), 1, 'Les attaquants laissent volontairement des clés piégées dans des lieux publics.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elle est forcément trop lente', FALSE),
  (@q, 'texte', 'Elle est toujours déjà pleine', FALSE),
  (@q, 'texte', 'Elle n''a aucun risque', FALSE),
  (@q, 'texte', 'Elle peut contenir un logiciel malveillant qui se lance à la connexion', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous devez utiliser une clé USB prêtée. Quelle précaution prendre ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 3), 2, 'Une clé peut transporter des logiciels malveillants sans que son propriétaire le sache.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''analyser avec un antivirus avant d''ouvrir les fichiers', TRUE),
  (@q, 'texte', 'Ouvrir directement tous les fichiers', FALSE),
  (@q, 'texte', 'La brancher sur plusieurs ordinateurs', FALSE),
  (@q, 'texte', 'La renommer', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Comment protéger les données d''une clé USB en cas de perte ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 3), 2, 'Une clé chiffrée reste illisible sans la clé de déchiffrement, même si quelqu''un la trouve.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'En collant une étiquette « confidentiel »', FALSE),
  (@q, 'texte', 'En la cachant dans un tiroir', FALSE),
  (@q, 'texte', 'En les chiffrant', TRUE),
  (@q, 'texte', 'En renommant les fichiers', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une attaque « BadUSB » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 3), 3, 'L''ordinateur fait confiance à un clavier : l''appareil piégé peut lancer des commandes en quelques secondes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Une clé USB cassée', FALSE),
  (@q, 'texte', 'Une clé USB lente', FALSE),
  (@q, 'texte', 'Un appareil USB qui se fait passer pour un clavier et tape des commandes à l''insu de l''utilisateur', TRUE),
  (@q, 'texte', 'Un défaut de batterie', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi désactiver l''exécution automatique (autorun) des supports amovibles ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 3), 3, 'Sans autorun, un programme caché sur une clé ne se lance pas tout seul.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour empêcher un programme de se lancer sans action de l''utilisateur', TRUE),
  (@q, 'texte', 'Pour accélérer le démarrage', FALSE),
  (@q, 'texte', 'Pour économiser de l''énergie', FALSE),
  (@q, 'texte', 'Pour mieux voir les clés USB', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi une borne de recharge USB publique peut-elle poser problème ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 3), 4, 'Un câble « charge seule » ou un bloqueur de données limitent ce risque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La charge est toujours plus lente', FALSE),
  (@q, 'texte', 'Le câble est trop cher', FALSE),
  (@q, 'texte', 'Les bornes consomment trop', FALSE),
  (@q, 'texte', 'Le port peut aussi transmettre des données (« juice jacking ») : on préfère sa propre prise secteur', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que fait un bloqueur de données USB ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 3), 4, 'Il permet de recharger un appareil sans risquer d''échange de données avec le port.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il chiffre les données du téléphone', FALSE),
  (@q, 'texte', 'Il coupe les broches de données et ne laisse passer que l''alimentation', TRUE),
  (@q, 'texte', 'Il accélère la recharge', FALSE),
  (@q, 'texte', 'Il copie les données', FALSE);

-- Monde 4 / Sujet 4 : Protéger son téléphone
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel réglage protège le mieux un téléphone en cas de perte ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 4), 1, 'Sans verrouillage, la personne qui trouve le téléphone a accès à vos messages, vos photos et vos comptes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Garder l''écran sans verrouillage pour qu''on puisse le retrouver facilement', FALSE),
  (@q, 'texte', 'Un verrouillage d''écran par code, empreinte ou visage', TRUE),
  (@q, 'texte', 'Noter le code de déverrouillage au dos de la coque', FALSE),
  (@q, 'texte', 'Désactiver les mises à jour automatiques', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que faire si vous perdez votre téléphone ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 4), 1, 'Les systèmes proposent une fonction de localisation, de verrouillage et d''effacement à distance. L''opérateur peut bloquer la SIM.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Attendre qu''on le rapporte', FALSE),
  (@q, 'texte', 'Changer le fond d''écran', FALSE),
  (@q, 'texte', 'Racheter un téléphone sans rien faire d''autre', FALSE),
  (@q, 'texte', 'Le localiser et le verrouiller à distance, puis prévenir l''opérateur', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle fonction permet d''effacer un téléphone volé à distance ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 4), 2, 'Il faut l''avoir activée avant la perte. Le mode avion, au contraire, coupe la communication avec le téléphone.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La fonction de localisation et d''effacement à distance du système', TRUE),
  (@q, 'texte', 'Le mode avion', FALSE),
  (@q, 'texte', 'La luminosité automatique', FALSE),
  (@q, 'texte', 'Le mode silencieux', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi se méfier des applications installées en dehors de la boutique officielle ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 4), 2, 'Les boutiques officielles filtrent une partie des applications malveillantes, sans garantie totale.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elles sont toujours plus lentes', FALSE),
  (@q, 'texte', 'Elles sont toujours gratuites', FALSE),
  (@q, 'texte', 'Elles n''ont pas été contrôlées et peuvent contenir un logiciel malveillant', TRUE),
  (@q, 'texte', 'Elles sont toujours illégales', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que le « jailbreak » ou le « root » d''un téléphone, et quel est son risque ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 4), 3, 'Les protections intégrées (isolation des applications, vérification du système) sont alors affaiblies.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Réparer l''écran du téléphone', FALSE),
  (@q, 'texte', 'Accélérer la batterie', FALSE),
  (@q, 'texte', 'Contourner les protections du système, ce qui affaiblit la sécurité de l''appareil', TRUE),
  (@q, 'texte', 'Sauvegarder les données', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle précaution prendre avec un Wi-Fi public sur son téléphone ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 4), 3, 'Un réseau public peut être observé ou imité par un attaquant. HTTPS protège déjà une partie des échanges.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Éviter les opérations sensibles, ou utiliser un VPN de confiance', TRUE),
  (@q, 'texte', 'Se connecter à tous les réseaux ouverts', FALSE),
  (@q, 'texte', 'Désactiver le verrouillage d''écran', FALSE),
  (@q, 'texte', 'Y saisir ses mots de passe sans précaution', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que protège le code PIN de la carte SIM ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 4), 4, 'Sans ce code, quelqu''un qui vole votre SIM ne peut pas s''en servir pour téléphoner ou recevoir des SMS.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les mises à jour du système', FALSE),
  (@q, 'texte', 'La connexion Wi-Fi', FALSE),
  (@q, 'texte', 'Les photos du téléphone', FALSE),
  (@q, 'texte', 'L''utilisation de la SIM dans un autre téléphone sans connaître le code', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que faire avant de revendre ou de donner son téléphone ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 4), 4, 'La réinitialisation efface les données personnelles et les comptes associés.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Ne rien faire', FALSE),
  (@q, 'texte', 'Le sauvegarder, déconnecter ses comptes puis le réinitialiser aux paramètres d''usine', TRUE),
  (@q, 'texte', 'Retirer seulement la coque', FALSE),
  (@q, 'texte', 'Supprimer ses photos une par une', FALSE);

-- Monde 4 / Sujet 5 : Installer un logiciel
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Où faut-il télécharger un logiciel ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 5), 1, 'Les copies modifiées ou piratées contiennent souvent des logiciels malveillants.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Sur le premier site de téléchargement proposé par une publicité', FALSE),
  (@q, 'texte', 'Sur le site officiel de l''éditeur ou sur la boutique d''applications officielle', TRUE),
  (@q, 'texte', 'Sur un site inconnu qui propose la version « gratuite » d''un logiciel payant', FALSE),
  (@q, 'texte', 'Depuis un lien reçu dans un message d''un inconnu', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un site propose un logiciel payant « cracké » gratuitement. Pourquoi est-ce risqué ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 5), 1, 'Les versions piratées sont un moyen très courant de diffuser des logiciels malveillants.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Il est trop lourd', FALSE),
  (@q, 'texte', 'Il est moins joli', FALSE),
  (@q, 'texte', 'Il n''a pas de manuel', FALSE),
  (@q, 'texte', 'Il est souvent infecté par des logiciels malveillants', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que faut-il vérifier avant d''installer un logiciel ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 5), 2, 'Un logiciel inconnu, sans avis et téléchargé depuis une source douteuse est à éviter.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''éditeur, la source du téléchargement et les avis d''autres utilisateurs', TRUE),
  (@q, 'texte', 'La couleur de l''icône', FALSE),
  (@q, 'texte', 'La taille du fichier uniquement', FALSE),
  (@q, 'texte', 'Le nom du fichier uniquement', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pendant l''installation, des cases cochées proposent des logiciels supplémentaires. Que faire ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 5), 2, 'Les installateurs gratuits ajoutent parfois des barres d''outils ou des logiciels publicitaires.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Tout accepter', FALSE),
  (@q, 'texte', 'Cliquer sur « Suivant » sans lire', FALSE),
  (@q, 'texte', 'Lire chaque étape et décocher ce que l''on ne veut pas', TRUE),
  (@q, 'texte', 'Fermer l''ordinateur', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert la somme de contrôle (hash, par exemple SHA-256) publiée avec un téléchargement ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 5), 3, 'On calcule l''empreinte du fichier téléchargé et on la compare à celle publiée par l''éditeur.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'À chiffrer le fichier', FALSE),
  (@q, 'texte', 'À compresser le fichier', FALSE),
  (@q, 'texte', 'À vérifier que le fichier téléchargé n''a pas été modifié', TRUE),
  (@q, 'texte', 'À activer la licence', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un simple fond d''écran demande les droits administrateur pour s''installer. Pourquoi est-ce suspect ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 5), 3, 'Les droits administrateur ne se donnent que si le programme en a vraiment besoin.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un programme aussi simple n''a pas besoin de ces droits', TRUE),
  (@q, 'texte', 'C''est normal pour tous les programmes', FALSE),
  (@q, 'texte', 'C''est obligatoire', FALSE),
  (@q, 'texte', 'Cela accélère le fond d''écran', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que la signature numérique d''un logiciel ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 5), 4, 'Le système avertit quand un programme n''est pas signé ou quand la signature est invalide.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''autographe du développeur', FALSE),
  (@q, 'texte', 'Un mot de passe de licence', FALSE),
  (@q, 'texte', 'Un nom de fichier', FALSE),
  (@q, 'texte', 'Une preuve cryptographique de l''identité de l''éditeur et de l''intégrité du programme', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une attaque sur la chaîne d''approvisionnement logicielle (« supply chain ») ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 4) AND ordre = 5), 4, 'Les clients font confiance à la mise à jour, qui contient pourtant un code malveillant.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Voler des camions de livraison', FALSE),
  (@q, 'texte', 'Compromettre un fournisseur ou une mise à jour légitime pour infecter ses clients', TRUE),
  (@q, 'texte', 'Envoyer des e-mails de phishing', FALSE),
  (@q, 'texte', 'Chiffrer un ordinateur', FALSE);

-- Monde 5 / Sujet 1 : Les liens suspects
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Comment voir où mène un lien avant de cliquer dessus ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 1), 1, 'Le texte d''un lien peut cacher une tout autre adresse. Sur un téléphone, un appui long affiche l''adresse.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'En regardant sa couleur', FALSE),
  (@q, 'texte', 'En survolant le lien avec la souris pour afficher l''adresse réelle', TRUE),
  (@q, 'texte', 'En vérifiant seulement le texte affiché', FALSE),
  (@q, 'texte', 'En cliquant puis en fermant vite la page', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Dans quel cas un lien est-il le plus suspect ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 1), 1, 'Un lien inattendu qui pousse à agir vite est le schéma typique du phishing.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Quand vous l''avez saisi vous-même', FALSE),
  (@q, 'texte', 'Quand il est dans vos favoris', FALSE),
  (@q, 'texte', 'Quand un ami vous l''envoie en réponse à votre demande', FALSE),
  (@q, 'texte', 'Quand il arrive dans un message inattendu avec un ton urgent', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un QR code collé sur un parcmètre vous invite à payer. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 1), 2, 'Les faux QR codes (« quishing ») mènent vers de faux sites de paiement.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je vérifie qu''il n''a pas été collé par-dessus l''original, et je préfère l''application officielle', TRUE),
  (@q, 'texte', 'Je le scanne sans réfléchir', FALSE),
  (@q, 'texte', 'Je paie le plus vite possible', FALSE),
  (@q, 'texte', 'Je le partage à mes amis', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Comment vérifier un lien raccourci sans cliquer dessus ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 1), 2, 'Un lien raccourci masque la destination. Des outils d''expansion d''URL montrent l''adresse finale.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Cliquer très vite', FALSE),
  (@q, 'texte', 'Le copier dans Word', FALSE),
  (@q, 'texte', 'Utiliser un service qui affiche l''adresse réelle derrière le lien raccourci', TRUE),
  (@q, 'texte', 'Redémarrer l''ordinateur', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi un lien caché dans un PDF ou une image doit-il aussi être vérifié ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 1), 3, 'Le danger vient de la destination du lien, pas de son apparence.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les PDF ne contiennent jamais de liens', FALSE),
  (@q, 'texte', 'Les images sont toujours sûres', FALSE),
  (@q, 'texte', 'Les liens peuvent y être cachés comme dans un texte et mener vers un site piégé', TRUE),
  (@q, 'texte', 'Seuls les liens en bleu sont dangereux', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous avez cliqué sur un lien suspect et arrivez sur une page de connexion. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 1), 3, 'Même un faux mot de passe confirme au pirate que votre adresse est active.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je ferme la page sans rien saisir', TRUE),
  (@q, 'texte', 'Je saisis mon mot de passe pour voir', FALSE),
  (@q, 'texte', 'Je saisis un faux mot de passe pour tester', FALSE),
  (@q, 'texte', 'J''actualise la page', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi une « redirection ouverte » (open redirect) sur un site légitime intéresse-t-elle les attaquants ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 1), 4, 'Le lien paraît fiable car il commence par le nom d''un site connu.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elle accélère le site', FALSE),
  (@q, 'texte', 'Elle chiffre les liens', FALSE),
  (@q, 'texte', 'Elle supprime les cookies', FALSE),
  (@q, 'texte', 'Elle permet de créer un lien qui commence par le vrai domaine mais mène vers un site malveillant', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''un « drive-by download » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 1), 4, 'Garder le navigateur et le système à jour réduit ce risque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Télécharger un fichier en voiture', FALSE),
  (@q, 'texte', 'Le téléchargement automatique d''un logiciel malveillant en visitant simplement une page compromise', TRUE),
  (@q, 'texte', 'Un téléchargement volontaire d''un fichier', FALSE),
  (@q, 'texte', 'Un téléchargement très lent', FALSE);

-- Monde 5 / Sujet 2 : Comprendre HTTPS
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que garantit le cadenas (HTTPS) dans la barre d''adresse ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 2), 1, 'HTTPS protège la connexion, mais ne garantit pas l''honnêteté du site : un site frauduleux peut aussi l''utiliser.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Que le site est honnête et sans danger', FALSE),
  (@q, 'texte', 'Que les échanges entre vous et le site sont chiffrés', TRUE),
  (@q, 'texte', 'Que votre ordinateur est protégé contre les virus', FALSE),
  (@q, 'texte', 'Que le site est un site officiel', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie le « s » de HTTPS ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 2), 1, 'HTTPS est la version chiffrée de HTTP.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Site', FALSE),
  (@q, 'texte', 'Serveur', FALSE),
  (@q, 'texte', 'Standard', FALSE),
  (@q, 'texte', 'Sécurisé : les échanges sont chiffrés', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie « http:// » (sans s) sur une page de connexion ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 2), 2, 'Évitez de saisir un mot de passe ou des données sensibles sur une page sans HTTPS.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les données saisies circulent sans chiffrement', TRUE),
  (@q, 'texte', 'Le site est plus rapide', FALSE),
  (@q, 'texte', 'Le site est officiel', FALSE),
  (@q, 'texte', 'Le site est ancien mais sûr', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un site frauduleux peut-il avoir un cadenas ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 2), 2, 'Il faut aussi vérifier l''adresse du site et ne pas se fier uniquement au cadenas.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Non, jamais', FALSE),
  (@q, 'texte', 'Seulement s''il est gratuit', FALSE),
  (@q, 'texte', 'Oui, le cadenas garantit seulement le chiffrement de la connexion', TRUE),
  (@q, 'texte', 'Seulement le week-end', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert un certificat numérique d''un site web ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 2), 3, 'Le navigateur vérifie le certificat avant d''établir la connexion chiffrée.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'À installer un antivirus', FALSE),
  (@q, 'texte', 'À acheter une licence', FALSE),
  (@q, 'texte', 'À prouver l''identité du site (délivré par une autorité de certification) et à permettre le chiffrement', TRUE),
  (@q, 'texte', 'À stocker les mots de passe', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Le navigateur affiche « Votre connexion n''est pas privée » (certificat invalide). Que faire ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 2), 3, 'L''avertissement peut signaler un certificat expiré, un faux site ou une interception de la connexion.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Ne pas continuer, surtout pour saisir des identifiants', TRUE),
  (@q, 'texte', 'Continuer quand même', FALSE),
  (@q, 'texte', 'Ignorer l''avertissement', FALSE),
  (@q, 'texte', 'Désactiver la protection du navigateur', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle attaque est facilitée sur un Wi-Fi public par un site sans HTTPS ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 2), 4, 'Avec HTTPS, une personne qui intercepte les données ne peut pas les lire facilement.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La surchauffe de l''appareil', FALSE),
  (@q, 'texte', 'La panne de la box', FALSE),
  (@q, 'texte', 'Le piratage du clavier', FALSE),
  (@q, 'texte', 'L''interception de la connexion (attaque de l''homme du milieu) : lecture ou modification des échanges', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert HSTS ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 2), 4, 'HSTS empêche de revenir sur une connexion non chiffrée par erreur ou par attaque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'À hacher les mots de passe', FALSE),
  (@q, 'texte', 'À obliger le navigateur à utiliser HTTPS pour un site, même si l''on tape http://', TRUE),
  (@q, 'texte', 'À supprimer les cookies', FALSE),
  (@q, 'texte', 'À voyager plus vite sur Internet', FALSE);

-- Monde 5 / Sujet 3 : Les extensions
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Avant d''installer une extension de navigateur, que faut-il vérifier ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 3), 1, 'Une extension peut lire ce que vous faites sur les sites. Il faut donc se méfier de celles qui demandent trop de droits.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Qu''elle est gratuite', FALSE),
  (@q, 'texte', 'L''éditeur, les avis et les permissions qu''elle demande', TRUE),
  (@q, 'texte', 'Qu''elle est proposée dans une publicité', FALSE),
  (@q, 'texte', 'Qu''elle a une jolie icône', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Où faut-il télécharger une extension de navigateur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 3), 1, 'Même la boutique officielle n''est pas totalement sûre, mais elle filtre une partie des extensions malveillantes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Depuis un lien reçu dans un message', FALSE),
  (@q, 'texte', 'Sur n''importe quel site de téléchargement', FALSE),
  (@q, 'texte', 'Depuis une clé USB trouvée', FALSE),
  (@q, 'texte', 'Sur la boutique officielle du navigateur', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Combien d''extensions faut-il garder installées ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 3), 2, 'Chaque extension est une porte d''entrée potentielle. Moins il y en a, mieux c''est.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Seulement celles dont on a vraiment besoin, en supprimant les autres', TRUE),
  (@q, 'texte', 'Le plus possible', FALSE),
  (@q, 'texte', 'Toutes celles que l''on a essayées', FALSE),
  (@q, 'texte', 'Aucune extension n''est utile', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Une extension de « coupons » demande de lire et modifier les données de tous les sites visités. Que faire ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 3), 2, 'Une extension de réductions n''a pas besoin de lire vos mots de passe et vos messages.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Accepter sans lire', FALSE),
  (@q, 'texte', 'Accepter pour avoir des coupons', FALSE),
  (@q, 'texte', 'Refuser : les permissions demandées sont excessives', TRUE),
  (@q, 'texte', 'Ignorer la demande', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi une extension peut-elle devenir dangereuse après son installation ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 3), 3, 'Une extension fiable aujourd''hui peut être rachetée par un acteur malveillant.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elle vieillit et s''use', FALSE),
  (@q, 'texte', 'Elle change d''icône', FALSE),
  (@q, 'texte', 'Elle peut être revendue ou mise à jour avec du code malveillant', TRUE),
  (@q, 'texte', 'Elle consomme plus de papier', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Le navigateur affiche des pubs inattendues et sa page d''accueil a changé. Que vérifier ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 3), 3, 'C''est un signe fréquent d''une extension indésirable ou malveillante.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les extensions installées, et supprimer celles qui sont inconnues', TRUE),
  (@q, 'texte', 'La souris', FALSE),
  (@q, 'texte', 'L''écran', FALSE),
  (@q, 'texte', 'Le clavier', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que peut faire une extension malveillante qui peut lire les données de tous les sites ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 3), 4, 'C''est pourquoi on lit les permissions avant d''installer.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Rien du tout', FALSE),
  (@q, 'texte', 'Changer la couleur de l''écran', FALSE),
  (@q, 'texte', 'Afficher seulement des publicités', FALSE),
  (@q, 'texte', 'Voir ce que vous saisissez (mots de passe, cartes bancaires) et voler vos cookies de session', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que permet à un attaquant un cookie de session volé ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 3), 4, 'Le cookie prouve que vous êtes connecté. Se déconnecter et révoquer les sessions invalide les cookies volés.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Rien', FALSE),
  (@q, 'texte', 'Se faire passer pour vous sur un site sans connaître votre mot de passe', TRUE),
  (@q, 'texte', 'Voir votre historique de navigation de l''an dernier', FALSE),
  (@q, 'texte', 'Supprimer le site', FALSE);

-- Monde 5 / Sujet 4 : Les permissions
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Une application de lampe de poche demande l''accès à vos contacts et à votre micro. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 4), 1, 'Une application ne doit demander que les autorisations utiles à sa fonction. En désinstallant après avoir accepté, vos données ont déjà pu être envoyées.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'J''accepte, c''est normal', FALSE),
  (@q, 'texte', 'Je refuse : ces accès n''ont aucun rapport avec son usage', TRUE),
  (@q, 'texte', 'J''accepte seulement le micro', FALSE),
  (@q, 'texte', 'J''accepte puis je la désinstalle', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle permission une application de retouche photo peut-elle légitimement demander ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 4), 1, 'La permission doit correspondre à la fonction de l''application.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La lecture de vos SMS', FALSE),
  (@q, 'texte', 'L''écoute permanente du micro', FALSE),
  (@q, 'texte', 'La gestion de vos appels', FALSE),
  (@q, 'texte', 'L''accès à vos photos', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Où modifier les permissions accordées à une application ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 4), 2, 'On peut à tout moment retirer une permission accordée trop vite.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Dans les paramètres du système, rubrique applications', TRUE),
  (@q, 'texte', 'Dans la corbeille', FALSE),
  (@q, 'texte', 'Dans le menu d''un jeu', FALSE),
  (@q, 'texte', 'Dans le moteur de recherche', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Une application météo demande votre position précise en permanence. Quelle alternative ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 4), 2, 'La position approximative suffit pour la météo, et elle limite le suivi.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Accepter toujours', FALSE),
  (@q, 'texte', 'Désactiver complètement le téléphone', FALSE),
  (@q, 'texte', 'Choisir « seulement pendant l''utilisation » ou une position approximative', TRUE),
  (@q, 'texte', 'Désinstaller toutes les applications', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi retirer les permissions que l''on n''utilise plus ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 4), 3, 'Moins une application a d''accès, moins elle peut en faire un mauvais usage.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour libérer de la mémoire', FALSE),
  (@q, 'texte', 'Pour augmenter la vitesse du téléphone', FALSE),
  (@q, 'texte', 'Pour limiter les données qu''une application peut collecter ou exposer en cas de compromission', TRUE),
  (@q, 'texte', 'Pour éviter les mises à jour', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un site demande l''autorisation d''envoyer des notifications. Que faire si l''on n''en a pas besoin ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 4), 3, 'Les notifications sont parfois utilisées pour afficher des publicités ou des messages d''arnaque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Refuser (bloquer les notifications)', TRUE),
  (@q, 'texte', 'Accepter pour pouvoir lire le site', FALSE),
  (@q, 'texte', 'Accepter puis supprimer les cookies', FALSE),
  (@q, 'texte', 'Cliquer sur tous les boutons', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi la permission d''accessibilité sur Android est-elle sensible ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 4), 4, 'N''accordez cette permission qu''à une application de confiance qui en a vraiment besoin.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elle permet de voir de loin', FALSE),
  (@q, 'texte', 'Elle change la couleur de l''écran', FALSE),
  (@q, 'texte', 'Elle augmente la taille des textes', FALSE),
  (@q, 'texte', 'Elle permet à une application de lire l''écran et d''agir à votre place, ce qui intéresse les logiciels malveillants', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie le principe de minimisation des données (RGPD) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 4), 4, 'Cela s''applique aux organisations qui collectent des données, et aux utilisateurs qui choisissent ce qu''ils donnent.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Réduire la taille des fichiers', FALSE),
  (@q, 'texte', 'Ne collecter ou ne donner que les données strictement nécessaires', TRUE),
  (@q, 'texte', 'Stocker toutes les données possibles', FALSE),
  (@q, 'texte', 'Chiffrer toutes les données', FALSE);

-- Monde 5 / Sujet 5 : Les appareils partagés
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que faut-il faire avant de quitter un ordinateur partagé (bibliothèque, salle de classe) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 5), 1, 'Sinon, la personne suivante peut accéder à vos comptes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Fermer simplement la fenêtre du navigateur', FALSE),
  (@q, 'texte', 'Se déconnecter de ses comptes et fermer sa session', TRUE),
  (@q, 'texte', 'Laisser la session ouverte pour la personne suivante', FALSE),
  (@q, 'texte', 'Enregistrer ses mots de passe dans le navigateur', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel mode de navigation limite les traces laissées sur un ordinateur public ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 5), 1, 'Il n''efface pas ce que voit le réseau, et il faut quand même se déconnecter de ses comptes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le mode sombre', FALSE),
  (@q, 'texte', 'Le plein écran', FALSE),
  (@q, 'texte', 'Le zoom', FALSE),
  (@q, 'texte', 'La navigation privée', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Faut-il cocher « Rester connecté » sur un ordinateur public ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 5), 2, 'Sinon, la personne suivante reste connectée à votre compte.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Non, jamais', TRUE),
  (@q, 'texte', 'Oui, pour gagner du temps', FALSE),
  (@q, 'texte', 'Oui, mais seulement pour la banque', FALSE),
  (@q, 'texte', 'Oui, si l''on revient dans 5 minutes', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous venez de vous déconnecter de votre messagerie sur un PC de bibliothèque. Que faire encore ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 5), 2, 'Les fichiers téléchargés restent accessibles aux utilisateurs suivants.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Rien, c''est terminé', FALSE),
  (@q, 'texte', 'Éteindre l''écran', FALSE),
  (@q, 'texte', 'Fermer la fenêtre de navigation privée et supprimer les fichiers téléchargés', TRUE),
  (@q, 'texte', 'Laisser les fichiers sur le bureau', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi éviter de saisir un mot de passe sensible sur un ordinateur public ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 5), 3, 'Un keylogger enregistre tout ce qui est tapé, mots de passe compris.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le clavier est usé', FALSE),
  (@q, 'texte', 'L''ordinateur est trop lent', FALSE),
  (@q, 'texte', 'Il peut y avoir un enregistreur de frappe (keylogger)', TRUE),
  (@q, 'texte', 'L''écran est trop petit', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous prêtez votre ordinateur à un ami. Quelle bonne pratique ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 5), 3, 'Un compte invité limite l''accès à vos fichiers et à vos comptes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Lui faire utiliser un compte invité séparé', TRUE),
  (@q, 'texte', 'Lui donner votre mot de passe', FALSE),
  (@q, 'texte', 'Désactiver l''antivirus', FALSE),
  (@q, 'texte', 'Laisser votre session ouverte', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''un keylogger ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 5), 4, 'Il peut voler vos mots de passe et vos messages sans que vous le sachiez.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un clavier sans fil', FALSE),
  (@q, 'texte', 'Un gestionnaire de mots de passe', FALSE),
  (@q, 'texte', 'Un antivirus', FALSE),
  (@q, 'texte', 'Un logiciel ou un matériel qui enregistre les touches tapées au clavier', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Comment limiter le risque d''un keylogger sur un appareil inconnu ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 5) AND ordre = 5), 4, 'Un appareil de confiance reste la meilleure solution pour les comptes importants.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Taper plus vite', FALSE),
  (@q, 'texte', 'Éviter de s''y connecter ; sinon, activer la double authentification et changer ensuite le mot de passe', TRUE),
  (@q, 'texte', 'Alterner majuscules et minuscules', FALSE),
  (@q, 'texte', 'Saisir le mot de passe lettre par lettre', FALSE);

-- Monde 6 / Sujet 1 : Sauvegarder ses fichiers
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle pratique de sauvegarde est la plus sûre ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 1), 1, 'En cas de panne, de vol ou de rançongiciel, la copie séparée reste intacte.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Garder une seule copie, sur le disque de l''ordinateur', FALSE),
  (@q, 'texte', 'Avoir plusieurs copies, sur des supports différents, dont une séparée de l''ordinateur', TRUE),
  (@q, 'texte', 'Copier le fichier dans un autre dossier du même disque', FALSE),
  (@q, 'texte', 'Sauvegarder une seule fois, puis ne plus y penser', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quelle fréquence faut-il sauvegarder des fichiers importants ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 1), 1, 'Le plus simple est d''automatiser la sauvegarde.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Jamais', FALSE),
  (@q, 'texte', 'Une seule fois dans sa vie', FALSE),
  (@q, 'texte', 'Seulement après les avoir perdus', FALSE),
  (@q, 'texte', 'Régulièrement, selon la fréquence à laquelle ils changent', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie la règle de sauvegarde « 3-2-1 » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 1), 2, 'Elle protège contre la panne, la perte, le vol et les sinistres comme un incendie.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', '3 copies, sur 2 supports différents, dont 1 hors site', TRUE),
  (@q, 'texte', '3 mots de passe, 2 comptes, 1 clé', FALSE),
  (@q, 'texte', '3 jours, 2 heures, 1 minute', FALSE),
  (@q, 'texte', '3 ordinateurs, 2 écrans, 1 clavier', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un service de synchronisation en ligne est-il une sauvegarde ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 1), 2, 'Une vraie sauvegarde conserve des versions anciennes qui ne sont pas modifiées par la synchronisation.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Oui, toujours', FALSE),
  (@q, 'texte', 'Oui, car il est en ligne', FALSE),
  (@q, 'texte', 'Pas forcément : une suppression ou un chiffrement par un rançongiciel se synchronise aussi', TRUE),
  (@q, 'texte', 'Oui, il protège de tout', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi garder une copie de sauvegarde hors site (autre lieu, cloud) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 1), 3, 'Si toutes les copies sont au même endroit, un seul sinistre peut tout détruire.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour qu''elle soit plus rapide', FALSE),
  (@q, 'texte', 'Pour qu''elle coûte moins cher', FALSE),
  (@q, 'texte', 'Pour survivre à un incendie, un vol ou une inondation du lieu principal', TRUE),
  (@q, 'texte', 'Ce n''est pas utile', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel est l''intérêt d''une sauvegarde « versionnée » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 1), 3, 'Si un fichier est abîmé sans qu''on s''en aperçoive, une ancienne version permet de le récupérer.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Retrouver une version antérieure d''un fichier (avant corruption ou chiffrement)', TRUE),
  (@q, 'texte', 'Prendre moins de place', FALSE),
  (@q, 'texte', 'Chiffrer les fichiers', FALSE),
  (@q, 'texte', 'Ouvrir les fichiers plus vite', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une sauvegarde incrémentale ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 1), 4, 'Elle est plus rapide et prend moins de place, mais la restauration nécessite la chaîne de sauvegardes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elle copie tout à chaque fois', FALSE),
  (@q, 'texte', 'Elle est toujours chiffrée', FALSE),
  (@q, 'texte', 'Elle est imprimée sur papier', FALSE),
  (@q, 'texte', 'Elle ne copie que ce qui a changé depuis la dernière sauvegarde', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi chiffrer les sauvegardes stockées hors site ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 1), 4, 'Une sauvegarde contient les mêmes données que l''original : elle mérite la même protection.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour accélérer les copies', FALSE),
  (@q, 'texte', 'Pour que personne d''autre ne puisse lire les données en cas de vol ou de fuite', TRUE),
  (@q, 'texte', 'Pour réduire la taille des fichiers', FALSE),
  (@q, 'texte', 'Pour changer leur format', FALSE);

-- Monde 6 / Sujet 2 : Sa vie privée
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle information est la plus risquée à publier publiquement ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 2), 1, 'Elle indique où vous habitez et quand le logement est vide, et elle aide aussi à usurper votre identité.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Une photo de paysage', FALSE),
  (@q, 'texte', 'Son adresse personnelle et ses dates de vacances', TRUE),
  (@q, 'texte', 'Son plat préféré', FALSE),
  (@q, 'texte', 'Son avis sur un film', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie « mettre son profil en privé » sur un réseau social ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 2), 1, 'Vérifiez aussi qui peut voir vos anciennes publications et vos photos.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le profil est supprimé', FALSE),
  (@q, 'texte', 'Le profil est hors ligne', FALSE),
  (@q, 'texte', 'Le profil devient payant', FALSE),
  (@q, 'texte', 'Seuls les contacts acceptés voient les publications', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi une photo publiée peut-elle révéler plus que prévu ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 2), 2, 'Certains réseaux retirent les métadonnées, pas tous. L''arrière-plan peut aussi montrer une adresse ou une plaque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les métadonnées (lieu, date) et l''arrière-plan donnent des indices', TRUE),
  (@q, 'texte', 'Les pixels contiennent un virus', FALSE),
  (@q, 'texte', 'Le fichier est trop lourd', FALSE),
  (@q, 'texte', 'Le filtre change les couleurs', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Une personne inconnue vous envoie une demande d''ami. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 2), 2, 'Un faux profil peut servir à collecter des informations sur vous et vos proches.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'J''accepte toujours', FALSE),
  (@q, 'texte', 'J''accepte pour avoir plus d''amis', FALSE),
  (@q, 'texte', 'Je vérifie qui elle est, et je refuse si je ne la connais pas', TRUE),
  (@q, 'texte', 'Je l''ignore sans bloquer', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que le droit à l''effacement du RGPD ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 2), 3, 'Il fait partie des droits que le RGPD donne aux personnes sur leurs données.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le droit d''effacer le disque de n''importe quel ordinateur', FALSE),
  (@q, 'texte', 'Le droit d''auteur', FALSE),
  (@q, 'texte', 'Le droit de demander à une organisation de supprimer vos données personnelles dans certains cas', TRUE),
  (@q, 'texte', 'Le droit de vote', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi vos informations publiques aident-elles les arnaqueurs ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 2), 3, 'Plus un message cite des détails vrais sur vous, plus on a tendance à lui faire confiance.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Ils s''en servent pour préparer des messages ou des appels crédibles (ingénierie sociale)', TRUE),
  (@q, 'texte', 'Elles ralentissent leurs ordinateurs', FALSE),
  (@q, 'texte', 'Elles les empêchent d''agir', FALSE),
  (@q, 'texte', 'Elles ne servent à rien', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''un traceur publicitaire (cookie tiers) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 2), 4, 'Les navigateurs permettent de bloquer ou de limiter ces cookies.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un cookie de cuisine', FALSE),
  (@q, 'texte', 'Un virus', FALSE),
  (@q, 'texte', 'Un mot de passe enregistré', FALSE),
  (@q, 'texte', 'Un élément qui suit votre navigation d''un site à l''autre pour construire un profil', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une « donnée à caractère personnel » selon le RGPD ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 2), 4, 'Par exemple un numéro de téléphone, une adresse IP ou une photo peuvent être des données personnelles.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Seulement le nom et le prénom', FALSE),
  (@q, 'texte', 'Toute information qui permet d''identifier une personne, directement ou indirectement', TRUE),
  (@q, 'texte', 'Seulement les données bancaires', FALSE),
  (@q, 'texte', 'Seulement les secrets professionnels', FALSE);

-- Monde 6 / Sujet 3 : Le chiffrement
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert le chiffrement ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 3), 1, 'Si un appareil chiffré est volé, ses données restent illisibles sans la clé.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'À compresser un fichier pour qu''il prenne moins de place', FALSE),
  (@q, 'texte', 'À rendre des données illisibles pour quelqu''un qui n''a pas la clé', TRUE),
  (@q, 'texte', 'À supprimer définitivement un fichier', FALSE),
  (@q, 'texte', 'À accélérer le transfert des données', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que faut-il pour lire des données chiffrées ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 3), 1, 'Sans la clé, les données sont pratiquement impossibles à lire.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un antivirus', FALSE),
  (@q, 'texte', 'Plus de mémoire', FALSE),
  (@q, 'texte', 'Un pare-feu', FALSE),
  (@q, 'texte', 'La clé de déchiffrement', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle est la différence entre chiffrement et hachage ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 3), 2, 'Le hachage sert à vérifier une donnée (mot de passe, fichier) sans pouvoir retrouver l''original.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le chiffrement est réversible avec la clé, le hachage est à sens unique', TRUE),
  (@q, 'texte', 'Il n''y a aucune différence', FALSE),
  (@q, 'texte', 'Le hachage est réversible, pas le chiffrement', FALSE),
  (@q, 'texte', 'Le hachage sert uniquement aux images', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que garantit le chiffrement de bout en bout d''une messagerie ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 3), 2, 'Même le fournisseur du service ne peut pas lire le contenu des messages.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Que le téléphone ne peut pas être volé', FALSE),
  (@q, 'texte', 'Que les contacts sont cachés', FALSE),
  (@q, 'texte', 'Seuls l''expéditeur et le destinataire peuvent lire les messages', TRUE),
  (@q, 'texte', 'Que les appels sont gratuits', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle est la différence entre chiffrement symétrique et asymétrique ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 3), 3, 'Le chiffrement asymétrique permet d''échanger sans avoir à partager un secret à l''avance (HTTPS, e-mails chiffrés).');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Symétrique : deux clés ; asymétrique : une seule', FALSE),
  (@q, 'texte', 'Il n''y a aucune différence', FALSE),
  (@q, 'texte', 'Symétrique : une même clé chiffre et déchiffre ; asymétrique : une clé publique et une clé privée', TRUE),
  (@q, 'texte', 'L''asymétrique ne sert que pour les disques', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que ne faut-il jamais partager en chiffrement asymétrique ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 3), 3, 'Quiconque possède votre clé privée peut déchiffrer vos messages et se faire passer pour vous.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La clé privée', TRUE),
  (@q, 'texte', 'La clé publique', FALSE),
  (@q, 'texte', 'Le message chiffré', FALSE),
  (@q, 'texte', 'Le nom de l''algorithme', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi ne faut-il pas inventer son propre algorithme de chiffrement ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 3), 4, 'En cryptographie, on utilise des algorithmes publics et éprouvés (comme AES).');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'C''est interdit par la loi', FALSE),
  (@q, 'texte', 'Cela ralentit l''ordinateur', FALSE),
  (@q, 'texte', 'Cela coûte trop cher', FALSE),
  (@q, 'texte', 'Les algorithmes éprouvés ont été analysés par la communauté, alors qu''un algorithme « maison » cache souvent des failles', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi MD5 et SHA-1 ne sont-ils plus recommandés en sécurité ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 3), 4, 'On utilise aujourd''hui des fonctions comme SHA-256 ou SHA-3.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Ils sont trop lents', FALSE),
  (@q, 'texte', 'Des collisions ont été trouvées : deux contenus différents peuvent avoir la même empreinte', TRUE),
  (@q, 'texte', 'Ils chiffrent trop fort', FALSE),
  (@q, 'texte', 'Ils ne fonctionnent plus sur Windows', FALSE);

-- Monde 6 / Sujet 4 : Partager un document
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Comment partager un document confidentiel avec un collègue ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 4), 1, 'On partage le minimum nécessaire, avec les personnes concernées seulement, et on ne donne jamais son mot de passe.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le publier avec un lien ouvert à tous', FALSE),
  (@q, 'texte', 'Le partager uniquement avec cette personne, avec les droits nécessaires (lecture seule si possible)', TRUE),
  (@q, 'texte', 'Donner son mot de passe à ce collègue', FALSE),
  (@q, 'texte', 'Le déposer sur un site de partage public', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un lien de partage « accessible à toute personne disposant du lien » est-il privé ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 4), 1, 'Un lien peut être transféré ou deviné. Préférez le partage avec des adresses précises.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Oui, car il est long', FALSE),
  (@q, 'texte', 'Oui, car il est caché', FALSE),
  (@q, 'texte', 'Oui, si on ne le dit à personne', FALSE),
  (@q, 'texte', 'Non : quiconque a le lien peut y accéder', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel droit donner à une personne qui doit seulement lire un document ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 4), 2, 'Moins de droits, c''est moins de risques d''erreur ou de suppression.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La lecture seule', TRUE),
  (@q, 'texte', 'La modification', FALSE),
  (@q, 'texte', 'La suppression', FALSE),
  (@q, 'texte', 'La propriété', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Le projet est terminé et le partage n''est plus nécessaire. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 4), 2, 'Les accès oubliés restent un risque, par exemple si un compte est piraté plus tard.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je laisse le partage actif', FALSE),
  (@q, 'texte', 'Je supprime mon compte', FALSE),
  (@q, 'texte', 'Je retire les accès', TRUE),
  (@q, 'texte', 'Je ne fais rien', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Vous envoyez un document par e-mail à la mauvaise personne. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 4), 3, 'Signaler vite permet de limiter les conséquences. Une fuite de données personnelles peut devoir être déclarée.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je ne fais rien', FALSE),
  (@q, 'texte', 'J''attends que quelqu''un le remarque', FALSE),
  (@q, 'texte', 'Je préviens le service informatique ou le responsable des données, et je demande la suppression du message', TRUE),
  (@q, 'texte', 'Je supprime le message de mes envoyés', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi supprimer les métadonnées d''un document avant de le publier ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 4), 3, 'Un document « propre » peut cacher d''anciennes versions ou des noms d''auteurs.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elles peuvent révéler l''auteur, l''historique de modifications ou des commentaires', TRUE),
  (@q, 'texte', 'Pour alléger le document', FALSE),
  (@q, 'texte', 'Pour changer la couleur du texte', FALSE),
  (@q, 'texte', 'Pour changer la police', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi est-ce une mauvaise idée d''envoyer le mot de passe d''un fichier chiffré par le même canal que le fichier ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 4), 4, 'On envoie le mot de passe par un autre canal (téléphone, messagerie différente).');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'C''est trop long', FALSE),
  (@q, 'texte', 'C''est obligatoire', FALSE),
  (@q, 'texte', 'Cela ralentit l''envoi', FALSE),
  (@q, 'texte', 'Une personne qui intercepte le message obtient les deux', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie le principe du « besoin d''en connaître » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 4), 4, 'Il limite le nombre de personnes exposées en cas de fuite.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Tout le monde accède à tout', FALSE),
  (@q, 'texte', 'Seules les personnes qui en ont besoin pour leur travail accèdent à l''information', TRUE),
  (@q, 'texte', 'Seuls les chefs ont accès aux informations', FALSE),
  (@q, 'texte', 'Tout le monde connaît les secrets', FALSE);

-- Monde 6 / Sujet 5 : Restaurer ses données
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi faut-il tester de temps en temps la restauration d''une sauvegarde ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 5), 1, 'Une sauvegarde incomplète ou corrompue ne se découvre souvent qu''au moment de la restaurer.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour la rendre plus petite', FALSE),
  (@q, 'texte', 'Pour vérifier qu''elle fonctionne vraiment le jour où on en a besoin', TRUE),
  (@q, 'texte', 'Pour effacer le fichier d''origine', FALSE),
  (@q, 'texte', 'Ce n''est pas utile : une sauvegarde fonctionne toujours', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que faire en premier si l''on supprime un fichier par erreur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 5), 1, 'La corbeille ou l''historique de versions permettent souvent de récupérer le fichier en quelques secondes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Réinstaller le système', FALSE),
  (@q, 'texte', 'Formater le disque', FALSE),
  (@q, 'texte', 'Éteindre définitivement l''ordinateur', FALSE),
  (@q, 'texte', 'Vérifier la corbeille ou les versions précédentes', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Après une infection par un virus, quand restaurer des données sauvegardées ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 5), 2, 'Restaurer sur une machine encore infectée peut chiffrer ou détruire de nouveau les données.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Après avoir supprimé la cause de l''infection, pour ne pas être de nouveau infecté', TRUE),
  (@q, 'texte', 'Tout de suite, sans rien vérifier', FALSE),
  (@q, 'texte', 'Jamais', FALSE),
  (@q, 'texte', 'Avant d''avoir isolé la machine', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi noter où se trouvent les sauvegardes et comment les restaurer ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 5), 2, 'Une procédure écrite évite de perdre du temps en cas de panne ou d''attaque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour décorer le bureau', FALSE),
  (@q, 'texte', 'Pour oublier la procédure', FALSE),
  (@q, 'texte', 'Pour agir vite le jour de l''incident, même si la personne habituelle est absente', TRUE),
  (@q, 'texte', 'Ce n''est pas utile', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que le RTO (Recovery Time Objective) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 5), 3, 'Par exemple : le site doit être de nouveau accessible en moins de 4 heures.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La taille de la sauvegarde', FALSE),
  (@q, 'texte', 'Le nombre de pannes par an', FALSE),
  (@q, 'texte', 'La durée maximale acceptable pour rétablir un service après un incident', TRUE),
  (@q, 'texte', 'La vitesse de la connexion', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que le RPO (Recovery Point Objective) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 5), 3, 'Si le RPO est de 24 h, il faut une sauvegarde au moins toutes les 24 h.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La quantité maximale de données que l''on accepte de perdre, exprimée en temps (par exemple 24 h)', TRUE),
  (@q, 'texte', 'Le prix de la sauvegarde', FALSE),
  (@q, 'texte', 'Le pourcentage de disque utilisé', FALSE),
  (@q, 'texte', 'La taille des fichiers', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi restaurer d''abord dans un environnement de test avant de remplacer les données en production ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 5), 4, 'Cela évite d''aggraver la situation avec une sauvegarde incomplète ou corrompue.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour que la restauration soit plus rapide', FALSE),
  (@q, 'texte', 'Pour que ce soit moins cher', FALSE),
  (@q, 'texte', 'Pour des raisons légales', FALSE),
  (@q, 'texte', 'Pour vérifier l''intégrité des données sans risquer d''écraser les données actuelles', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''un plan de reprise d''activité (PRA) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 6) AND ordre = 5), 4, 'Le PRA précise qui fait quoi, dans quel ordre et en combien de temps.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un plan de vacances de l''entreprise', FALSE),
  (@q, 'texte', 'Un ensemble de procédures pour rétablir les services et les données après un incident majeur', TRUE),
  (@q, 'texte', 'Un plan marketing', FALSE),
  (@q, 'texte', 'Un plan d''achat d''antivirus', FALSE);

-- Monde 7 / Sujet 1 : Les messages urgents
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un e-mail vous demande d''agir « dans les 10 minutes » sinon votre compte sera fermé. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 1), 1, 'Les escrocs créent la pression pour vous empêcher de réfléchir. Vérifiez par un autre canal, sans cliquer sur le message.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'J''obéis tout de suite pour ne pas perdre mon compte', FALSE),
  (@q, 'texte', 'Je me méfie : l''urgence est une technique d''arnaque, je vérifie sur le site officiel', TRUE),
  (@q, 'texte', 'Je réponds pour demander plus de temps', FALSE),
  (@q, 'texte', 'Je transfère le message à mes contacts', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle phrase est typique d''un message d''arnaque ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 1), 1, 'Une menace de blocage avec un délai court et un lien à cliquer est un schéma classique.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', '« Merci pour votre message, nous vous répondrons »', FALSE),
  (@q, 'texte', '« Voici le compte rendu de la réunion d''hier »', FALSE),
  (@q, 'texte', '« Rappel : votre rendez-vous est demain à 14 h »', FALSE),
  (@q, 'texte', '« Votre compte sera bloqué dans 24 h : cliquez ici »', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce que la « fraude au président » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 1), 2, 'Les victimes sont souvent des services comptables, poussés à agir vite et en secret.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un escroc se fait passer pour un dirigeant afin d''obtenir un virement urgent', TRUE),
  (@q, 'texte', 'Une élection truquée', FALSE),
  (@q, 'texte', 'Un virus qui infecte un ordinateur de direction', FALSE),
  (@q, 'texte', 'Du spam publicitaire', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un e-mail de votre « directeur » vous demande d''acheter des cartes cadeaux en urgence. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 1), 2, 'Une demande inhabituelle, urgente et confidentielle doit toujours être vérifiée par un autre canal.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'J''achète les cartes et j''envoie les codes', FALSE),
  (@q, 'texte', 'Je réponds avec les codes', FALSE),
  (@q, 'texte', 'Je vérifie par un autre canal (téléphone, en personne) avant toute action', TRUE),
  (@q, 'texte', 'Je transfère le message à d''autres collègues', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un message prétend venir des impôts et annonce un remboursement. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 1), 3, 'L''administration ne demande pas vos coordonnées bancaires par e-mail.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je clique pour récupérer l''argent', FALSE),
  (@q, 'texte', 'Je réponds avec mes coordonnées bancaires', FALSE),
  (@q, 'texte', 'Je ne clique pas, et je vais sur le site officiel en tapant moi-même l''adresse', TRUE),
  (@q, 'texte', 'J''appelle le numéro indiqué dans le message', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un fournisseur vous prévient par e-mail que son RIB a changé avant un virement. Quel réflexe ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 1), 3, 'C''est une fraude très courante : le message peut venir d''une boîte mail piratée ou usurpée.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Confirmer le changement avec un contact connu, par un autre moyen, avant de payer', TRUE),
  (@q, 'texte', 'Faire le virement vers le nouveau RIB', FALSE),
  (@q, 'texte', 'Répondre à l''e-mail pour confirmer', FALSE),
  (@q, 'texte', 'Accepter sans rien dire', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une compromission de messagerie professionnelle (BEC) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 1), 4, 'L''attaquant peut observer les échanges avant d''intervenir au meilleur moment pour tromper.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Une panne du serveur de messagerie', FALSE),
  (@q, 'texte', 'Un virus qui chiffre les fichiers', FALSE),
  (@q, 'texte', 'Du spam publicitaire', FALSE),
  (@q, 'texte', 'Une fraude où l''attaquant utilise ou usurpe une vraie boîte mail pour obtenir des paiements ou des informations', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quels éléments techniques aident à détecter un e-mail usurpé ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 1), 4, 'Ces mécanismes permettent de vérifier que le message vient bien du domaine annoncé.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La taille du message', FALSE),
  (@q, 'texte', 'Les en-têtes du message et les résultats SPF, DKIM et DMARC', TRUE),
  (@q, 'texte', 'La police utilisée', FALSE),
  (@q, 'texte', 'L''heure d''envoi', FALSE);

-- Monde 7 / Sujet 2 : Les pièces jointes
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle pièce jointe est la plus risquée ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 2), 1, 'Un exécutable ou des macros activées peuvent lancer un programme malveillant sur votre ordinateur.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un PDF attendu, envoyé par un collègue que vous connaissez', FALSE),
  (@q, 'texte', 'Un fichier .exe, ou un document qui demande d''« activer les macros », reçu d''un inconnu', TRUE),
  (@q, 'texte', 'Un fichier texte (.txt) envoyé par un ami', FALSE),
  (@q, 'texte', 'Une photo envoyée par un membre de votre famille', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle extension de fichier est la plus risquée en pièce jointe ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 2), 1, 'Un fichier .exe est un programme : il s''exécute sur l''ordinateur au lieu de seulement s''afficher.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', '.jpg', FALSE),
  (@q, 'texte', '.txt', FALSE),
  (@q, 'texte', '.png', FALSE),
  (@q, 'texte', '.exe', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un document Word demande « Activer le contenu » (macros). Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 2), 2, 'Les macros peuvent lancer des programmes malveillants. Elles sont désactivées par défaut pour cette raison.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je n''active rien si je ne suis pas sûr de l''origine du document', TRUE),
  (@q, 'texte', 'J''active toujours', FALSE),
  (@q, 'texte', 'J''active et j''enregistre le document', FALSE),
  (@q, 'texte', 'J''ignore l''avertissement', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi une « facture.pdf.exe » est-elle suspecte ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 2), 2, 'Windows peut masquer la dernière extension. Affichez les extensions de fichiers pour les voir.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elle est trop lourde', FALSE),
  (@q, 'texte', 'Elle n''est pas au bon format', FALSE),
  (@q, 'texte', 'La double extension cache un programme exécutable sous l''apparence d''un document', TRUE),
  (@q, 'texte', 'Elle contient trop d''images', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Une pièce jointe d''un contact connu arrive sans message, avec un nom étrange. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 2), 3, 'Le compte de votre contact est peut-être piraté, et c''est lui qui diffuse le fichier piégé.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'J''ouvre le fichier tout de suite', FALSE),
  (@q, 'texte', 'Je le transfère à d''autres personnes', FALSE),
  (@q, 'texte', 'Je le contacte par un autre moyen avant de l''ouvrir', TRUE),
  (@q, 'texte', 'Je l''enregistre sur le bureau', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert l''ouverture d''un fichier dans un « bac à sable » (sandbox) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 2), 3, 'Si le fichier est malveillant, il reste dans l''environnement isolé.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''exécuter dans un environnement isolé pour l''observer sans risquer l''ordinateur', TRUE),
  (@q, 'texte', 'Accélérer l''ouverture', FALSE),
  (@q, 'texte', 'Chiffrer le fichier', FALSE),
  (@q, 'texte', 'Compresser le fichier', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi une archive protégée par mot de passe est-elle parfois utilisée par les attaquants ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 2), 4, 'Un fichier chiffré reçu avec son mot de passe dans le même message mérite la méfiance.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elle est plus petite', FALSE),
  (@q, 'texte', 'Elle s''ouvre plus vite', FALSE),
  (@q, 'texte', 'Elle est toujours sûre', FALSE),
  (@q, 'texte', 'Les filtres de sécurité ne peuvent pas analyser son contenu chiffré, le mot de passe est donné dans le message', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une macro malveillante ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 2), 4, 'L''attaquant demande d''« activer le contenu » pour déclencher la macro.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un raccourci clavier', FALSE),
  (@q, 'texte', 'Un petit programme intégré à un document Office qui télécharge ou lance un logiciel malveillant', TRUE),
  (@q, 'texte', 'Une police de caractères', FALSE),
  (@q, 'texte', 'Une image', FALSE);

-- Monde 7 / Sujet 3 : Vérifier l'expéditeur
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que faut-il regarder pour vérifier un expéditeur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 3), 1, 'N''importe qui peut choisir le nom affiché. L''adresse complète révèle souvent l''usurpation.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Seulement le nom affiché', FALSE),
  (@q, 'texte', 'L''adresse e-mail complète, pas seulement le nom affiché', TRUE),
  (@q, 'texte', 'Le logo dans le message', FALSE),
  (@q, 'texte', 'La signature en bas du message', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un e-mail vient de « support@mabanque-secure.xyz ». Que remarquez-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 3), 1, 'Seul le domaine situé après le @ compte. Ici ce n''est pas celui de la banque.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''adresse est courte', FALSE),
  (@q, 'texte', 'Elle contient le mot « support »', FALSE),
  (@q, 'texte', 'Elle est écrite en minuscules', FALSE),
  (@q, 'texte', 'Le domaine ne correspond pas au site officiel de la banque', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un e-mail affiche le nom « Service client MaBoutique » mais l''adresse est « promo@x7k2.biz ». Que penser ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 3), 2, 'Il faut vérifier l''adresse, pas le nom affiché.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Une usurpation est probable : le nom affiché est facile à falsifier', TRUE),
  (@q, 'texte', 'Le message est légitime', FALSE),
  (@q, 'texte', 'Le message est officiel car il a un nom', FALSE),
  (@q, 'texte', 'Il n''y a aucun doute', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que vérifier en plus de l''adresse de l''expéditeur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 3), 2, 'Une demande inhabituelle de la part d''un expéditeur connu mérite aussi d''être vérifiée.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La taille du message', FALSE),
  (@q, 'texte', 'L''heure d''envoi', FALSE),
  (@q, 'texte', 'La cohérence du message : ton, fautes, demande inhabituelle', TRUE),
  (@q, 'texte', 'La police utilisée', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi répondre à un e-mail suspect peut-il être dangereux ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 3), 3, 'Il vaut mieux signaler le message comme indésirable ou comme phishing, puis le supprimer.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Cela supprime le message', FALSE),
  (@q, 'texte', 'Cela infecte l''ordinateur', FALSE),
  (@q, 'texte', 'Cela confirme que l''adresse est active et peut engager une conversation avec l''escroc', TRUE),
  (@q, 'texte', 'Cela met à jour le système', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que signifie un champ « Répondre à » différent de l''expéditeur ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 3), 3, 'Un escroc peut faire arriver les réponses dans sa propre boîte.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les réponses seront envoyées à une autre adresse, ce qui est un signal d''alerte', TRUE),
  (@q, 'texte', 'C''est normal dans tous les cas', FALSE),
  (@q, 'texte', 'Le message est chiffré', FALSE),
  (@q, 'texte', 'Le message est une copie', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert SPF ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 3), 4, 'Un message envoyé par un serveur non autorisé peut être rejeté ou marqué comme suspect.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'À chiffrer les e-mails', FALSE),
  (@q, 'texte', 'À supprimer les virus', FALSE),
  (@q, 'texte', 'À archiver les messages', FALSE),
  (@q, 'texte', 'À lister les serveurs autorisés à envoyer des e-mails pour un domaine', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'À quoi sert DKIM ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 3), 4, 'La signature DKIM est vérifiée par le serveur de réception à l''aide d''une clé publiée dans le DNS.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'À changer le format des messages', FALSE),
  (@q, 'texte', 'À signer numériquement les e-mails pour vérifier qu''ils viennent bien du domaine et n''ont pas été modifiés', TRUE),
  (@q, 'texte', 'À supprimer le spam', FALSE),
  (@q, 'texte', 'À chiffrer les pièces jointes', FALSE);

-- Monde 7 / Sujet 4 : Les comptes piratés
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un ami vous envoie un message étrange avec un lien. Son compte est peut-être piraté. Que faites-vous ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 4), 1, 'Un compte piraté sert à envoyer des liens piégés aux contacts. Il faut prévenir la personne par un canal sûr.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je clique pour voir de quoi il s''agit', FALSE),
  (@q, 'texte', 'Je le contacte par un autre moyen (téléphone, en personne) sans cliquer sur le lien', TRUE),
  (@q, 'texte', 'Je réponds au message pour lui demander ce que c''est', FALSE),
  (@q, 'texte', 'Je transfère le lien à d''autres amis pour avoir leur avis', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quel signe peut indiquer que votre messagerie est piratée ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 4), 1, 'Vérifiez aussi les connexions récentes dans les paramètres du compte.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Un écran trop lumineux', FALSE),
  (@q, 'texte', 'Une connexion rapide', FALSE),
  (@q, 'texte', 'Un clavier trop sensible', FALSE),
  (@q, 'texte', 'Des e-mails envoyés que vous n''avez pas écrits', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Votre messagerie est piratée. Que faites-vous en premier ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 4), 2, 'Activez aussi la double authentification et vérifiez les connexions récentes.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Je change le mot de passe depuis un appareil sûr', TRUE),
  (@q, 'texte', 'Je supprime tous mes e-mails', FALSE),
  (@q, 'texte', 'Je ne fais rien', FALSE),
  (@q, 'texte', 'J''attends quelques jours', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi vérifier les règles de redirection automatique après un piratage ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 4), 2, 'Même après un changement de mot de passe, une règle de redirection continue à envoyer vos e-mails à l''attaquant.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Elles ne servent à rien', FALSE),
  (@q, 'texte', 'Elles accélèrent la messagerie', FALSE),
  (@q, 'texte', 'L''attaquant peut y avoir mis une règle qui lui transmet vos messages', TRUE),
  (@q, 'texte', 'Elles suppriment le spam', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Où voir les connexions récentes à votre compte ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 4), 3, 'Une connexion depuis un lieu ou un appareil inconnu est un signe de piratage.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Dans la corbeille', FALSE),
  (@q, 'texte', 'Dans le dossier spam', FALSE),
  (@q, 'texte', 'Dans les paramètres de sécurité du compte (activité récente, appareils connectés)', TRUE),
  (@q, 'texte', 'Dans la liste des contacts', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Après un piratage, pourquoi prévenir ses contacts ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 4), 3, 'Les contacts font confiance à votre adresse et sont les premières cibles.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Pour qu''ils ne cliquent pas sur les messages envoyés depuis votre compte', TRUE),
  (@q, 'texte', 'Parce que c''est obligatoire', FALSE),
  (@q, 'texte', 'Pour leur emprunter de l''argent', FALSE),
  (@q, 'texte', 'Pour les remercier', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Un attaquant a eu accès à votre boîte mail pendant des semaines. Quels autres comptes sont menacés ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 4), 4, 'Il a pu réinitialiser des mots de passe en recevant les e-mails de récupération.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Aucun', FALSE),
  (@q, 'texte', 'Seulement les comptes bancaires', FALSE),
  (@q, 'texte', 'Seulement les comptes de jeux', FALSE),
  (@q, 'texte', 'Ceux dont la réinitialisation du mot de passe passe par cette adresse', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que révoquer après un piratage, pour déconnecter l''attaquant même s''il est déjà connecté ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 4), 4, 'Changer le mot de passe ne coupe pas toujours une session déjà ouverte.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'La corbeille', FALSE),
  (@q, 'texte', 'Les sessions et les appareils connectés, ainsi que les accès accordés à des applications tierces', TRUE),
  (@q, 'texte', 'Les contacts', FALSE),
  (@q, 'texte', 'Le fond d''écran', FALSE);

-- Monde 7 / Sujet 5 : Vérifier un lien
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Laquelle de ces adresses est la plus suspecte pour le site d''une banque ? (adresses fictives)', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 5), 1, 'Le vrai site est le nom de domaine situé juste avant le premier « / » : ici « connexion-securisee.com », qui n''a rien à voir avec la banque. Le début « www.labanque.fr » n''est qu''un décor.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'https://www.labanque.fr/connexion', FALSE),
  (@q, 'texte', 'https://www.labanque.fr.connexion-securisee.com/compte', TRUE),
  (@q, 'texte', 'https://www.labanque.fr/aide', FALSE),
  (@q, 'texte', 'https://www.labanque.fr/contact', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Quelle partie d''une adresse indique le vrai site ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 5), 1, 'Il faut lire le domaine de droite à gauche : « exemple.fr » est le domaine de « aide.exemple.fr ».');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Le préfixe « https »', FALSE),
  (@q, 'texte', 'Le chemin à la fin de l''adresse', FALSE),
  (@q, 'texte', 'Le mot « www » seulement', FALSE),
  (@q, 'texte', 'Le nom de domaine, situé juste avant le premier « / »', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Laquelle de ces adresses appartient bien au site « exemple.fr » ? (adresses fictives)', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 5), 2, '« aide.exemple.fr » est un sous-domaine de exemple.fr. Dans les autres adresses, le vrai domaine est différent.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'https://aide.exemple.fr/contact', TRUE),
  (@q, 'texte', 'https://exemple.fr.verif-compte.com', FALSE),
  (@q, 'texte', 'https://exemple-fr.connexion-securisee.net', FALSE),
  (@q, 'texte', 'https://www.exemple.fr-connexion.com', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Comment analyser un lien douteux sans l''ouvrir ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 5), 2, 'Un outil d''analyse regarde la réputation du lien sans que votre navigateur ne s''y connecte.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'L''ouvrir pour voir', FALSE),
  (@q, 'texte', 'Cliquer dessus très vite', FALSE),
  (@q, 'texte', 'Le coller dans un outil d''analyse en ligne comme VirusTotal', TRUE),
  (@q, 'texte', 'Le partager avec ses amis', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que cache une adresse comme « https://exemple.fr@site-pirate.com » ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 5), 3, 'Le début ressemble à un vrai site, mais le navigateur se connecte à ce qui suit le @.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Rien, c''est une adresse normale', FALSE),
  (@q, 'texte', 'Un courriel', FALSE),
  (@q, 'texte', 'Tout ce qui précède le @ est ignoré : la vraie destination est site-pirate.com', TRUE),
  (@q, 'texte', 'Un sous-domaine d''exemple.fr', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Pourquoi se méfier d''une adresse contenant « rn » à la place de « m » (par exemple « rnonsite.fr ») ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 5), 3, 'Ces ressemblances se remarquent surtout en lisant l''adresse attentivement.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Les deux ressemblent visuellement et peuvent tromper', TRUE),
  (@q, 'texte', 'Elle est plus courte', FALSE),
  (@q, 'texte', 'Elle est sans importance', FALSE),
  (@q, 'texte', 'Elle est plus rapide', FALSE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Qu''est-ce qu''une attaque homographe (IDN) ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 5), 4, 'Par exemple une lettre « а » cyrillique à la place d''un « a » latin : identique à l''œil, mais différente pour l''ordinateur.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Faire une faute de grammaire dans un message', FALSE),
  (@q, 'texte', 'Traduire une page', FALSE),
  (@q, 'texte', 'Changer le mode sombre', FALSE),
  (@q, 'texte', 'Utiliser des lettres d''un autre alphabet qui ressemblent aux lettres latines pour imiter un domaine', TRUE);
INSERT INTO question (typeQuestion, enonce, sujetId, niveau, explication) VALUES ('QCM', 'Que fait un navigateur moderne face à un site signalé comme malveillant ?', (SELECT idSujet FROM sujet WHERE themeId = (SELECT idTheme FROM theme WHERE ordre = 7) AND ordre = 5), 4, 'Ne contournez pas cet avertissement sauf si vous êtes absolument certain de la sécurité du site.');
SET @q = LAST_INSERT_ID();
INSERT INTO reponse (questionId, typeReponse, contenu, valide) VALUES
  (@q, 'texte', 'Rien du tout', FALSE),
  (@q, 'texte', 'Il affiche un avertissement pleine page avant l''ouverture du site', TRUE),
  (@q, 'texte', 'Il supprime le site d''Internet', FALSE),
  (@q, 'texte', 'Il formate l''ordinateur', FALSE);

-- Vérification : doit afficher 35 sujets, 280 questions, 1120 réponses, 280 bonnes réponses
SELECT (SELECT COUNT(*) FROM sujet) AS sujets, (SELECT COUNT(*) FROM question) AS questions,
       (SELECT COUNT(*) FROM reponse) AS reponses, (SELECT COUNT(*) FROM reponse WHERE valide) AS bonnes;
