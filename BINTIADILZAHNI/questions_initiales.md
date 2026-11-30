# Questions initiales – SAÉ 302

#### Ce document contient une liste de questions de base. Des questions supplémentaires peuvent être ajoutées depuis l'interface JavaFX destinée à l'administrateur (il est également possible d'y supprimer ou de modifier des questions).

Format : type de question `QCM` · 4 niveaux (1 facile, 2 moyen, 3 difficile, 4 expert) · 2 questions par niveau et par sujet · réponses de type `texte`, une seule valide (✅).
Les adresses et noms de sites cités dans les questions sont fictifs.

---

## Monde 1 · Architecture d'Internet

### Sujet 1 · Les protocoles

#### Niveau 1 · Facile

**Q1. À quoi sert un protocole sur Internet ?**
- A. À protéger un ordinateur contre les virus
- B. ✅ À fixer les règles que deux appareils suivent pour communiquer
- C. À stocker les pages d'un site web
- D. À augmenter la vitesse de la connexion

*Explication : Un protocole est un ensemble de règles communes (HTTP, DNS, IP...) qui permet à des appareils différents de se comprendre.*

**Q2. Parmi ces sigles, lequel désigne un protocole utilisé pour afficher les pages web ?**
- A. USB
- B. HDMI
- C. PDF
- D. ✅ HTTP

*Explication : HTTP (et HTTPS, sa version chiffrée) transporte les pages web entre le navigateur et le serveur.*

#### Niveau 2 · Moyen

**Q3. Quel protocole sert à envoyer des e-mails vers un serveur de messagerie ?**
- A. ✅ SMTP
- B. DNS
- C. HTTP
- D. SSH

*Explication : SMTP transmet les messages entre serveurs. IMAP ou POP3 servent ensuite à les lire.*

**Q4. Quel protocole permet d'administrer un serveur à distance avec un échange chiffré ?**
- A. Telnet
- B. FTP
- C. ✅ SSH
- D. HTTP

*Explication : Telnet et FTP envoient tout en clair, mots de passe compris. SSH chiffre l'échange.*

#### Niveau 3 · Difficile

**Q5. Pourquoi préfère-t-on SFTP à FTP pour transférer des fichiers sensibles ?**
- A. FTP est trop lent pour les gros fichiers
- B. FTP ne fonctionne que sous Windows
- C. ✅ FTP envoie les identifiants et les fichiers en clair sur le réseau
- D. FTP est interdit par la loi

*Explication : SFTP (basé sur SSH) chiffre l'échange. Avec FTP, une personne qui écoute le réseau peut lire les identifiants.*

**Q6. Un site passe de HTTP à HTTPS. Que change réellement ?**
- A. ✅ Les échanges entre le navigateur et le serveur sont chiffrés
- B. Le serveur du site est protégé contre le piratage
- C. Le site est automatiquement vérifié contre les contenus malveillants
- D. Le site devient forcément plus rapide

*Explication : HTTPS protège le trajet des données, pas le serveur lui-même ni l'honnêteté du site.*

#### Niveau 4 · Expert

**Q7. Quelle est la différence essentielle entre TCP et UDP ?**
- A. TCP est chiffré, UDP ne l'est pas
- B. UDP ne fonctionne qu'en Wi-Fi
- C. TCP sert uniquement aux e-mails, UDP uniquement au web
- D. ✅ TCP vérifie que les données sont bien reçues, UDP les envoie sans garantie

*Explication : UDP est plus léger et sert au streaming, aux appels ou au DNS. TCP est utilisé quand la fiabilité compte (web, e-mail). Aucun des deux ne chiffre.*

**Q8. Quel est l'intérêt d'organiser les protocoles en couches (modèle TCP/IP) ?**
- A. Cela chiffre automatiquement toutes les données
- B. ✅ Chaque couche a un rôle précis et peut évoluer sans changer les autres
- C. Cela supprime le besoin d'adresses IP
- D. Cela limite la vitesse du réseau

*Explication : Par exemple, on peut changer de Wi-Fi à Ethernet sans modifier le navigateur.*

### Sujet 2 · Le DNS

#### Niveau 1 · Facile

**Q9. Que fait le DNS ?**
- A. Il chiffre les échanges avec le site
- B. ✅ Il traduit le nom d'un site en adresse IP
- C. Il bloque les sites dangereux
- D. Il donne une adresse IP à chaque appareil du réseau local

*Explication : Le DNS est l'annuaire d'Internet : il retrouve l'adresse IP qui correspond à un nom comme www.exemple.fr. Donner une adresse IP aux appareils d'un réseau local est le rôle du DHCP.*

**Q10. Sans DNS, que faudrait-il saisir pour accéder à un site ?**
- A. Son mot de passe
- B. Son numéro de téléphone
- C. Le nom de son hébergeur
- D. ✅ Son adresse IP

*Explication : Le DNS évite de retenir des adresses IP comme 203.0.113.10 en utilisant des noms faciles à mémoriser.*

#### Niveau 2 · Moyen

**Q11. Quel enregistrement DNS associe un nom de domaine à une adresse IPv4 ?**
- A. ✅ L'enregistrement A
- B. L'enregistrement MX
- C. L'enregistrement NS
- D. L'enregistrement CNAME

*Explication : MX désigne les serveurs de messagerie, NS les serveurs DNS du domaine et CNAME un alias vers un autre nom.*

**Q12. Pourquoi un navigateur ou un système garde-t-il en mémoire les réponses DNS (cache DNS) ?**
- A. Pour chiffrer les pages visitées
- B. Pour bloquer les publicités
- C. ✅ Pour éviter de redemander la même adresse et aller plus vite
- D. Pour sauvegarder les mots de passe

*Explication : Le cache garde la réponse pendant une durée limitée (le TTL), ce qui accélère les visites répétées.*

#### Niveau 3 · Difficile

**Q13. Qu'est-ce que l'empoisonnement du cache DNS ?**
- A. Saturer un serveur de milliers de requêtes
- B. Chiffrer les requêtes DNS
- C. ✅ Faire enregistrer de fausses réponses pour rediriger les visiteurs vers un faux site
- D. Supprimer tous les enregistrements d'un domaine

*Explication : L'utilisateur tape la bonne adresse mais arrive sur une copie frauduleuse, car le DNS a renvoyé la mauvaise adresse IP.*

**Q14. Vous tapez la bonne adresse d'un site mais arrivez sur une copie frauduleuse. Quelle piste est plausible côté DNS ?**
- A. ✅ Les réglages DNS de l'appareil ou de la box ont été modifiés
- B. Votre clavier est infecté
- C. Le câble réseau est défectueux
- D. Votre écran est mal réglé

*Explication : Un serveur DNS malveillant peut renvoyer une fausse adresse IP. On vérifie les serveurs DNS configurés sur l'appareil et la box.*

#### Niveau 4 · Expert

**Q15. Quel est l'intérêt de DNSSEC ?**
- A. Chiffrer le contenu des pages web
- B. Masquer l'adresse IP de l'utilisateur
- C. Accélérer la résolution des noms
- D. ✅ Authentifier les réponses DNS pour détecter si elles ont été falsifiées

*Explication : DNSSEC ajoute des signatures aux réponses DNS. Il garantit leur authenticité, mais ne les chiffre pas.*

**Q16. Quel est l'objectif du DNS over HTTPS (DoH) ?**
- A. Remplacer les adresses IP par des noms
- B. ✅ Chiffrer les requêtes DNS pour que le réseau ne puisse pas les lire facilement
- C. Bloquer automatiquement les sites malveillants
- D. Rendre tous les sites plus rapides

*Explication : Sans DoH, les requêtes DNS circulent en clair et révèlent les sites visités à qui observe le réseau.*

### Sujet 3 · Les routeurs

#### Niveau 1 · Facile

**Q17. Quel est le rôle d'un routeur ?**
- A. Afficher les pages web
- B. ✅ Faire circuler les données d'un réseau à un autre
- C. Stocker les mots de passe du réseau
- D. Imprimer des documents à distance

*Explication : Un routeur relie des réseaux entre eux et choisit le chemin que suivent les données. Votre box relie par exemple votre réseau à la maison à Internet.*

**Q18. Quel appareil de la maison joue généralement le rôle de routeur ?**
- A. L'imprimante
- B. Le téléviseur
- C. La webcam
- D. ✅ La box Internet

*Explication : La box relie le réseau local de la maison à Internet, et en général elle fait aussi office de point d'accès Wi-Fi.*

#### Niveau 2 · Moyen

**Q19. Qu'est-ce que la passerelle par défaut (gateway) d'un ordinateur ?**
- A. ✅ L'adresse du routeur vers lequel il envoie le trafic destiné aux autres réseaux
- B. Le mot de passe du réseau Wi-Fi
- C. Le nom de l'ordinateur sur le réseau
- D. L'adresse du serveur DNS

*Explication : Quand la destination n'est pas sur le réseau local, l'ordinateur confie le paquet à la passerelle, c'est-à-dire au routeur.*

**Q20. Pourquoi faut-il changer le mot de passe d'administration par défaut d'un routeur ?**
- A. Pour que le Wi-Fi soit plus rapide
- B. Parce que le mot de passe expire au bout d'une semaine
- C. ✅ Les identifiants par défaut sont connus et publiés pour chaque modèle
- D. Pour changer le nom du Wi-Fi

*Explication : Quelqu'un qui accède à l'administration du routeur peut changer ses réglages, y compris le DNS.*

#### Niveau 3 · Difficile

**Q21. Quelle est la fonction du NAT sur une box ?**
- A. Chiffrer le Wi-Fi
- B. Bloquer les virus
- C. ✅ Permettre à plusieurs appareils du réseau local de partager une seule adresse IP publique
- D. Traduire les noms de sites en adresses IP

*Explication : Le NAT remplace l'adresse privée des appareils par l'adresse publique de la box pour sortir sur Internet.*

**Q22. Pourquoi est-il important de mettre à jour le firmware d'un routeur ?**
- A. ✅ Pour corriger des failles que des attaquants pourraient exploiter à distance
- B. Pour augmenter le nombre d'appareils connectables
- C. Pour effacer l'historique de navigation
- D. Pour changer l'adresse IP publique

*Explication : Un routeur est exposé à Internet : une faille non corrigée peut permettre de le prendre en main.*

#### Niveau 4 · Expert

**Q23. Un routeur a plusieurs routes possibles vers un réseau. Comment choisit-il ?**
- A. Il choisit au hasard
- B. Il demande à l'utilisateur
- C. Il envoie le paquet à tous ses voisins
- D. ✅ Il prend dans sa table de routage la route la plus précise qui correspond à l'adresse de destination

*Explication : Le routeur applique la règle du préfixe le plus long : la route la plus précise l'emporte sur une route générale.*

**Q24. Que fait le champ TTL d'un paquet IP ?**
- A. Il chiffre le contenu du paquet
- B. ✅ Il diminue à chaque routeur traversé et le paquet est détruit quand il atteint 0
- C. Il indique la taille du paquet
- D. Il donne l'heure d'envoi

*Explication : Le TTL évite qu'un paquet tourne indéfiniment dans une boucle de routage.*

### Sujet 4 · Les adresses IP

#### Niveau 1 · Facile

**Q25. À quoi sert une adresse IP ?**
- A. À donner un nom à un site web
- B. ✅ À identifier un appareil sur un réseau pour pouvoir lui envoyer des données
- C. À mesurer la vitesse de la connexion
- D. À chiffrer les messages

*Explication : Comme une adresse postale, l'adresse IP indique où envoyer les données.*

**Q26. Laquelle de ces adresses est une adresse IPv4 valide ?**
- A. 256.300.1.1
- B. www.exemple.fr
- C. 192.168.
- D. ✅ 192.168.1.10

*Explication : Une adresse IPv4 est composée de quatre nombres compris entre 0 et 255, séparés par des points.*

#### Niveau 2 · Moyen

**Q27. Quelle est la différence entre une adresse IP publique et une adresse IP privée ?**
- A. ✅ La publique est visible sur Internet, la privée n'est utilisée qu'au sein d'un réseau local
- B. La privée est chiffrée, la publique ne l'est pas
- C. La publique est réservée aux entreprises
- D. Il n'y a aucune différence

*Explication : Les appareils d'une maison ont des adresses privées. La box a une adresse publique pour tout le foyer.*

**Q28. Laquelle de ces adresses est une adresse privée ?**
- A. 8.8.8.8
- B. 1.1.1.1
- C. ✅ 192.168.0.25
- D. 151.101.1.1

*Explication : Les plages privées sont 10.0.0.0/8, 172.16.0.0/12 et 192.168.0.0/16.*

#### Niveau 3 · Difficile

**Q29. Pourquoi une adresse IP ne suffit-elle pas à identifier avec certitude une personne ?**
- A. Elle est toujours secrète
- B. Elle change à chaque clic
- C. ✅ Elle peut être partagée (box, NAT), changer, ou être masquée par un VPN
- D. Elle ne contient que des lettres

*Explication : Une adresse IP identifie une connexion, pas directement une personne. Plusieurs personnes peuvent partager la même.*

**Q30. Qu'est-ce qu'un serveur DHCP ?**
- A. ✅ Un serveur qui attribue automatiquement une adresse IP aux appareils qui rejoignent le réseau
- B. Un serveur qui traduit les noms de sites en adresses IP
- C. Un serveur qui chiffre les échanges
- D. Un serveur qui sauvegarde les données

*Explication : Le DHCP évite de configurer à la main l'adresse IP, le masque et la passerelle de chaque appareil.*

#### Niveau 4 · Expert

**Q31. Que signifie le suffixe /24 dans 192.168.1.0/24 ?**
- A. Le réseau contient exactement 24 appareils
- B. Le réseau passe par 24 routeurs
- C. L'adresse utilise le port 24
- D. ✅ Les 24 premiers bits identifient le réseau, soit un masque 255.255.255.0

*Explication : Il reste 8 bits pour les appareils, soit 254 adresses utilisables pour des machines.*

**Q32. Pourquoi IPv6 a-t-il été créé ?**
- A. IPv4 est trop lent pour chiffrer
- B. ✅ Les adresses IPv4 sont presque épuisées, et IPv6 offre un nombre immense d'adresses
- C. Pour supprimer le DNS
- D. Pour remplacer le Wi-Fi

*Explication : IPv4 offre environ 4,3 milliards d'adresses, ce qui ne suffit plus pour tous les appareils connectés.*

### Sujet 5 · Les paquets

#### Niveau 1 · Facile

**Q33. Que devient un fichier envoyé sur Internet ?**
- A. Il est envoyé d'un seul bloc par un chemin unique
- B. ✅ Il est découpé en petits paquets, qui sont remis dans l'ordre à l'arrivée
- C. Il est copié sur tous les serveurs d'Internet
- D. Il est transformé en image avant l'envoi

*Explication : Les paquets peuvent suivre des chemins différents et sont réassemblés par l'appareil qui les reçoit.*

**Q34. Que contient généralement un paquet ?**
- A. Le fichier entier et un antivirus
- B. Uniquement un mot de passe
- C. Uniquement une image
- D. ✅ Une partie des données et un en-tête avec des informations d'adressage

*Explication : L'en-tête contient notamment les adresses IP de source et de destination.*

#### Niveau 2 · Moyen

**Q35. Que se passe-t-il si un paquet est perdu en route avec TCP ?**
- A. ✅ Il est détecté puis renvoyé
- B. Le fichier est définitivement corrompu
- C. L'ordinateur redémarre
- D. Le routeur est bloqué

*Explication : TCP numérote les paquets et demande un nouvel envoi quand l'un d'eux manque.*

**Q36. Quelle commande permet de tester si une machine répond sur le réseau ?**
- A. dir
- B. copy
- C. ✅ ping
- D. shutdown

*Explication : ping envoie de petits paquets ICMP et mesure le temps de réponse.*

#### Niveau 3 · Difficile

**Q37. Pourquoi les données qui circulent en clair sur un Wi-Fi public sont-elles un risque ?**
- A. Les paquets sont plus lourds
- B. Le Wi-Fi public supprime des paquets
- C. ✅ Une personne à proximité peut capturer les paquets et lire leur contenu
- D. Le routeur lit les mots de passe

*Explication : Le chiffrement (HTTPS, VPN) rend le contenu capturé illisible.*

**Q38. Que contient l'en-tête d'un paquet IP ?**
- A. ✅ Notamment les adresses IP de la source et de la destination
- B. Le mot de passe de l'utilisateur
- C. L'historique de navigation
- D. La photo de l'utilisateur

*Explication : Les routeurs lisent l'en-tête pour décider où envoyer le paquet.*

#### Niveau 4 · Expert

**Q39. Qu'est-ce que la fragmentation d'un paquet IP ?**
- A. Chiffrer le paquet en plusieurs morceaux
- B. Supprimer les paquets en double
- C. Compresser le paquet
- D. ✅ Découper un paquet trop grand pour le lien (MTU) en plusieurs fragments

*Explication : Le MTU est la taille maximale d'un paquet sur un lien. Les fragments sont réassemblés à l'arrivée.*

**Q40. Quel outil permet d'examiner les paquets qui passent sur un réseau (uniquement avec autorisation) ?**
- A. Paint
- B. ✅ Wireshark
- C. Excel
- D. VLC

*Explication : Wireshark est un analyseur de paquets. On ne l'utilise que sur son propre réseau ou avec l'accord du propriétaire du réseau.*

## Monde 2 · Cyberattaques

### Sujet 1 · Le phishing

#### Niveau 1 · Facile

**Q41. Qu'est-ce que le phishing (hameçonnage) ?**
- A. Un virus qui efface les fichiers de l'ordinateur
- B. ✅ Une tentative de vous tromper, souvent avec un faux message, pour obtenir vos informations
- C. Une panne du réseau de l'entreprise
- D. Une mise à jour obligatoire du système

*Explication : Le phishing imite un organisme connu (banque, administration, livreur) pour vous faire donner un mot de passe ou des données bancaires.*

**Q42. Quel message doit vous alerter ?**
- A. Le reçu d'un achat que vous venez de faire
- B. Une newsletter à laquelle vous êtes abonné
- C. Un rappel d'un rendez-vous que vous avez pris
- D. ✅ Une demande urgente de confirmer votre mot de passe

*Explication : Un organisme sérieux ne demande jamais votre mot de passe par message, et l'urgence est un signal d'alerte.*

#### Niveau 2 · Moyen

**Q43. Qu'est-ce que le spear phishing ?**
- A. ✅ Un hameçonnage ciblé, préparé avec des informations sur la victime
- B. Un hameçonnage envoyé à des millions de personnes
- C. Un virus sur clé USB
- D. Une attaque par saturation d'un site

*Explication : Le message cite votre nom, votre poste ou vos collègues, ce qui le rend plus crédible qu'un message générique.*

**Q44. Que signifie « smishing » ?**
- A. Un hameçonnage par e-mail
- B. Un hameçonnage par appel téléphonique
- C. ✅ Un hameçonnage par SMS
- D. Un hameçonnage par courrier postal

*Explication : L'appel téléphonique frauduleux s'appelle vishing. Le principe est toujours le même : un faux message qui pousse à agir.*

#### Niveau 3 · Difficile

**Q45. Vous recevez un e-mail de votre « banque » avec un lien. Quelle est la meilleure vérification ?**
- A. Cliquer sur le lien puis vérifier le cadenas
- B. Répondre au message pour demander s'il est réel
- C. ✅ Ne pas cliquer, et aller sur le site en tapant soi-même l'adresse ou en passant par l'appli officielle
- D. Appeler le numéro indiqué dans le message

*Explication : Le cadenas ne prouve pas l'honnêteté d'un site, et le numéro du message peut être celui d'un escroc.*

**Q46. Pourquoi un e-mail de phishing peut-il sembler venir d'une adresse légitime ?**
- A. ✅ L'expéditeur peut être falsifié, ou l'adresse peut ressembler beaucoup à la vraie
- B. Les e-mails ne sont jamais filtrés
- C. Le pirate possède la banque
- D. Les adresses e-mail sont toutes officielles

*Explication : Il faut lire l'adresse complète lettre par lettre. Un seul caractère changé suffit à tromper.*

#### Niveau 4 · Expert

**Q47. Qu'est-ce qu'une attaque « adversary-in-the-middle » sur une page de connexion ?**
- A. Un pirate devine le mot de passe en essayant des combinaisons
- B. Un virus se copie dans le navigateur
- C. Un câble réseau est coupé
- D. ✅ Un faux site relaie la connexion au vrai site en temps réel, et vole aussi le code à usage unique et la session

*Explication : C'est pourquoi un code reçu par SMS ne protège pas totalement du phishing.*

**Q48. Quel moyen de connexion résiste le mieux au phishing ?**
- A. Un code reçu par SMS
- B. ✅ Une clé de sécurité physique ou une passkey, liée au site légitime
- C. Une question secrète
- D. Un mot de passe de 8 caractères

*Explication : Une clé FIDO2 ou une passkey ne fonctionne que sur le vrai site : un faux site ne peut pas obtenir la réponse.*

### Sujet 2 · Les rançongiciels

#### Niveau 1 · Facile

**Q49. Que fait un rançongiciel ?**
- A. Il accélère l'ordinateur
- B. ✅ Il bloque ou chiffre vos fichiers et réclame de l'argent pour les rendre
- C. Il affiche seulement des publicités
- D. Il supprime les courriers indésirables

*Explication : Une sauvegarde séparée de l'ordinateur est la meilleure protection, car elle permet de récupérer ses fichiers sans payer.*

**Q50. Que voyez-vous quand un rançongiciel a agi ?**
- A. Une publicité pour un forfait mobile
- B. Un avertissement de batterie faible
- C. Un message de mise à jour du système
- D. ✅ Un message disant que vos fichiers sont chiffrés et réclamant un paiement

*Explication : La demande de rançon est souvent accompagnée d'un compte à rebours pour pousser à payer vite.*

#### Niveau 2 · Moyen

**Q51. Quelle est la meilleure protection contre la perte de données due à un rançongiciel ?**
- A. ✅ Des sauvegardes régulières, stockées hors ligne ou sur un support séparé
- B. Changer le fond d'écran
- C. Redémarrer souvent l'ordinateur
- D. Désactiver le pare-feu

*Explication : Si les fichiers sont chiffrés, on restaure une copie saine sans payer.*

**Q52. Comment un rançongiciel arrive-t-il souvent sur un ordinateur ?**
- A. En éteignant l'ordinateur
- B. Par la prise électrique
- C. ✅ Par une pièce jointe ou un lien piégé ouvert par l'utilisateur
- D. En changeant la luminosité de l'écran

*Explication : L'e-mail piégé reste l'une des portes d'entrée principales, avec les failles non corrigées.*

#### Niveau 3 · Difficile

**Q53. Faut-il payer la rançon ?**
- A. Oui, c'est le seul moyen sûr de récupérer ses fichiers
- B. Oui, mais seulement la moitié de la somme
- C. ✅ En général non : aucune garantie de récupérer ses fichiers, et cela finance les criminels
- D. Oui, c'est ce que recommande la police

*Explication : Les autorités déconseillent de payer. Il vaut mieux déposer plainte et restaurer une sauvegarde.*

**Q54. Pourquoi faut-il isoler rapidement une machine infectée dans un réseau d'entreprise ?**
- A. ✅ Pour empêcher le rançongiciel de se propager aux autres machines et aux partages de fichiers
- B. Pour économiser de l'électricité
- C. Pour la réinitialiser plus vite
- D. Pour effacer les preuves

*Explication : Il faut la déconnecter du réseau (câble, Wi-Fi) puis prévenir le service informatique.*

#### Niveau 4 · Expert

**Q55. Qu'est-ce que la « double extorsion » ?**
- A. Demander la rançon à deux personnes différentes
- B. Chiffrer les fichiers deux fois
- C. Attaquer la même victime deux jours de suite
- D. ✅ Chiffrer les données et les voler, puis menacer de les publier si la rançon n'est pas payée

*Explication : Même avec une sauvegarde, le chantage à la publication des données reste possible.*

**Q56. Pourquoi une sauvegarde connectée en permanence au réseau peut-elle être inutile face à un rançongiciel ?**
- A. Les sauvegardes sont toujours chiffrées
- B. ✅ Le rançongiciel peut aussi chiffrer ou supprimer les sauvegardes accessibles
- C. Elles sont trop lourdes pour être restaurées
- D. Elles s'effacent d'elles-mêmes

*Explication : Il faut une copie hors ligne ou protégée contre les modifications (règle 3-2-1).*

### Sujet 3 · Les faux appels

#### Niveau 1 · Facile

**Q57. Quelqu'un vous appelle en se disant « conseiller de votre banque » et vous demande votre code confidentiel. Que faites-vous ?**
- A. Je le donne pour régler le problème rapidement
- B. ✅ Je raccroche et je rappelle ma banque avec le numéro officiel
- C. Je donne seulement la moitié du code
- D. Je demande à la personne de rappeler plus tard

*Explication : Une banque ne demande jamais votre code confidentiel par téléphone. Les escrocs créent l'urgence pour vous empêcher de réfléchir.*

**Q58. Un inconnu vous appelle en se disant « support technique » pour un virus sur votre ordinateur. Que faites-vous ?**
- A. Je lui donne l'accès à distance
- B. Je lui donne mon mot de passe
- C. Je lui demande de me rappeler
- D. ✅ Je raccroche : un support technique n'appelle pas les particuliers de cette façon

*Explication : C'est une arnaque très répandue : le faux technicien veut prendre le contrôle de votre ordinateur ou vous faire payer.*

#### Niveau 2 · Moyen

**Q59. Qu'est-ce que le vishing ?**
- A. ✅ Un hameçonnage par téléphone
- B. Un hameçonnage par SMS
- C. Un hameçonnage par e-mail
- D. Un virus sur Windows

*Explication : Le « v » vient de « voice ». Le but est le même que le phishing : vous faire donner des informations ou de l'argent.*

**Q60. L'appelant connaît votre nom et votre banque. Est-ce une preuve qu'il est légitime ?**
- A. Oui, seule votre banque les connaît
- B. Oui, s'il est poli
- C. ✅ Non : ces informations s'obtiennent facilement (fuites de données, réseaux sociaux)
- D. Oui, si son numéro s'affiche

*Explication : Connaître quelques informations sur vous ne prouve rien. Rappelez vous-même le numéro officiel.*

#### Niveau 3 · Difficile

**Q61. Pourquoi le numéro affiché sur votre téléphone n'est-il pas une preuve fiable ?**
- A. Il est toujours exact
- B. Il est chiffré par l'opérateur
- C. ✅ Il peut être usurpé (spoofing) pour imiter le numéro de votre banque
- D. Il est imposé par la loi

*Explication : Raccrochez et rappelez vous-même le numéro officiel plutôt que de rappeler celui qui s'affiche.*

**Q62. Un appelant vous demande le code reçu par SMS « pour annuler une opération ». Que se passe-t-il en réalité ?**
- A. ✅ Il utilise votre code pour valider une opération ou prendre le contrôle de votre compte
- B. Il annule vraiment l'opération
- C. Il le garde pour votre sécurité
- D. Il ne s'en sert pas

*Explication : Un code reçu par SMS est personnel et ne se communique à personne, même à un « conseiller ».*

#### Niveau 4 · Expert

**Q63. Qu'est-ce que l'ingénierie sociale ?**
- A. Une attaque qui exploite uniquement une faille logicielle
- B. Un logiciel qui bloque les appels indésirables
- C. Une méthode de sauvegarde
- D. ✅ Manipuler psychologiquement une personne pour obtenir des informations ou une action

*Explication : Les leviers courants sont l'urgence, l'autorité, la peur et la confiance.*

**Q64. Un faux technicien vous fait installer un logiciel de prise de contrôle à distance. Quel est le risque ?**
- A. Il accélère l'ordinateur
- B. ✅ Il peut voir et contrôler votre ordinateur, accéder à vos comptes et installer des logiciels malveillants
- C. Il ne peut rien voir
- D. Il supprime seulement les publicités

*Explication : N'installez jamais un logiciel de contrôle à distance à la demande d'un inconnu.*

### Sujet 4 · Les offres pièges

#### Niveau 1 · Facile

**Q65. Un message annonce « Vous avez gagné un smartphone ! Cliquez ici pour le recevoir. » Quelle est la bonne réaction ?**
- A. Cliquer vite avant que l'offre disparaisse
- B. ✅ Ne pas cliquer et supprimer le message
- C. Transférer le message à ses amis
- D. Répondre en donnant son adresse pour la livraison

*Explication : Un gain inattendu accompagné d'un appel à agir vite est un signe classique d'arnaque.*

**Q66. Un site vend un smartphone dernier cri à 20 € au lieu de 900 €. Que penser ?**
- A. C'est une bonne affaire à saisir vite
- B. C'est une fin de série
- C. Le site a fait une erreur
- D. ✅ Le prix est trop beau pour être vrai : c'est probablement une arnaque

*Explication : Un prix très inférieur au marché sert d'appât pour récupérer vos données bancaires.*

#### Niveau 2 · Moyen

**Q67. Quel moyen de paiement est le plus risqué sur un site inconnu ?**
- A. ✅ Un virement ou l'envoi de cartes cadeaux
- B. Une carte bancaire avec authentification 3-D Secure
- C. Un paiement via l'application de sa banque
- D. Un paiement avec une carte virtuelle à usage unique

*Explication : Un virement ou une carte cadeau est très difficile à récupérer en cas d'arnaque.*

**Q68. Quel élément doit vous faire douter d'une boutique en ligne inconnue ?**
- A. Une page de contact avec une adresse postale
- B. Des conditions de vente claires
- C. ✅ Aucune mention légale ni adresse de l'entreprise
- D. La possibilité de retourner un article

*Explication : Les mentions légales (société, adresse, contact) sont obligatoires pour un site marchand.*

#### Niveau 3 · Difficile

**Q69. Qu'est-ce qu'une arnaque à l'abonnement piège ?**
- A. Un abonnement entièrement gratuit
- B. Un abonnement qui dure toute la vie
- C. ✅ Un essai « gratuit » qui demande la carte bancaire puis déclenche un abonnement payant
- D. Une offre de réduction pour les étudiants

*Explication : Lisez les conditions et notez la date de fin d'essai avant de donner vos coordonnées bancaires.*

**Q70. Un SMS de livraison demande 1,99 € de frais. Pourquoi est-ce dangereux ?**
- A. ✅ Le formulaire de paiement vole vos données de carte bancaire
- B. Les frais sont réellement dus
- C. Le montant est trop faible pour être une arnaque
- D. Il n'y a aucun risque

*Explication : Le petit montant sert à mettre en confiance. Allez sur le site officiel du transporteur pour suivre un colis.*

#### Niveau 4 · Expert

**Q71. Pourquoi les arnaques exigent-elles souvent un paiement par carte cadeau ou cryptomonnaie ?**
- A. Ils coûtent moins cher
- B. La loi l'impose
- C. Ils sont plus rapides pour la victime
- D. ✅ Ces paiements sont difficiles à tracer et à annuler

*Explication : Un paiement par carte bancaire peut souvent être contesté, ce qui n'est pas le cas des cartes cadeaux.*

**Q72. Qu'est-ce que le « typosquatting » ?**
- A. Taper très vite sur un clavier
- B. ✅ Enregistrer des noms de domaine proches de vrais sites (avec une faute de frappe) pour tromper les visiteurs
- C. Chiffrer un site entier
- D. Supprimer un nom de domaine

*Explication : Par exemple « exmple.fr » à la place de « exemple.fr ». Un faux site peut ressembler au vrai à l'identique.*

### Sujet 5 · Réagir à une attaque

#### Niveau 1 · Facile

**Q73. Vous pensez avoir cliqué sur un lien piégé. Quelle est la première bonne réaction ?**
- A. Continuer à travailler normalement
- B. ✅ Déconnecter l'appareil du réseau et prévenir le service informatique
- C. Envoyer le lien à des collègues pour qu'ils vérifient
- D. Supprimer le message sans rien dire

*Explication : Isoler l'appareil limite la propagation, et prévenir vite permet d'agir (changer les mots de passe depuis un appareil sain, analyser la machine).*

**Q74. Vous avez donné votre mot de passe sur un faux site. Que faites-vous en premier ?**
- A. Rien, car personne ne le saura
- B. Éteindre la box
- C. Attendre de voir s'il se passe quelque chose
- D. ✅ Le changer immédiatement sur le vrai site, et partout où il est réutilisé

*Explication : Plus on attend, plus l'attaquant a de temps pour se connecter. Activez aussi la double authentification.*

#### Niveau 2 · Moyen

**Q75. Après un piratage de compte, que faut-il activer ensuite ?**
- A. ✅ La double authentification, et vérifier les appareils connectés
- B. Rien de plus
- C. La navigation privée
- D. Le même mot de passe sur tous les sites

*Explication : La double authentification empêche l'attaquant de revenir avec le mot de passe seul.*

**Q76. Quel site public français aide les victimes d'actes de cybermalveillance ?**
- A. impots.gouv.fr
- B. ameli.fr
- C. ✅ cybermalveillance.gouv.fr
- D. meteofrance.fr

*Explication : Ce site propose un diagnostic, des conseils et une mise en relation avec des professionnels près de chez soi.*

#### Niveau 3 · Difficile

**Q77. Vous avez saisi votre numéro de carte bancaire sur un faux site. Que faites-vous ?**
- A. Attendre de voir s'il y a des débits
- B. Changer le mot de passe du site
- C. ✅ Faire opposition immédiatement auprès de la banque
- D. Supprimer l'historique de navigation

*Explication : Faire opposition bloque la carte avant que l'escroc ne puisse l'utiliser. Contactez ensuite la banque pour contester d'éventuels débits.*

**Q78. Pourquoi garder des preuves (captures d'écran, e-mail d'origine) après une attaque ?**
- A. ✅ Pour porter plainte et aider la banque ou les enquêteurs
- B. Pour pouvoir les réutiliser
- C. Pour éviter d'attraper un virus
- D. Cela ne sert à rien

*Explication : Les preuves aident à contester une opération et à identifier les responsables.*

#### Niveau 4 · Expert

**Q79. Dans la gestion d'un incident, que signifie « contenir » avant « éradiquer » ?**
- A. Effacer tous les fichiers immédiatement
- B. Ignorer l'incident
- C. Payer l'attaquant
- D. ✅ Limiter la propagation en isolant les systèmes avant de supprimer la cause et de restaurer

*Explication : Les étapes classiques sont : préparer, détecter, contenir, éradiquer, récupérer, puis tirer les enseignements.*

**Q80. Pourquoi vaut-il mieux déconnecter du réseau une machine suspecte plutôt que de l'éteindre brutalement, si une analyse est prévue ?**
- A. Risque d'explosion de la batterie
- B. ✅ La mémoire vive peut contenir des preuves qui disparaissent à l'extinction
- C. L'ordinateur ne se rallumerait plus
- D. Les virus se multiplient à l'extinction

*Explication : On isole la machine du réseau, puis on suit les consignes du service informatique qui décidera de l'analyse.*

## Monde 3 · Mots de passe

### Sujet 1 · Une phrase solide

#### Niveau 1 · Facile

**Q81. Lequel de ces mots de passe est le plus solide ?**
- A. 123456
- B. ✅ Mon chat dort trois heures sur le canapé
- C. azerty
- D. motdepasse2024

*Explication : Plus un mot de passe est long, plus il est difficile à deviner. Une phrase longue, facile à retenir et unique est un excellent choix.*

**Q82. Qu'est-ce qui rend un mot de passe difficile à deviner ?**
- A. Une date de naissance
- B. Le nom de son animal
- C. Un mot du dictionnaire suivi d'un chiffre
- D. ✅ Sa longueur et son caractère imprévisible

*Explication : Les informations personnelles (date, prénom, animal) sont les premières que les attaquants essaient.*

#### Niveau 2 · Moyen

**Q83. Quel mot de passe est le plus faible ?**
- A. ✅ Marie2005!
- B. cheval-lune-brique-orage
- C. Le café du matin me rend heureux
- D. Un mot de passe de 20 caractères aléatoires généré par un gestionnaire

*Explication : Prénom plus année de naissance plus un symbole est très prévisible : les attaquants testent ces formes en premier.*

**Q84. Pourquoi « P@ssw0rd » est-il un mauvais mot de passe malgré les symboles ?**
- A. Il est trop long
- B. Il ne contient pas de majuscule
- C. ✅ Ces substitutions classiques sont connues des attaquants et présentes dans leurs listes
- D. Il contient trop de chiffres

*Explication : Remplacer « a » par « @ » ou « o » par « 0 » n'apporte presque rien : ces astuces sont déjà dans les dictionnaires d'attaque.*

#### Niveau 3 · Difficile

**Q85. Qu'est-ce qu'une attaque par force brute ?**
- A. Voler le mot de passe par un faux e-mail
- B. Deviner le mot de passe en observant l'écran
- C. ✅ Essayer systématiquement de nombreuses combinaisons jusqu'à trouver le bon mot de passe
- D. Casser le clavier de l'utilisateur

*Explication : Plus le mot de passe est long, plus le nombre de combinaisons à tester devient énorme.*

**Q86. Pourquoi recommande-t-on une phrase de passe de plusieurs mots au hasard ?**
- A. ✅ Elle est longue donc difficile à deviner, tout en restant facile à mémoriser
- B. Elle est plus courte qu'un mot de passe classique
- C. Elle est imposée par la loi
- D. Elle ne peut pas contenir d'espaces

*Explication : Quatre ou cinq mots tirés au hasard offrent beaucoup de combinaisons et restent plus faciles à retenir qu'une suite de symboles.*

#### Niveau 4 · Expert

**Q87. Que mesure l'entropie d'un mot de passe ?**
- A. Sa date d'expiration
- B. Sa longueur exacte
- C. Son niveau de chiffrement
- D. ✅ Son imprévisibilité, exprimée en bits

*Explication : Plus l'entropie est élevée, plus le nombre d'essais nécessaires pour le trouver est grand. Un mot de passe choisi au hasard en a plus qu'un mot de passe « malin » mais prévisible.*

**Q88. Qu'est-ce qu'une attaque par dictionnaire ?**
- A. Lire un dictionnaire pour trouver des idées
- B. ✅ Tester des mots de passe courants et leurs variantes à partir d'une liste
- C. Voler le dictionnaire de l'utilisateur
- D. Envoyer un dictionnaire par e-mail

*Explication : Les listes contiennent des millions de mots de passe réellement utilisés, issus de fuites de données.*

### Sujet 2 · Un compte, un mot de passe

#### Niveau 1 · Facile

**Q89. Pourquoi faut-il un mot de passe différent pour chaque compte ?**
- A. Pour avoir moins de mots de passe à retenir
- B. ✅ Si l'un est volé, les autres comptes restent protégés
- C. Parce que tous les sites l'exigent
- D. Pour que les mots de passe expirent plus vite

*Explication : Les pirates essaient un mot de passe volé sur d'autres sites. Avec un mot de passe unique par compte, une fuite reste limitée.*

**Q90. Votre mot de passe est réutilisé sur 5 sites et l'un d'eux est piraté. Que risquez-vous ?**
- A. Rien, les autres sites sont protégés
- B. Seulement le site piraté
- C. Un virus sur votre ordinateur
- D. ✅ Que les quatre autres comptes soient aussi attaqués

*Explication : Les attaquants testent automatiquement les identifiants volés sur d'autres services.*

#### Niveau 2 · Moyen

**Q91. Qu'est-ce que le « credential stuffing » ?**
- A. ✅ Tester sur de nombreux sites des identifiants volés ailleurs
- B. Remplir automatiquement un formulaire
- C. Stocker ses mots de passe dans un fichier
- D. Chiffrer ses identifiants

*Explication : L'attaque est automatisée et réussit à cause de la réutilisation des mots de passe.*

**Q92. Quel service permet de vérifier si votre adresse e-mail apparaît dans une fuite de données ?**
- A. Wikipédia
- B. YouTube
- C. ✅ Have I Been Pwned
- D. Google Maps

*Explication : Si votre adresse apparaît dans une fuite, changez le mot de passe du compte concerné et partout où il est réutilisé.*

#### Niveau 3 · Difficile

**Q93. Votre adresse apparaît dans une fuite avec un mot de passe que vous utilisez encore. Que faites-vous ?**
- A. Ne rien faire
- B. Supprimer son adresse e-mail
- C. ✅ Le changer partout où il est utilisé, avec un mot de passe unique pour chaque compte
- D. Changer seulement la dernière lettre

*Explication : Un mot de passe fuité doit être considéré comme connu de tous.*

**Q94. Pourquoi changer « Motdepasse1 » en « Motdepasse2 » est-il peu efficace ?**
- A. ✅ Les attaquants testent ces variantes évidentes
- B. C'est trop long à retenir
- C. Le site refuse les chiffres
- D. Le mot de passe devient plus lisible

*Explication : Un nouveau mot de passe doit être sans rapport avec l'ancien.*

#### Niveau 4 · Expert

**Q95. À quoi sert le « sel » (salt) ajouté à un mot de passe côté serveur avant le hachage ?**
- A. À rendre le mot de passe plus salé à lire
- B. À supprimer le mot de passe après utilisation
- C. À envoyer le mot de passe par e-mail
- D. ✅ À éviter que deux mots de passe identiques donnent la même empreinte

*Explication : Le sel est une valeur aléatoire différente pour chaque utilisateur, ce qui ralentit les attaques par tables précalculées.*

**Q96. Pourquoi un site ne doit-il jamais stocker les mots de passe en clair ?**
- A. Cela prend trop de place
- B. ✅ En cas de fuite, ils seraient immédiatement utilisables : il faut les hacher
- C. Les caractères spéciaux sont interdits
- D. Cela ralentit le site

*Explication : On stocke une empreinte du mot de passe (hachage avec sel), pas le mot de passe lui-même.*

### Sujet 3 · Le coffre-fort

#### Niveau 1 · Facile

**Q97. À quoi sert un gestionnaire de mots de passe ?**
- A. À deviner les mots de passe oubliés des autres utilisateurs
- B. ✅ À stocker ses mots de passe de façon chiffrée et à en générer de solides
- C. À envoyer ses mots de passe à ses contacts
- D. À remplacer l'antivirus

*Explication : Il retient les mots de passe à votre place, et vous n'avez plus qu'un seul mot de passe principal solide à retenir.*

**Q98. Que faut-il retenir quand on utilise un gestionnaire de mots de passe ?**
- A. Tous ses mots de passe
- B. Aucun mot de passe
- C. Le dernier mot de passe créé
- D. ✅ Un seul mot de passe principal solide

*Explication : Le mot de passe principal ouvre le coffre : il doit être long, unique et ne jamais être noté en clair.*

#### Niveau 2 · Moyen

**Q99. Comment utiliser le générateur d'un gestionnaire de mots de passe ?**
- A. ✅ Créer un mot de passe long et aléatoire, différent pour chaque compte
- B. Générer le même mot de passe pour tous les comptes
- C. Partager le mot de passe avec ses amis
- D. Générer un mot de passe court pour s'en souvenir

*Explication : Comme le gestionnaire le retient, il n'y a aucune raison de choisir un mot de passe facile.*

**Q100. Où est-il déconseillé d'enregistrer ses mots de passe dans le navigateur ?**
- A. Sur son téléphone personnel protégé par un code
- B. Dans un gestionnaire chiffré
- C. ✅ Sur un ordinateur partagé ou public
- D. Dans un coffre-fort dédié

*Explication : Sur un appareil partagé, la personne suivante peut utiliser les mots de passe enregistrés.*

#### Niveau 3 · Difficile

**Q101. Quel risque reste présent même avec un gestionnaire de mots de passe ?**
- A. Aucun risque
- B. Le gestionnaire efface les mots de passe tout seul
- C. ✅ Si le mot de passe principal est faible ou volé, tout le coffre est exposé
- D. Les mots de passe deviennent identiques

*Explication : On protège aussi le gestionnaire par une double authentification.*

**Q102. Pourquoi ne faut-il pas noter ses mots de passe dans un fichier « mots_de_passe.txt » ?**
- A. ✅ Il est lisible par toute personne ou tout logiciel malveillant qui accède à l'appareil
- B. Il prend trop de place
- C. Il est chiffré automatiquement
- D. Il efface les mots de passe

*Explication : Un fichier en clair n'offre aucune protection. Un gestionnaire chiffre son contenu.*

#### Niveau 4 · Expert

**Q103. Que signifie « zero-knowledge » pour un gestionnaire de mots de passe ?**
- A. Le gestionnaire n'enregistre aucun mot de passe
- B. Il ne conserve aucune donnée
- C. Le coffre est effacé à chaque utilisation
- D. ✅ Le fournisseur ne peut pas lire votre coffre : il est chiffré avec une clé qu'il ne connaît pas

*Explication : Même si le fournisseur est piraté, les données volées restent chiffrées.*

**Q104. Que se passe-t-il souvent si l'on oublie le mot de passe principal d'un gestionnaire zero-knowledge ?**
- A. Le fournisseur le réinitialise toujours
- B. ✅ Le coffre est irrécupérable sans clé de récupération : il faut conserver une clé de secours
- C. Le coffre est envoyé par e-mail
- D. Les mots de passe sont affichés en clair

*Explication : Puisque le fournisseur ne connaît pas la clé, il ne peut pas déchiffrer le coffre à votre place.*

### Sujet 4 · La double authentification

#### Niveau 1 · Facile

**Q105. Qu'ajoute la double authentification ?**
- A. Un deuxième mot de passe identique au premier
- B. ✅ Une deuxième preuve d'identité en plus du mot de passe, par exemple un code reçu sur le téléphone
- C. Une deuxième adresse e-mail
- D. Une sauvegarde automatique du compte

*Explication : Même si votre mot de passe est volé, un pirate ne peut pas se connecter sans ce deuxième élément.*

**Q106. Quel est un exemple de deuxième facteur ?**
- A. Son nom d'utilisateur
- B. Une seconde copie du mot de passe
- C. Son adresse e-mail
- D. ✅ Un code généré par une application d'authentification

*Explication : Les deux facteurs doivent être de nature différente : ce que l'on sait (mot de passe) et ce que l'on possède (téléphone, clé).*

#### Niveau 2 · Moyen

**Q107. Quel deuxième facteur est généralement plus sûr qu'un SMS ?**
- A. ✅ Une application d'authentification ou une clé de sécurité
- B. Une question secrète
- C. Un code envoyé par e-mail
- D. Un deuxième SMS

*Explication : Les SMS peuvent être interceptés ou détournés. Une application ou une clé physique sont plus robustes.*

**Q108. Pourquoi la double authentification protège-t-elle même si votre mot de passe a fuité ?**
- A. Elle efface les mots de passe volés
- B. Elle change automatiquement le mot de passe
- C. ✅ L'attaquant a aussi besoin du second facteur, que vous seul possédez
- D. Elle bloque tous les sites

*Explication : C'est pourquoi on l'active sur tous les comptes importants (messagerie, banque, réseaux sociaux).*

#### Niveau 3 · Difficile

**Q109. Vous recevez un code de double authentification que vous n'avez pas demandé. Que signifie-t-il ?**
- A. C'est une mise à jour du site
- B. C'est un cadeau du site
- C. ✅ Quelqu'un essaie peut-être de se connecter avec votre mot de passe : il faut le changer
- D. C'est une erreur sans importance

*Explication : Ne communiquez jamais le code, et changez le mot de passe du compte concerné.*

**Q110. Pourquoi conserver les codes de secours de la double authentification ?**
- A. ✅ Pour retrouver l'accès au compte si on perd son téléphone
- B. Pour les partager avec ses amis
- C. Pour désactiver la sécurité
- D. Pour augmenter son score

*Explication : Ils se rangent en lieu sûr, par exemple imprimés ou dans le gestionnaire de mots de passe.*

#### Niveau 4 · Expert

**Q111. Quelle est la faiblesse d'une double authentification par SMS ?**
- A. Les SMS sont toujours chiffrés de bout en bout
- B. Elle exige une connexion Internet permanente
- C. Elle ne marche qu'en France
- D. ✅ Le numéro peut être détourné (SIM swapping) ou les SMS interceptés

*Explication : Dans le SIM swapping, un fraudeur obtient une SIM qui reprend votre numéro et reçoit vos codes.*

**Q112. Qu'est-ce qu'un code TOTP ?**
- A. Un code envoyé par courrier postal
- B. ✅ Un code à usage unique et temporaire, calculé à partir d'un secret partagé et de l'heure
- C. Un mot de passe permanent
- D. Un code qui ne change jamais

*Explication : Une application d'authentification génère un nouveau code toutes les 30 secondes environ, sans réseau.*

### Sujet 5 · Récupérer son compte

#### Niveau 1 · Facile

**Q113. Vous avez oublié votre mot de passe. Que faites-vous ?**
- A. Je clique sur le lien d'un e-mail reçu qui promet de récupérer mon compte
- B. ✅ J'utilise la fonction « mot de passe oublié » sur le site officiel
- C. Je demande de l'aide à un inconnu qui me contacte en ligne
- D. J'utilise le mot de passe d'un autre de mes comptes

*Explication : Allez vous-même sur le site officiel en tapant son adresse, sans passer par un lien reçu dans un message.*

**Q114. Quelle information sert souvent à récupérer un compte ?**
- A. Son signe astrologique
- B. Sa couleur préférée
- C. Son adresse IP
- D. ✅ Une adresse e-mail ou un numéro de téléphone de récupération à jour

*Explication : Pensez à garder ces informations à jour pour ne pas perdre l'accès à vos comptes.*

#### Niveau 2 · Moyen

**Q115. Pourquoi les questions secrètes (par exemple « nom de jeune fille de votre mère ») sont-elles peu sûres ?**
- A. ✅ Les réponses se devinent ou se trouvent facilement (réseaux sociaux, état civil)
- B. Elles sont trop longues
- C. Elles sont obligatoires
- D. Elles sont toujours chiffrées

*Explication : Si vous devez en utiliser une, répondez par un mot de passe aléatoire plutôt que par la vraie réponse.*

**Q116. Vous recevez un e-mail de réinitialisation de mot de passe que vous n'avez pas demandé. Que faites-vous ?**
- A. Je clique pour voir ce qui se passe
- B. Je transfère le message à mes contacts
- C. ✅ Je ne clique pas sur le lien, et je vérifie la sécurité de mon compte depuis le site officiel
- D. Je réponds à l'expéditeur

*Explication : Quelqu'un a peut-être saisi votre adresse sur le site. Changez votre mot de passe si vous avez un doute.*

#### Niveau 3 · Difficile

**Q117. Quel risque si l'adresse e-mail de récupération d'un compte est elle-même piratée ?**
- A. Aucun risque
- B. Seulement la perte de quelques e-mails
- C. ✅ L'attaquant peut réinitialiser les mots de passe de tous les comptes qui y sont liés
- D. Le compte est supprimé

*Explication : La messagerie est la clé de nombreux autres comptes : elle mérite le mot de passe le plus solide et la double authentification.*

**Q118. Après avoir récupéré un compte piraté, que faut-il vérifier ?**
- A. ✅ Les appareils connectés, les règles de redirection d'e-mails et les informations de récupération modifiées
- B. La météo
- C. La couleur du thème
- D. Le fond d'écran

*Explication : L'attaquant a pu laisser des moyens de revenir (redirection, numéro de récupération ajouté).*

#### Niveau 4 · Expert

**Q119. Pourquoi le lien de réinitialisation d'un mot de passe expire-t-il rapidement ?**
- A. Pour économiser de la place sur le serveur
- B. Parce que la loi l'impose
- C. À cause d'un bug du site
- D. ✅ Pour limiter le temps pendant lequel un attaquant pourrait l'utiliser

*Explication : Le lien ne doit fonctionner qu'une fois et seulement pendant une courte durée.*

**Q120. Qu'est-ce qu'une passkey (clé d'accès) ?**
- A. Un mot de passe très long
- B. ✅ Un identifiant basé sur une paire de clés cryptographiques, déverrouillé par biométrie ou code, sans mot de passe à saisir
- C. Une clé USB en bois
- D. Un code SMS permanent

*Explication : La passkey est liée au site légitime, ce qui la rend résistante au phishing.*

## Monde 4 · Sécurité du matériel

### Sujet 1 · Verrouiller son ordinateur

#### Niveau 1 · Facile

**Q121. Que faut-il faire en quittant son poste quelques minutes ?**
- A. Le laisser tel quel, c'est rapide
- B. ✅ Verrouiller la session (par exemple avec Windows + L sous Windows)
- C. Baisser seulement la luminosité de l'écran
- D. Fermer uniquement la fenêtre du navigateur

*Explication : Une session ouverte donne accès à vos fichiers et à vos comptes à toute personne qui passe.*

**Q122. Quel raccourci verrouille rapidement une session Windows ?**
- A. Ctrl + C
- B. Alt + F4
- C. Ctrl + Z
- D. ✅ Windows + L

*Explication : Sur un Mac, le raccourci est Ctrl + Cmd + Q.*

#### Niveau 2 · Moyen

**Q123. Pourquoi activer le verrouillage automatique après quelques minutes d'inactivité ?**
- A. ✅ Au cas où l'on oublie de verrouiller la session
- B. Pour économiser de la place sur le disque
- C. Pour accélérer l'ordinateur
- D. Pour installer des mises à jour

*Explication : C'est un filet de sécurité qui protège même quand on s'éloigne distraitement.*

**Q124. Pourquoi activer le chiffrement du disque (BitLocker, FileVault) ?**
- A. Pour que l'ordinateur démarre plus vite
- B. Pour remplacer l'antivirus
- C. ✅ Si l'ordinateur est volé, les données restent illisibles sans la clé
- D. Pour libérer de la place

*Explication : Sans chiffrement, un voleur peut lire le disque en le branchant sur un autre ordinateur.*

#### Niveau 3 · Difficile

**Q125. Votre ordinateur portable est volé. Qu'est-ce qui protège le mieux vos fichiers ?**
- A. Un fond d'écran personnalisé
- B. Votre nom collé sur l'appareil
- C. ✅ Un disque chiffré et une session protégée par un mot de passe
- D. Un autocollant « propriété privée »

*Explication : Le mot de passe seul ne suffit pas : on peut retirer le disque. Le chiffrement protège les données elles-mêmes.*

**Q126. Pourquoi est-il risqué d'utiliser un compte administrateur pour l'usage de tous les jours ?**
- A. ✅ Un logiciel malveillant hérite de droits élevés et peut modifier tout le système
- B. L'ordinateur devient plus lent
- C. Les mises à jour sont bloquées
- D. L'accès à Internet est coupé

*Explication : On utilise un compte standard au quotidien et l'administrateur seulement quand c'est nécessaire.*

#### Niveau 4 · Expert

**Q127. Que signifie le principe du moindre privilège ?**
- A. Donner tous les droits à tout le monde
- B. Supprimer tous les comptes utilisateurs
- C. Limiter le temps de connexion
- D. ✅ N'accorder que les droits nécessaires pour réaliser une tâche

*Explication : Moins de droits, c'est moins de dégâts possibles si un compte ou un logiciel est compromis.*

**Q128. Quel est le rôle d'un pare-feu (firewall) local ?**
- A. Chiffrer le disque dur
- B. ✅ Filtrer les connexions réseau entrantes et sortantes selon des règles
- C. Supprimer les virus déjà installés
- D. Sauvegarder les fichiers

*Explication : Il bloque les connexions non autorisées vers et depuis l'ordinateur, mais il ne remplace pas un antivirus.*

### Sujet 2 · Les mises à jour

#### Niveau 1 · Facile

**Q129. Pourquoi faut-il installer les mises à jour ?**
- A. Elles ralentissent volontairement l'appareil
- B. ✅ Elles corrigent des failles de sécurité que des attaquants pourraient exploiter
- C. Elles servent uniquement à changer l'apparence
- D. Elles ne concernent que les jeux vidéo

*Explication : Une faille connue et non corrigée est une porte ouverte pour les attaquants.*

**Q130. Que faire quand le système propose une mise à jour de sécurité ?**
- A. L'ignorer pendant des mois
- B. Désactiver définitivement les mises à jour
- C. Attendre qu'un virus arrive
- D. ✅ L'installer dès que possible

*Explication : Redémarrez l'appareil si c'est demandé : la mise à jour n'est parfois appliquée qu'après le redémarrage.*

#### Niveau 2 · Moyen

**Q131. Pourquoi activer les mises à jour automatiques ?**
- A. ✅ Pour ne pas oublier d'installer les correctifs de sécurité
- B. Pour changer l'apparence de l'appareil
- C. Pour voir plus de publicités
- D. Pour économiser la batterie

*Explication : Une mise à jour automatique réduit le temps pendant lequel l'appareil reste vulnérable.*

**Q132. Un logiciel n'est plus mis à jour par son éditeur (fin de support). Que faire ?**
- A. Continuer à l'utiliser sans rien changer
- B. Désactiver Internet sur toute la maison
- C. ✅ Le remplacer par une version ou un logiciel encore supporté
- D. Le renommer

*Explication : Les failles découvertes après la fin du support ne sont plus corrigées.*

#### Niveau 3 · Difficile

**Q133. Qu'est-ce qu'une faille « zero-day » ?**
- A. Une faille corrigée le jour même
- B. Un virus qui s'active le lundi
- C. ✅ Une faille inconnue de l'éditeur, exploitée avant la publication d'un correctif
- D. Une panne de batterie

*Explication : L'éditeur n'a eu « zéro jour » pour la corriger. On se protège en gardant tout à jour et en limitant l'exposition.*

**Q134. Pourquoi les objets connectés (caméra, ampoule, prise) doivent-ils aussi être mis à jour ?**
- A. ✅ Leur firmware peut contenir des failles exploitables à distance
- B. Pour changer leur couleur
- C. Ils n'ont pas besoin de mise à jour
- D. Ils fonctionnent sans Internet

*Explication : Un objet connecté oublié et non mis à jour peut devenir un point d'entrée dans le réseau de la maison.*

#### Niveau 4 · Expert

**Q135. Pourquoi installer rapidement un correctif de sécurité après sa publication ?**
- A. Le correctif expire au bout d'un jour
- B. C'est obligatoire par la loi
- C. Le correctif devient payant
- D. ✅ Les attaquants analysent les correctifs pour exploiter la faille sur les systèmes non mis à jour

*Explication : Dès qu'un correctif est publié, la faille devient publique, et les attaques augmentent.*

**Q136. Où faut-il télécharger une mise à jour du firmware d'un routeur ?**
- A. Via un lien reçu dans un message
- B. ✅ Sur le site officiel du fabricant ou depuis l'interface d'administration
- C. Sur un forum quelconque
- D. Sur une clé USB trouvée

*Explication : Un faux firmware peut contenir un logiciel malveillant qui prend le contrôle du routeur.*

### Sujet 3 · Les clés USB

#### Niveau 1 · Facile

**Q137. Vous trouvez une clé USB dans la rue. Que faites-vous ?**
- A. Je la branche sur mon ordinateur pour retrouver son propriétaire
- B. ✅ Je ne la branche pas et je la remets à un responsable
- C. Je la branche sur un vieil ordinateur sans importance
- D. Je la formate puis je la garde

*Explication : Une clé piégée peut installer un logiciel malveillant dès qu'elle est branchée, même pour la formater.*

**Q138. Quel risque présente une clé USB inconnue ?**
- A. Elle est forcément trop lente
- B. Elle est toujours déjà pleine
- C. Elle n'a aucun risque
- D. ✅ Elle peut contenir un logiciel malveillant qui se lance à la connexion

*Explication : Les attaquants laissent volontairement des clés piégées dans des lieux publics.*

#### Niveau 2 · Moyen

**Q139. Vous devez utiliser une clé USB prêtée. Quelle précaution prendre ?**
- A. ✅ L'analyser avec un antivirus avant d'ouvrir les fichiers
- B. Ouvrir directement tous les fichiers
- C. La brancher sur plusieurs ordinateurs
- D. La renommer

*Explication : Une clé peut transporter des logiciels malveillants sans que son propriétaire le sache.*

**Q140. Comment protéger les données d'une clé USB en cas de perte ?**
- A. En collant une étiquette « confidentiel »
- B. En la cachant dans un tiroir
- C. ✅ En les chiffrant
- D. En renommant les fichiers

*Explication : Une clé chiffrée reste illisible sans la clé de déchiffrement, même si quelqu'un la trouve.*

#### Niveau 3 · Difficile

**Q141. Qu'est-ce qu'une attaque « BadUSB » ?**
- A. Une clé USB cassée
- B. Une clé USB lente
- C. ✅ Un appareil USB qui se fait passer pour un clavier et tape des commandes à l'insu de l'utilisateur
- D. Un défaut de batterie

*Explication : L'ordinateur fait confiance à un clavier : l'appareil piégé peut lancer des commandes en quelques secondes.*

**Q142. Pourquoi désactiver l'exécution automatique (autorun) des supports amovibles ?**
- A. ✅ Pour empêcher un programme de se lancer sans action de l'utilisateur
- B. Pour accélérer le démarrage
- C. Pour économiser de l'énergie
- D. Pour mieux voir les clés USB

*Explication : Sans autorun, un programme caché sur une clé ne se lance pas tout seul.*

#### Niveau 4 · Expert

**Q143. Pourquoi une borne de recharge USB publique peut-elle poser problème ?**
- A. La charge est toujours plus lente
- B. Le câble est trop cher
- C. Les bornes consomment trop
- D. ✅ Le port peut aussi transmettre des données (« juice jacking ») : on préfère sa propre prise secteur

*Explication : Un câble « charge seule » ou un bloqueur de données limitent ce risque.*

**Q144. Que fait un bloqueur de données USB ?**
- A. Il chiffre les données du téléphone
- B. ✅ Il coupe les broches de données et ne laisse passer que l'alimentation
- C. Il accélère la recharge
- D. Il copie les données

*Explication : Il permet de recharger un appareil sans risquer d'échange de données avec le port.*

### Sujet 4 · Protéger son téléphone

#### Niveau 1 · Facile

**Q145. Quel réglage protège le mieux un téléphone en cas de perte ?**
- A. Garder l'écran sans verrouillage pour qu'on puisse le retrouver facilement
- B. ✅ Un verrouillage d'écran par code, empreinte ou visage
- C. Noter le code de déverrouillage au dos de la coque
- D. Désactiver les mises à jour automatiques

*Explication : Sans verrouillage, la personne qui trouve le téléphone a accès à vos messages, vos photos et vos comptes.*

**Q146. Que faire si vous perdez votre téléphone ?**
- A. Attendre qu'on le rapporte
- B. Changer le fond d'écran
- C. Racheter un téléphone sans rien faire d'autre
- D. ✅ Le localiser et le verrouiller à distance, puis prévenir l'opérateur

*Explication : Les systèmes proposent une fonction de localisation, de verrouillage et d'effacement à distance. L'opérateur peut bloquer la SIM.*

#### Niveau 2 · Moyen

**Q147. Quelle fonction permet d'effacer un téléphone volé à distance ?**
- A. ✅ La fonction de localisation et d'effacement à distance du système
- B. Le mode avion
- C. La luminosité automatique
- D. Le mode silencieux

*Explication : Il faut l'avoir activée avant la perte. Le mode avion, au contraire, coupe la communication avec le téléphone.*

**Q148. Pourquoi se méfier des applications installées en dehors de la boutique officielle ?**
- A. Elles sont toujours plus lentes
- B. Elles sont toujours gratuites
- C. ✅ Elles n'ont pas été contrôlées et peuvent contenir un logiciel malveillant
- D. Elles sont toujours illégales

*Explication : Les boutiques officielles filtrent une partie des applications malveillantes, sans garantie totale.*

#### Niveau 3 · Difficile

**Q149. Qu'est-ce que le « jailbreak » ou le « root » d'un téléphone, et quel est son risque ?**
- A. Réparer l'écran du téléphone
- B. Accélérer la batterie
- C. ✅ Contourner les protections du système, ce qui affaiblit la sécurité de l'appareil
- D. Sauvegarder les données

*Explication : Les protections intégrées (isolation des applications, vérification du système) sont alors affaiblies.*

**Q150. Quelle précaution prendre avec un Wi-Fi public sur son téléphone ?**
- A. ✅ Éviter les opérations sensibles, ou utiliser un VPN de confiance
- B. Se connecter à tous les réseaux ouverts
- C. Désactiver le verrouillage d'écran
- D. Y saisir ses mots de passe sans précaution

*Explication : Un réseau public peut être observé ou imité par un attaquant. HTTPS protège déjà une partie des échanges.*

#### Niveau 4 · Expert

**Q151. Que protège le code PIN de la carte SIM ?**
- A. Les mises à jour du système
- B. La connexion Wi-Fi
- C. Les photos du téléphone
- D. ✅ L'utilisation de la SIM dans un autre téléphone sans connaître le code

*Explication : Sans ce code, quelqu'un qui vole votre SIM ne peut pas s'en servir pour téléphoner ou recevoir des SMS.*

**Q152. Que faire avant de revendre ou de donner son téléphone ?**
- A. Ne rien faire
- B. ✅ Le sauvegarder, déconnecter ses comptes puis le réinitialiser aux paramètres d'usine
- C. Retirer seulement la coque
- D. Supprimer ses photos une par une

*Explication : La réinitialisation efface les données personnelles et les comptes associés.*

### Sujet 5 · Installer un logiciel

#### Niveau 1 · Facile

**Q153. Où faut-il télécharger un logiciel ?**
- A. Sur le premier site de téléchargement proposé par une publicité
- B. ✅ Sur le site officiel de l'éditeur ou sur la boutique d'applications officielle
- C. Sur un site inconnu qui propose la version « gratuite » d'un logiciel payant
- D. Depuis un lien reçu dans un message d'un inconnu

*Explication : Les copies modifiées ou piratées contiennent souvent des logiciels malveillants.*

**Q154. Un site propose un logiciel payant « cracké » gratuitement. Pourquoi est-ce risqué ?**
- A. Il est trop lourd
- B. Il est moins joli
- C. Il n'a pas de manuel
- D. ✅ Il est souvent infecté par des logiciels malveillants

*Explication : Les versions piratées sont un moyen très courant de diffuser des logiciels malveillants.*

#### Niveau 2 · Moyen

**Q155. Que faut-il vérifier avant d'installer un logiciel ?**
- A. ✅ L'éditeur, la source du téléchargement et les avis d'autres utilisateurs
- B. La couleur de l'icône
- C. La taille du fichier uniquement
- D. Le nom du fichier uniquement

*Explication : Un logiciel inconnu, sans avis et téléchargé depuis une source douteuse est à éviter.*

**Q156. Pendant l'installation, des cases cochées proposent des logiciels supplémentaires. Que faire ?**
- A. Tout accepter
- B. Cliquer sur « Suivant » sans lire
- C. ✅ Lire chaque étape et décocher ce que l'on ne veut pas
- D. Fermer l'ordinateur

*Explication : Les installateurs gratuits ajoutent parfois des barres d'outils ou des logiciels publicitaires.*

#### Niveau 3 · Difficile

**Q157. À quoi sert la somme de contrôle (hash, par exemple SHA-256) publiée avec un téléchargement ?**
- A. À chiffrer le fichier
- B. À compresser le fichier
- C. ✅ À vérifier que le fichier téléchargé n'a pas été modifié
- D. À activer la licence

*Explication : On calcule l'empreinte du fichier téléchargé et on la compare à celle publiée par l'éditeur.*

**Q158. Un simple fond d'écran demande les droits administrateur pour s'installer. Pourquoi est-ce suspect ?**
- A. ✅ Un programme aussi simple n'a pas besoin de ces droits
- B. C'est normal pour tous les programmes
- C. C'est obligatoire
- D. Cela accélère le fond d'écran

*Explication : Les droits administrateur ne se donnent que si le programme en a vraiment besoin.*

#### Niveau 4 · Expert

**Q159. Qu'est-ce que la signature numérique d'un logiciel ?**
- A. L'autographe du développeur
- B. Un mot de passe de licence
- C. Un nom de fichier
- D. ✅ Une preuve cryptographique de l'identité de l'éditeur et de l'intégrité du programme

*Explication : Le système avertit quand un programme n'est pas signé ou quand la signature est invalide.*

**Q160. Qu'est-ce qu'une attaque sur la chaîne d'approvisionnement logicielle (« supply chain ») ?**
- A. Voler des camions de livraison
- B. ✅ Compromettre un fournisseur ou une mise à jour légitime pour infecter ses clients
- C. Envoyer des e-mails de phishing
- D. Chiffrer un ordinateur

*Explication : Les clients font confiance à la mise à jour, qui contient pourtant un code malveillant.*

## Monde 5 · Sécurité en ligne

### Sujet 1 · Les liens suspects

#### Niveau 1 · Facile

**Q161. Comment voir où mène un lien avant de cliquer dessus ?**
- A. En regardant sa couleur
- B. ✅ En survolant le lien avec la souris pour afficher l'adresse réelle
- C. En vérifiant seulement le texte affiché
- D. En cliquant puis en fermant vite la page

*Explication : Le texte d'un lien peut cacher une tout autre adresse. Sur un téléphone, un appui long affiche l'adresse.*

**Q162. Dans quel cas un lien est-il le plus suspect ?**
- A. Quand vous l'avez saisi vous-même
- B. Quand il est dans vos favoris
- C. Quand un ami vous l'envoie en réponse à votre demande
- D. ✅ Quand il arrive dans un message inattendu avec un ton urgent

*Explication : Un lien inattendu qui pousse à agir vite est le schéma typique du phishing.*

#### Niveau 2 · Moyen

**Q163. Un QR code collé sur un parcmètre vous invite à payer. Que faites-vous ?**
- A. ✅ Je vérifie qu'il n'a pas été collé par-dessus l'original, et je préfère l'application officielle
- B. Je le scanne sans réfléchir
- C. Je paie le plus vite possible
- D. Je le partage à mes amis

*Explication : Les faux QR codes (« quishing ») mènent vers de faux sites de paiement.*

**Q164. Comment vérifier un lien raccourci sans cliquer dessus ?**
- A. Cliquer très vite
- B. Le copier dans Word
- C. ✅ Utiliser un service qui affiche l'adresse réelle derrière le lien raccourci
- D. Redémarrer l'ordinateur

*Explication : Un lien raccourci masque la destination. Des outils d'expansion d'URL montrent l'adresse finale.*

#### Niveau 3 · Difficile

**Q165. Pourquoi un lien caché dans un PDF ou une image doit-il aussi être vérifié ?**
- A. Les PDF ne contiennent jamais de liens
- B. Les images sont toujours sûres
- C. ✅ Les liens peuvent y être cachés comme dans un texte et mener vers un site piégé
- D. Seuls les liens en bleu sont dangereux

*Explication : Le danger vient de la destination du lien, pas de son apparence.*

**Q166. Vous avez cliqué sur un lien suspect et arrivez sur une page de connexion. Que faites-vous ?**
- A. ✅ Je ferme la page sans rien saisir
- B. Je saisis mon mot de passe pour voir
- C. Je saisis un faux mot de passe pour tester
- D. J'actualise la page

*Explication : Même un faux mot de passe confirme au pirate que votre adresse est active.*

#### Niveau 4 · Expert

**Q167. Pourquoi une « redirection ouverte » (open redirect) sur un site légitime intéresse-t-elle les attaquants ?**
- A. Elle accélère le site
- B. Elle chiffre les liens
- C. Elle supprime les cookies
- D. ✅ Elle permet de créer un lien qui commence par le vrai domaine mais mène vers un site malveillant

*Explication : Le lien paraît fiable car il commence par le nom d'un site connu.*

**Q168. Qu'est-ce qu'un « drive-by download » ?**
- A. Télécharger un fichier en voiture
- B. ✅ Le téléchargement automatique d'un logiciel malveillant en visitant simplement une page compromise
- C. Un téléchargement volontaire d'un fichier
- D. Un téléchargement très lent

*Explication : Garder le navigateur et le système à jour réduit ce risque.*

### Sujet 2 · Comprendre HTTPS

#### Niveau 1 · Facile

**Q169. Que garantit le cadenas (HTTPS) dans la barre d'adresse ?**
- A. Que le site est honnête et sans danger
- B. ✅ Que les échanges entre vous et le site sont chiffrés
- C. Que votre ordinateur est protégé contre les virus
- D. Que le site est un site officiel

*Explication : HTTPS protège la connexion, mais ne garantit pas l'honnêteté du site : un site frauduleux peut aussi l'utiliser.*

**Q170. Que signifie le « s » de HTTPS ?**
- A. Site
- B. Serveur
- C. Standard
- D. ✅ Sécurisé : les échanges sont chiffrés

*Explication : HTTPS est la version chiffrée de HTTP.*

#### Niveau 2 · Moyen

**Q171. Que signifie « http:// » (sans s) sur une page de connexion ?**
- A. ✅ Les données saisies circulent sans chiffrement
- B. Le site est plus rapide
- C. Le site est officiel
- D. Le site est ancien mais sûr

*Explication : Évitez de saisir un mot de passe ou des données sensibles sur une page sans HTTPS.*

**Q172. Un site frauduleux peut-il avoir un cadenas ?**
- A. Non, jamais
- B. Seulement s'il est gratuit
- C. ✅ Oui, le cadenas garantit seulement le chiffrement de la connexion
- D. Seulement le week-end

*Explication : Il faut aussi vérifier l'adresse du site et ne pas se fier uniquement au cadenas.*

#### Niveau 3 · Difficile

**Q173. À quoi sert un certificat numérique d'un site web ?**
- A. À installer un antivirus
- B. À acheter une licence
- C. ✅ À prouver l'identité du site (délivré par une autorité de certification) et à permettre le chiffrement
- D. À stocker les mots de passe

*Explication : Le navigateur vérifie le certificat avant d'établir la connexion chiffrée.*

**Q174. Le navigateur affiche « Votre connexion n'est pas privée » (certificat invalide). Que faire ?**
- A. ✅ Ne pas continuer, surtout pour saisir des identifiants
- B. Continuer quand même
- C. Ignorer l'avertissement
- D. Désactiver la protection du navigateur

*Explication : L'avertissement peut signaler un certificat expiré, un faux site ou une interception de la connexion.*

#### Niveau 4 · Expert

**Q175. Quelle attaque est facilitée sur un Wi-Fi public par un site sans HTTPS ?**
- A. La surchauffe de l'appareil
- B. La panne de la box
- C. Le piratage du clavier
- D. ✅ L'interception de la connexion (attaque de l'homme du milieu) : lecture ou modification des échanges

*Explication : Avec HTTPS, une personne qui intercepte les données ne peut pas les lire facilement.*

**Q176. À quoi sert HSTS ?**
- A. À hacher les mots de passe
- B. ✅ À obliger le navigateur à utiliser HTTPS pour un site, même si l'on tape http://
- C. À supprimer les cookies
- D. À voyager plus vite sur Internet

*Explication : HSTS empêche de revenir sur une connexion non chiffrée par erreur ou par attaque.*

### Sujet 3 · Les extensions

#### Niveau 1 · Facile

**Q177. Avant d'installer une extension de navigateur, que faut-il vérifier ?**
- A. Qu'elle est gratuite
- B. ✅ L'éditeur, les avis et les permissions qu'elle demande
- C. Qu'elle est proposée dans une publicité
- D. Qu'elle a une jolie icône

*Explication : Une extension peut lire ce que vous faites sur les sites. Il faut donc se méfier de celles qui demandent trop de droits.*

**Q178. Où faut-il télécharger une extension de navigateur ?**
- A. Depuis un lien reçu dans un message
- B. Sur n'importe quel site de téléchargement
- C. Depuis une clé USB trouvée
- D. ✅ Sur la boutique officielle du navigateur

*Explication : Même la boutique officielle n'est pas totalement sûre, mais elle filtre une partie des extensions malveillantes.*

#### Niveau 2 · Moyen

**Q179. Combien d'extensions faut-il garder installées ?**
- A. ✅ Seulement celles dont on a vraiment besoin, en supprimant les autres
- B. Le plus possible
- C. Toutes celles que l'on a essayées
- D. Aucune extension n'est utile

*Explication : Chaque extension est une porte d'entrée potentielle. Moins il y en a, mieux c'est.*

**Q180. Une extension de « coupons » demande de lire et modifier les données de tous les sites visités. Que faire ?**
- A. Accepter sans lire
- B. Accepter pour avoir des coupons
- C. ✅ Refuser : les permissions demandées sont excessives
- D. Ignorer la demande

*Explication : Une extension de réductions n'a pas besoin de lire vos mots de passe et vos messages.*

#### Niveau 3 · Difficile

**Q181. Pourquoi une extension peut-elle devenir dangereuse après son installation ?**
- A. Elle vieillit et s'use
- B. Elle change d'icône
- C. ✅ Elle peut être revendue ou mise à jour avec du code malveillant
- D. Elle consomme plus de papier

*Explication : Une extension fiable aujourd'hui peut être rachetée par un acteur malveillant.*

**Q182. Le navigateur affiche des pubs inattendues et sa page d'accueil a changé. Que vérifier ?**
- A. ✅ Les extensions installées, et supprimer celles qui sont inconnues
- B. La souris
- C. L'écran
- D. Le clavier

*Explication : C'est un signe fréquent d'une extension indésirable ou malveillante.*

#### Niveau 4 · Expert

**Q183. Que peut faire une extension malveillante qui peut lire les données de tous les sites ?**
- A. Rien du tout
- B. Changer la couleur de l'écran
- C. Afficher seulement des publicités
- D. ✅ Voir ce que vous saisissez (mots de passe, cartes bancaires) et voler vos cookies de session

*Explication : C'est pourquoi on lit les permissions avant d'installer.*

**Q184. Que permet à un attaquant un cookie de session volé ?**
- A. Rien
- B. ✅ Se faire passer pour vous sur un site sans connaître votre mot de passe
- C. Voir votre historique de navigation de l'an dernier
- D. Supprimer le site

*Explication : Le cookie prouve que vous êtes connecté. Se déconnecter et révoquer les sessions invalide les cookies volés.*

### Sujet 4 · Les permissions

#### Niveau 1 · Facile

**Q185. Une application de lampe de poche demande l'accès à vos contacts et à votre micro. Que faites-vous ?**
- A. J'accepte, c'est normal
- B. ✅ Je refuse : ces accès n'ont aucun rapport avec son usage
- C. J'accepte seulement le micro
- D. J'accepte puis je la désinstalle

*Explication : Une application ne doit demander que les autorisations utiles à sa fonction. En désinstallant après avoir accepté, vos données ont déjà pu être envoyées.*

**Q186. Quelle permission une application de retouche photo peut-elle légitimement demander ?**
- A. La lecture de vos SMS
- B. L'écoute permanente du micro
- C. La gestion de vos appels
- D. ✅ L'accès à vos photos

*Explication : La permission doit correspondre à la fonction de l'application.*

#### Niveau 2 · Moyen

**Q187. Où modifier les permissions accordées à une application ?**
- A. ✅ Dans les paramètres du système, rubrique applications
- B. Dans la corbeille
- C. Dans le menu d'un jeu
- D. Dans le moteur de recherche

*Explication : On peut à tout moment retirer une permission accordée trop vite.*

**Q188. Une application météo demande votre position précise en permanence. Quelle alternative ?**
- A. Accepter toujours
- B. Désactiver complètement le téléphone
- C. ✅ Choisir « seulement pendant l'utilisation » ou une position approximative
- D. Désinstaller toutes les applications

*Explication : La position approximative suffit pour la météo, et elle limite le suivi.*

#### Niveau 3 · Difficile

**Q189. Pourquoi retirer les permissions que l'on n'utilise plus ?**
- A. Pour libérer de la mémoire
- B. Pour augmenter la vitesse du téléphone
- C. ✅ Pour limiter les données qu'une application peut collecter ou exposer en cas de compromission
- D. Pour éviter les mises à jour

*Explication : Moins une application a d'accès, moins elle peut en faire un mauvais usage.*

**Q190. Un site demande l'autorisation d'envoyer des notifications. Que faire si l'on n'en a pas besoin ?**
- A. ✅ Refuser (bloquer les notifications)
- B. Accepter pour pouvoir lire le site
- C. Accepter puis supprimer les cookies
- D. Cliquer sur tous les boutons

*Explication : Les notifications sont parfois utilisées pour afficher des publicités ou des messages d'arnaque.*

#### Niveau 4 · Expert

**Q191. Pourquoi la permission d'accessibilité sur Android est-elle sensible ?**
- A. Elle permet de voir de loin
- B. Elle change la couleur de l'écran
- C. Elle augmente la taille des textes
- D. ✅ Elle permet à une application de lire l'écran et d'agir à votre place, ce qui intéresse les logiciels malveillants

*Explication : N'accordez cette permission qu'à une application de confiance qui en a vraiment besoin.*

**Q192. Que signifie le principe de minimisation des données (RGPD) ?**
- A. Réduire la taille des fichiers
- B. ✅ Ne collecter ou ne donner que les données strictement nécessaires
- C. Stocker toutes les données possibles
- D. Chiffrer toutes les données

*Explication : Cela s'applique aux organisations qui collectent des données, et aux utilisateurs qui choisissent ce qu'ils donnent.*

### Sujet 5 · Les appareils partagés

#### Niveau 1 · Facile

**Q193. Que faut-il faire avant de quitter un ordinateur partagé (bibliothèque, salle de classe) ?**
- A. Fermer simplement la fenêtre du navigateur
- B. ✅ Se déconnecter de ses comptes et fermer sa session
- C. Laisser la session ouverte pour la personne suivante
- D. Enregistrer ses mots de passe dans le navigateur

*Explication : Sinon, la personne suivante peut accéder à vos comptes.*

**Q194. Quel mode de navigation limite les traces laissées sur un ordinateur public ?**
- A. Le mode sombre
- B. Le plein écran
- C. Le zoom
- D. ✅ La navigation privée

*Explication : Il n'efface pas ce que voit le réseau, et il faut quand même se déconnecter de ses comptes.*

#### Niveau 2 · Moyen

**Q195. Faut-il cocher « Rester connecté » sur un ordinateur public ?**
- A. ✅ Non, jamais
- B. Oui, pour gagner du temps
- C. Oui, mais seulement pour la banque
- D. Oui, si l'on revient dans 5 minutes

*Explication : Sinon, la personne suivante reste connectée à votre compte.*

**Q196. Vous venez de vous déconnecter de votre messagerie sur un PC de bibliothèque. Que faire encore ?**
- A. Rien, c'est terminé
- B. Éteindre l'écran
- C. ✅ Fermer la fenêtre de navigation privée et supprimer les fichiers téléchargés
- D. Laisser les fichiers sur le bureau

*Explication : Les fichiers téléchargés restent accessibles aux utilisateurs suivants.*

#### Niveau 3 · Difficile

**Q197. Pourquoi éviter de saisir un mot de passe sensible sur un ordinateur public ?**
- A. Le clavier est usé
- B. L'ordinateur est trop lent
- C. ✅ Il peut y avoir un enregistreur de frappe (keylogger)
- D. L'écran est trop petit

*Explication : Un keylogger enregistre tout ce qui est tapé, mots de passe compris.*

**Q198. Vous prêtez votre ordinateur à un ami. Quelle bonne pratique ?**
- A. ✅ Lui faire utiliser un compte invité séparé
- B. Lui donner votre mot de passe
- C. Désactiver l'antivirus
- D. Laisser votre session ouverte

*Explication : Un compte invité limite l'accès à vos fichiers et à vos comptes.*

#### Niveau 4 · Expert

**Q199. Qu'est-ce qu'un keylogger ?**
- A. Un clavier sans fil
- B. Un gestionnaire de mots de passe
- C. Un antivirus
- D. ✅ Un logiciel ou un matériel qui enregistre les touches tapées au clavier

*Explication : Il peut voler vos mots de passe et vos messages sans que vous le sachiez.*

**Q200. Comment limiter le risque d'un keylogger sur un appareil inconnu ?**
- A. Taper plus vite
- B. ✅ Éviter de s'y connecter ; sinon, activer la double authentification et changer ensuite le mot de passe
- C. Alterner majuscules et minuscules
- D. Saisir le mot de passe lettre par lettre

*Explication : Un appareil de confiance reste la meilleure solution pour les comptes importants.*

## Monde 6 · Sécurité des données

### Sujet 1 · Sauvegarder ses fichiers

#### Niveau 1 · Facile

**Q201. Quelle pratique de sauvegarde est la plus sûre ?**
- A. Garder une seule copie, sur le disque de l'ordinateur
- B. ✅ Avoir plusieurs copies, sur des supports différents, dont une séparée de l'ordinateur
- C. Copier le fichier dans un autre dossier du même disque
- D. Sauvegarder une seule fois, puis ne plus y penser

*Explication : En cas de panne, de vol ou de rançongiciel, la copie séparée reste intacte.*

**Q202. À quelle fréquence faut-il sauvegarder des fichiers importants ?**
- A. Jamais
- B. Une seule fois dans sa vie
- C. Seulement après les avoir perdus
- D. ✅ Régulièrement, selon la fréquence à laquelle ils changent

*Explication : Le plus simple est d'automatiser la sauvegarde.*

#### Niveau 2 · Moyen

**Q203. Que signifie la règle de sauvegarde « 3-2-1 » ?**
- A. ✅ 3 copies, sur 2 supports différents, dont 1 hors site
- B. 3 mots de passe, 2 comptes, 1 clé
- C. 3 jours, 2 heures, 1 minute
- D. 3 ordinateurs, 2 écrans, 1 clavier

*Explication : Elle protège contre la panne, la perte, le vol et les sinistres comme un incendie.*

**Q204. Un service de synchronisation en ligne est-il une sauvegarde ?**
- A. Oui, toujours
- B. Oui, car il est en ligne
- C. ✅ Pas forcément : une suppression ou un chiffrement par un rançongiciel se synchronise aussi
- D. Oui, il protège de tout

*Explication : Une vraie sauvegarde conserve des versions anciennes qui ne sont pas modifiées par la synchronisation.*

#### Niveau 3 · Difficile

**Q205. Pourquoi garder une copie de sauvegarde hors site (autre lieu, cloud) ?**
- A. Pour qu'elle soit plus rapide
- B. Pour qu'elle coûte moins cher
- C. ✅ Pour survivre à un incendie, un vol ou une inondation du lieu principal
- D. Ce n'est pas utile

*Explication : Si toutes les copies sont au même endroit, un seul sinistre peut tout détruire.*

**Q206. Quel est l'intérêt d'une sauvegarde « versionnée » ?**
- A. ✅ Retrouver une version antérieure d'un fichier (avant corruption ou chiffrement)
- B. Prendre moins de place
- C. Chiffrer les fichiers
- D. Ouvrir les fichiers plus vite

*Explication : Si un fichier est abîmé sans qu'on s'en aperçoive, une ancienne version permet de le récupérer.*

#### Niveau 4 · Expert

**Q207. Qu'est-ce qu'une sauvegarde incrémentale ?**
- A. Elle copie tout à chaque fois
- B. Elle est toujours chiffrée
- C. Elle est imprimée sur papier
- D. ✅ Elle ne copie que ce qui a changé depuis la dernière sauvegarde

*Explication : Elle est plus rapide et prend moins de place, mais la restauration nécessite la chaîne de sauvegardes.*

**Q208. Pourquoi chiffrer les sauvegardes stockées hors site ?**
- A. Pour accélérer les copies
- B. ✅ Pour que personne d'autre ne puisse lire les données en cas de vol ou de fuite
- C. Pour réduire la taille des fichiers
- D. Pour changer leur format

*Explication : Une sauvegarde contient les mêmes données que l'original : elle mérite la même protection.*

### Sujet 2 · Sa vie privée

#### Niveau 1 · Facile

**Q209. Quelle information est la plus risquée à publier publiquement ?**
- A. Une photo de paysage
- B. ✅ Son adresse personnelle et ses dates de vacances
- C. Son plat préféré
- D. Son avis sur un film

*Explication : Elle indique où vous habitez et quand le logement est vide, et elle aide aussi à usurper votre identité.*

**Q210. Que signifie « mettre son profil en privé » sur un réseau social ?**
- A. Le profil est supprimé
- B. Le profil est hors ligne
- C. Le profil devient payant
- D. ✅ Seuls les contacts acceptés voient les publications

*Explication : Vérifiez aussi qui peut voir vos anciennes publications et vos photos.*

#### Niveau 2 · Moyen

**Q211. Pourquoi une photo publiée peut-elle révéler plus que prévu ?**
- A. ✅ Les métadonnées (lieu, date) et l'arrière-plan donnent des indices
- B. Les pixels contiennent un virus
- C. Le fichier est trop lourd
- D. Le filtre change les couleurs

*Explication : Certains réseaux retirent les métadonnées, pas tous. L'arrière-plan peut aussi montrer une adresse ou une plaque.*

**Q212. Une personne inconnue vous envoie une demande d'ami. Que faites-vous ?**
- A. J'accepte toujours
- B. J'accepte pour avoir plus d'amis
- C. ✅ Je vérifie qui elle est, et je refuse si je ne la connais pas
- D. Je l'ignore sans bloquer

*Explication : Un faux profil peut servir à collecter des informations sur vous et vos proches.*

#### Niveau 3 · Difficile

**Q213. Qu'est-ce que le droit à l'effacement du RGPD ?**
- A. Le droit d'effacer le disque de n'importe quel ordinateur
- B. Le droit d'auteur
- C. ✅ Le droit de demander à une organisation de supprimer vos données personnelles dans certains cas
- D. Le droit de vote

*Explication : Il fait partie des droits que le RGPD donne aux personnes sur leurs données.*

**Q214. Pourquoi vos informations publiques aident-elles les arnaqueurs ?**
- A. ✅ Ils s'en servent pour préparer des messages ou des appels crédibles (ingénierie sociale)
- B. Elles ralentissent leurs ordinateurs
- C. Elles les empêchent d'agir
- D. Elles ne servent à rien

*Explication : Plus un message cite des détails vrais sur vous, plus on a tendance à lui faire confiance.*

#### Niveau 4 · Expert

**Q215. Qu'est-ce qu'un traceur publicitaire (cookie tiers) ?**
- A. Un cookie de cuisine
- B. Un virus
- C. Un mot de passe enregistré
- D. ✅ Un élément qui suit votre navigation d'un site à l'autre pour construire un profil

*Explication : Les navigateurs permettent de bloquer ou de limiter ces cookies.*

**Q216. Qu'est-ce qu'une « donnée à caractère personnel » selon le RGPD ?**
- A. Seulement le nom et le prénom
- B. ✅ Toute information qui permet d'identifier une personne, directement ou indirectement
- C. Seulement les données bancaires
- D. Seulement les secrets professionnels

*Explication : Par exemple un numéro de téléphone, une adresse IP ou une photo peuvent être des données personnelles.*

### Sujet 3 · Le chiffrement

#### Niveau 1 · Facile

**Q217. À quoi sert le chiffrement ?**
- A. À compresser un fichier pour qu'il prenne moins de place
- B. ✅ À rendre des données illisibles pour quelqu'un qui n'a pas la clé
- C. À supprimer définitivement un fichier
- D. À accélérer le transfert des données

*Explication : Si un appareil chiffré est volé, ses données restent illisibles sans la clé.*

**Q218. Que faut-il pour lire des données chiffrées ?**
- A. Un antivirus
- B. Plus de mémoire
- C. Un pare-feu
- D. ✅ La clé de déchiffrement

*Explication : Sans la clé, les données sont pratiquement impossibles à lire.*

#### Niveau 2 · Moyen

**Q219. Quelle est la différence entre chiffrement et hachage ?**
- A. ✅ Le chiffrement est réversible avec la clé, le hachage est à sens unique
- B. Il n'y a aucune différence
- C. Le hachage est réversible, pas le chiffrement
- D. Le hachage sert uniquement aux images

*Explication : Le hachage sert à vérifier une donnée (mot de passe, fichier) sans pouvoir retrouver l'original.*

**Q220. Que garantit le chiffrement de bout en bout d'une messagerie ?**
- A. Que le téléphone ne peut pas être volé
- B. Que les contacts sont cachés
- C. ✅ Seuls l'expéditeur et le destinataire peuvent lire les messages
- D. Que les appels sont gratuits

*Explication : Même le fournisseur du service ne peut pas lire le contenu des messages.*

#### Niveau 3 · Difficile

**Q221. Quelle est la différence entre chiffrement symétrique et asymétrique ?**
- A. Symétrique : deux clés ; asymétrique : une seule
- B. Il n'y a aucune différence
- C. ✅ Symétrique : une même clé chiffre et déchiffre ; asymétrique : une clé publique et une clé privée
- D. L'asymétrique ne sert que pour les disques

*Explication : Le chiffrement asymétrique permet d'échanger sans avoir à partager un secret à l'avance (HTTPS, e-mails chiffrés).*

**Q222. Que ne faut-il jamais partager en chiffrement asymétrique ?**
- A. ✅ La clé privée
- B. La clé publique
- C. Le message chiffré
- D. Le nom de l'algorithme

*Explication : Quiconque possède votre clé privée peut déchiffrer vos messages et se faire passer pour vous.*

#### Niveau 4 · Expert

**Q223. Pourquoi ne faut-il pas inventer son propre algorithme de chiffrement ?**
- A. C'est interdit par la loi
- B. Cela ralentit l'ordinateur
- C. Cela coûte trop cher
- D. ✅ Les algorithmes éprouvés ont été analysés par la communauté, alors qu'un algorithme « maison » cache souvent des failles

*Explication : En cryptographie, on utilise des algorithmes publics et éprouvés (comme AES).*

**Q224. Pourquoi MD5 et SHA-1 ne sont-ils plus recommandés en sécurité ?**
- A. Ils sont trop lents
- B. ✅ Des collisions ont été trouvées : deux contenus différents peuvent avoir la même empreinte
- C. Ils chiffrent trop fort
- D. Ils ne fonctionnent plus sur Windows

*Explication : On utilise aujourd'hui des fonctions comme SHA-256 ou SHA-3.*

### Sujet 4 · Partager un document

#### Niveau 1 · Facile

**Q225. Comment partager un document confidentiel avec un collègue ?**
- A. Le publier avec un lien ouvert à tous
- B. ✅ Le partager uniquement avec cette personne, avec les droits nécessaires (lecture seule si possible)
- C. Donner son mot de passe à ce collègue
- D. Le déposer sur un site de partage public

*Explication : On partage le minimum nécessaire, avec les personnes concernées seulement, et on ne donne jamais son mot de passe.*

**Q226. Un lien de partage « accessible à toute personne disposant du lien » est-il privé ?**
- A. Oui, car il est long
- B. Oui, car il est caché
- C. Oui, si on ne le dit à personne
- D. ✅ Non : quiconque a le lien peut y accéder

*Explication : Un lien peut être transféré ou deviné. Préférez le partage avec des adresses précises.*

#### Niveau 2 · Moyen

**Q227. Quel droit donner à une personne qui doit seulement lire un document ?**
- A. ✅ La lecture seule
- B. La modification
- C. La suppression
- D. La propriété

*Explication : Moins de droits, c'est moins de risques d'erreur ou de suppression.*

**Q228. Le projet est terminé et le partage n'est plus nécessaire. Que faites-vous ?**
- A. Je laisse le partage actif
- B. Je supprime mon compte
- C. ✅ Je retire les accès
- D. Je ne fais rien

*Explication : Les accès oubliés restent un risque, par exemple si un compte est piraté plus tard.*

#### Niveau 3 · Difficile

**Q229. Vous envoyez un document par e-mail à la mauvaise personne. Que faites-vous ?**
- A. Je ne fais rien
- B. J'attends que quelqu'un le remarque
- C. ✅ Je préviens le service informatique ou le responsable des données, et je demande la suppression du message
- D. Je supprime le message de mes envoyés

*Explication : Signaler vite permet de limiter les conséquences. Une fuite de données personnelles peut devoir être déclarée.*

**Q230. Pourquoi supprimer les métadonnées d'un document avant de le publier ?**
- A. ✅ Elles peuvent révéler l'auteur, l'historique de modifications ou des commentaires
- B. Pour alléger le document
- C. Pour changer la couleur du texte
- D. Pour changer la police

*Explication : Un document « propre » peut cacher d'anciennes versions ou des noms d'auteurs.*

#### Niveau 4 · Expert

**Q231. Pourquoi est-ce une mauvaise idée d'envoyer le mot de passe d'un fichier chiffré par le même canal que le fichier ?**
- A. C'est trop long
- B. C'est obligatoire
- C. Cela ralentit l'envoi
- D. ✅ Une personne qui intercepte le message obtient les deux

*Explication : On envoie le mot de passe par un autre canal (téléphone, messagerie différente).*

**Q232. Que signifie le principe du « besoin d'en connaître » ?**
- A. Tout le monde accède à tout
- B. ✅ Seules les personnes qui en ont besoin pour leur travail accèdent à l'information
- C. Seuls les chefs ont accès aux informations
- D. Tout le monde connaît les secrets

*Explication : Il limite le nombre de personnes exposées en cas de fuite.*

### Sujet 5 · Restaurer ses données

#### Niveau 1 · Facile

**Q233. Pourquoi faut-il tester de temps en temps la restauration d'une sauvegarde ?**
- A. Pour la rendre plus petite
- B. ✅ Pour vérifier qu'elle fonctionne vraiment le jour où on en a besoin
- C. Pour effacer le fichier d'origine
- D. Ce n'est pas utile : une sauvegarde fonctionne toujours

*Explication : Une sauvegarde incomplète ou corrompue ne se découvre souvent qu'au moment de la restaurer.*

**Q234. Que faire en premier si l'on supprime un fichier par erreur ?**
- A. Réinstaller le système
- B. Formater le disque
- C. Éteindre définitivement l'ordinateur
- D. ✅ Vérifier la corbeille ou les versions précédentes

*Explication : La corbeille ou l'historique de versions permettent souvent de récupérer le fichier en quelques secondes.*

#### Niveau 2 · Moyen

**Q235. Après une infection par un virus, quand restaurer des données sauvegardées ?**
- A. ✅ Après avoir supprimé la cause de l'infection, pour ne pas être de nouveau infecté
- B. Tout de suite, sans rien vérifier
- C. Jamais
- D. Avant d'avoir isolé la machine

*Explication : Restaurer sur une machine encore infectée peut chiffrer ou détruire de nouveau les données.*

**Q236. Pourquoi noter où se trouvent les sauvegardes et comment les restaurer ?**
- A. Pour décorer le bureau
- B. Pour oublier la procédure
- C. ✅ Pour agir vite le jour de l'incident, même si la personne habituelle est absente
- D. Ce n'est pas utile

*Explication : Une procédure écrite évite de perdre du temps en cas de panne ou d'attaque.*

#### Niveau 3 · Difficile

**Q237. Qu'est-ce que le RTO (Recovery Time Objective) ?**
- A. La taille de la sauvegarde
- B. Le nombre de pannes par an
- C. ✅ La durée maximale acceptable pour rétablir un service après un incident
- D. La vitesse de la connexion

*Explication : Par exemple : le site doit être de nouveau accessible en moins de 4 heures.*

**Q238. Qu'est-ce que le RPO (Recovery Point Objective) ?**
- A. ✅ La quantité maximale de données que l'on accepte de perdre, exprimée en temps (par exemple 24 h)
- B. Le prix de la sauvegarde
- C. Le pourcentage de disque utilisé
- D. La taille des fichiers

*Explication : Si le RPO est de 24 h, il faut une sauvegarde au moins toutes les 24 h.*

#### Niveau 4 · Expert

**Q239. Pourquoi restaurer d'abord dans un environnement de test avant de remplacer les données en production ?**
- A. Pour que la restauration soit plus rapide
- B. Pour que ce soit moins cher
- C. Pour des raisons légales
- D. ✅ Pour vérifier l'intégrité des données sans risquer d'écraser les données actuelles

*Explication : Cela évite d'aggraver la situation avec une sauvegarde incomplète ou corrompue.*

**Q240. Qu'est-ce qu'un plan de reprise d'activité (PRA) ?**
- A. Un plan de vacances de l'entreprise
- B. ✅ Un ensemble de procédures pour rétablir les services et les données après un incident majeur
- C. Un plan marketing
- D. Un plan d'achat d'antivirus

*Explication : Le PRA précise qui fait quoi, dans quel ordre et en combien de temps.*

## Monde 7 · Courrier électronique

### Sujet 1 · Les messages urgents

#### Niveau 1 · Facile

**Q241. Un e-mail vous demande d'agir « dans les 10 minutes » sinon votre compte sera fermé. Que faites-vous ?**
- A. J'obéis tout de suite pour ne pas perdre mon compte
- B. ✅ Je me méfie : l'urgence est une technique d'arnaque, je vérifie sur le site officiel
- C. Je réponds pour demander plus de temps
- D. Je transfère le message à mes contacts

*Explication : Les escrocs créent la pression pour vous empêcher de réfléchir. Vérifiez par un autre canal, sans cliquer sur le message.*

**Q242. Quelle phrase est typique d'un message d'arnaque ?**
- A. « Merci pour votre message, nous vous répondrons »
- B. « Voici le compte rendu de la réunion d'hier »
- C. « Rappel : votre rendez-vous est demain à 14 h »
- D. ✅ « Votre compte sera bloqué dans 24 h : cliquez ici »

*Explication : Une menace de blocage avec un délai court et un lien à cliquer est un schéma classique.*

#### Niveau 2 · Moyen

**Q243. Qu'est-ce que la « fraude au président » ?**
- A. ✅ Un escroc se fait passer pour un dirigeant afin d'obtenir un virement urgent
- B. Une élection truquée
- C. Un virus qui infecte un ordinateur de direction
- D. Du spam publicitaire

*Explication : Les victimes sont souvent des services comptables, poussés à agir vite et en secret.*

**Q244. Un e-mail de votre « directeur » vous demande d'acheter des cartes cadeaux en urgence. Que faites-vous ?**
- A. J'achète les cartes et j'envoie les codes
- B. Je réponds avec les codes
- C. ✅ Je vérifie par un autre canal (téléphone, en personne) avant toute action
- D. Je transfère le message à d'autres collègues

*Explication : Une demande inhabituelle, urgente et confidentielle doit toujours être vérifiée par un autre canal.*

#### Niveau 3 · Difficile

**Q245. Un message prétend venir des impôts et annonce un remboursement. Que faites-vous ?**
- A. Je clique pour récupérer l'argent
- B. Je réponds avec mes coordonnées bancaires
- C. ✅ Je ne clique pas, et je vais sur le site officiel en tapant moi-même l'adresse
- D. J'appelle le numéro indiqué dans le message

*Explication : L'administration ne demande pas vos coordonnées bancaires par e-mail.*

**Q246. Un fournisseur vous prévient par e-mail que son RIB a changé avant un virement. Quel réflexe ?**
- A. ✅ Confirmer le changement avec un contact connu, par un autre moyen, avant de payer
- B. Faire le virement vers le nouveau RIB
- C. Répondre à l'e-mail pour confirmer
- D. Accepter sans rien dire

*Explication : C'est une fraude très courante : le message peut venir d'une boîte mail piratée ou usurpée.*

#### Niveau 4 · Expert

**Q247. Qu'est-ce qu'une compromission de messagerie professionnelle (BEC) ?**
- A. Une panne du serveur de messagerie
- B. Un virus qui chiffre les fichiers
- C. Du spam publicitaire
- D. ✅ Une fraude où l'attaquant utilise ou usurpe une vraie boîte mail pour obtenir des paiements ou des informations

*Explication : L'attaquant peut observer les échanges avant d'intervenir au meilleur moment pour tromper.*

**Q248. Quels éléments techniques aident à détecter un e-mail usurpé ?**
- A. La taille du message
- B. ✅ Les en-têtes du message et les résultats SPF, DKIM et DMARC
- C. La police utilisée
- D. L'heure d'envoi

*Explication : Ces mécanismes permettent de vérifier que le message vient bien du domaine annoncé.*

### Sujet 2 · Les pièces jointes

#### Niveau 1 · Facile

**Q249. Quelle pièce jointe est la plus risquée ?**
- A. Un PDF attendu, envoyé par un collègue que vous connaissez
- B. ✅ Un fichier .exe, ou un document qui demande d'« activer les macros », reçu d'un inconnu
- C. Un fichier texte (.txt) envoyé par un ami
- D. Une photo envoyée par un membre de votre famille

*Explication : Un exécutable ou des macros activées peuvent lancer un programme malveillant sur votre ordinateur.*

**Q250. Quelle extension de fichier est la plus risquée en pièce jointe ?**
- A. .jpg
- B. .txt
- C. .png
- D. ✅ .exe

*Explication : Un fichier .exe est un programme : il s'exécute sur l'ordinateur au lieu de seulement s'afficher.*

#### Niveau 2 · Moyen

**Q251. Un document Word demande « Activer le contenu » (macros). Que faites-vous ?**
- A. ✅ Je n'active rien si je ne suis pas sûr de l'origine du document
- B. J'active toujours
- C. J'active et j'enregistre le document
- D. J'ignore l'avertissement

*Explication : Les macros peuvent lancer des programmes malveillants. Elles sont désactivées par défaut pour cette raison.*

**Q252. Pourquoi une « facture.pdf.exe » est-elle suspecte ?**
- A. Elle est trop lourde
- B. Elle n'est pas au bon format
- C. ✅ La double extension cache un programme exécutable sous l'apparence d'un document
- D. Elle contient trop d'images

*Explication : Windows peut masquer la dernière extension. Affichez les extensions de fichiers pour les voir.*

#### Niveau 3 · Difficile

**Q253. Une pièce jointe d'un contact connu arrive sans message, avec un nom étrange. Que faites-vous ?**
- A. J'ouvre le fichier tout de suite
- B. Je le transfère à d'autres personnes
- C. ✅ Je le contacte par un autre moyen avant de l'ouvrir
- D. Je l'enregistre sur le bureau

*Explication : Le compte de votre contact est peut-être piraté, et c'est lui qui diffuse le fichier piégé.*

**Q254. À quoi sert l'ouverture d'un fichier dans un « bac à sable » (sandbox) ?**
- A. ✅ L'exécuter dans un environnement isolé pour l'observer sans risquer l'ordinateur
- B. Accélérer l'ouverture
- C. Chiffrer le fichier
- D. Compresser le fichier

*Explication : Si le fichier est malveillant, il reste dans l'environnement isolé.*

#### Niveau 4 · Expert

**Q255. Pourquoi une archive protégée par mot de passe est-elle parfois utilisée par les attaquants ?**
- A. Elle est plus petite
- B. Elle s'ouvre plus vite
- C. Elle est toujours sûre
- D. ✅ Les filtres de sécurité ne peuvent pas analyser son contenu chiffré, le mot de passe est donné dans le message

*Explication : Un fichier chiffré reçu avec son mot de passe dans le même message mérite la méfiance.*

**Q256. Qu'est-ce qu'une macro malveillante ?**
- A. Un raccourci clavier
- B. ✅ Un petit programme intégré à un document Office qui télécharge ou lance un logiciel malveillant
- C. Une police de caractères
- D. Une image

*Explication : L'attaquant demande d'« activer le contenu » pour déclencher la macro.*

### Sujet 3 · Vérifier l'expéditeur

#### Niveau 1 · Facile

**Q257. Que faut-il regarder pour vérifier un expéditeur ?**
- A. Seulement le nom affiché
- B. ✅ L'adresse e-mail complète, pas seulement le nom affiché
- C. Le logo dans le message
- D. La signature en bas du message

*Explication : N'importe qui peut choisir le nom affiché. L'adresse complète révèle souvent l'usurpation.*

**Q258. Un e-mail vient de « support@mabanque-secure.xyz ». Que remarquez-vous ?**
- A. L'adresse est courte
- B. Elle contient le mot « support »
- C. Elle est écrite en minuscules
- D. ✅ Le domaine ne correspond pas au site officiel de la banque

*Explication : Seul le domaine situé après le @ compte. Ici ce n'est pas celui de la banque.*

#### Niveau 2 · Moyen

**Q259. Un e-mail affiche le nom « Service client MaBoutique » mais l'adresse est « promo@x7k2.biz ». Que penser ?**
- A. ✅ Une usurpation est probable : le nom affiché est facile à falsifier
- B. Le message est légitime
- C. Le message est officiel car il a un nom
- D. Il n'y a aucun doute

*Explication : Il faut vérifier l'adresse, pas le nom affiché.*

**Q260. Que vérifier en plus de l'adresse de l'expéditeur ?**
- A. La taille du message
- B. L'heure d'envoi
- C. ✅ La cohérence du message : ton, fautes, demande inhabituelle
- D. La police utilisée

*Explication : Une demande inhabituelle de la part d'un expéditeur connu mérite aussi d'être vérifiée.*

#### Niveau 3 · Difficile

**Q261. Pourquoi répondre à un e-mail suspect peut-il être dangereux ?**
- A. Cela supprime le message
- B. Cela infecte l'ordinateur
- C. ✅ Cela confirme que l'adresse est active et peut engager une conversation avec l'escroc
- D. Cela met à jour le système

*Explication : Il vaut mieux signaler le message comme indésirable ou comme phishing, puis le supprimer.*

**Q262. Que signifie un champ « Répondre à » différent de l'expéditeur ?**
- A. ✅ Les réponses seront envoyées à une autre adresse, ce qui est un signal d'alerte
- B. C'est normal dans tous les cas
- C. Le message est chiffré
- D. Le message est une copie

*Explication : Un escroc peut faire arriver les réponses dans sa propre boîte.*

#### Niveau 4 · Expert

**Q263. À quoi sert SPF ?**
- A. À chiffrer les e-mails
- B. À supprimer les virus
- C. À archiver les messages
- D. ✅ À lister les serveurs autorisés à envoyer des e-mails pour un domaine

*Explication : Un message envoyé par un serveur non autorisé peut être rejeté ou marqué comme suspect.*

**Q264. À quoi sert DKIM ?**
- A. À changer le format des messages
- B. ✅ À signer numériquement les e-mails pour vérifier qu'ils viennent bien du domaine et n'ont pas été modifiés
- C. À supprimer le spam
- D. À chiffrer les pièces jointes

*Explication : La signature DKIM est vérifiée par le serveur de réception à l'aide d'une clé publiée dans le DNS.*

### Sujet 4 · Les comptes piratés

#### Niveau 1 · Facile

**Q265. Un ami vous envoie un message étrange avec un lien. Son compte est peut-être piraté. Que faites-vous ?**
- A. Je clique pour voir de quoi il s'agit
- B. ✅ Je le contacte par un autre moyen (téléphone, en personne) sans cliquer sur le lien
- C. Je réponds au message pour lui demander ce que c'est
- D. Je transfère le lien à d'autres amis pour avoir leur avis

*Explication : Un compte piraté sert à envoyer des liens piégés aux contacts. Il faut prévenir la personne par un canal sûr.*

**Q266. Quel signe peut indiquer que votre messagerie est piratée ?**
- A. Un écran trop lumineux
- B. Une connexion rapide
- C. Un clavier trop sensible
- D. ✅ Des e-mails envoyés que vous n'avez pas écrits

*Explication : Vérifiez aussi les connexions récentes dans les paramètres du compte.*

#### Niveau 2 · Moyen

**Q267. Votre messagerie est piratée. Que faites-vous en premier ?**
- A. ✅ Je change le mot de passe depuis un appareil sûr
- B. Je supprime tous mes e-mails
- C. Je ne fais rien
- D. J'attends quelques jours

*Explication : Activez aussi la double authentification et vérifiez les connexions récentes.*

**Q268. Pourquoi vérifier les règles de redirection automatique après un piratage ?**
- A. Elles ne servent à rien
- B. Elles accélèrent la messagerie
- C. ✅ L'attaquant peut y avoir mis une règle qui lui transmet vos messages
- D. Elles suppriment le spam

*Explication : Même après un changement de mot de passe, une règle de redirection continue à envoyer vos e-mails à l'attaquant.*

#### Niveau 3 · Difficile

**Q269. Où voir les connexions récentes à votre compte ?**
- A. Dans la corbeille
- B. Dans le dossier spam
- C. ✅ Dans les paramètres de sécurité du compte (activité récente, appareils connectés)
- D. Dans la liste des contacts

*Explication : Une connexion depuis un lieu ou un appareil inconnu est un signe de piratage.*

**Q270. Après un piratage, pourquoi prévenir ses contacts ?**
- A. ✅ Pour qu'ils ne cliquent pas sur les messages envoyés depuis votre compte
- B. Parce que c'est obligatoire
- C. Pour leur emprunter de l'argent
- D. Pour les remercier

*Explication : Les contacts font confiance à votre adresse et sont les premières cibles.*

#### Niveau 4 · Expert

**Q271. Un attaquant a eu accès à votre boîte mail pendant des semaines. Quels autres comptes sont menacés ?**
- A. Aucun
- B. Seulement les comptes bancaires
- C. Seulement les comptes de jeux
- D. ✅ Ceux dont la réinitialisation du mot de passe passe par cette adresse

*Explication : Il a pu réinitialiser des mots de passe en recevant les e-mails de récupération.*

**Q272. Que révoquer après un piratage, pour déconnecter l'attaquant même s'il est déjà connecté ?**
- A. La corbeille
- B. ✅ Les sessions et les appareils connectés, ainsi que les accès accordés à des applications tierces
- C. Les contacts
- D. Le fond d'écran

*Explication : Changer le mot de passe ne coupe pas toujours une session déjà ouverte.*

### Sujet 5 · Vérifier un lien

#### Niveau 1 · Facile

**Q273. Laquelle de ces adresses est la plus suspecte pour le site d'une banque ? (adresses fictives)**
- A. https://www.labanque.fr/connexion
- B. ✅ https://www.labanque.fr.connexion-securisee.com/compte
- C. https://www.labanque.fr/aide
- D. https://www.labanque.fr/contact

*Explication : Le vrai site est le nom de domaine situé juste avant le premier « / » : ici « connexion-securisee.com », qui n'a rien à voir avec la banque. Le début « www.labanque.fr » n'est qu'un décor.*

**Q274. Quelle partie d'une adresse indique le vrai site ?**
- A. Le préfixe « https »
- B. Le chemin à la fin de l'adresse
- C. Le mot « www » seulement
- D. ✅ Le nom de domaine, situé juste avant le premier « / »

*Explication : Il faut lire le domaine de droite à gauche : « exemple.fr » est le domaine de « aide.exemple.fr ».*

#### Niveau 2 · Moyen

**Q275. Laquelle de ces adresses appartient bien au site « exemple.fr » ? (adresses fictives)**
- A. ✅ https://aide.exemple.fr/contact
- B. https://exemple.fr.verif-compte.com
- C. https://exemple-fr.connexion-securisee.net
- D. https://www.exemple.fr-connexion.com

*Explication : « aide.exemple.fr » est un sous-domaine de exemple.fr. Dans les autres adresses, le vrai domaine est différent.*

**Q276. Comment analyser un lien douteux sans l'ouvrir ?**
- A. L'ouvrir pour voir
- B. Cliquer dessus très vite
- C. ✅ Le coller dans un outil d'analyse en ligne comme VirusTotal
- D. Le partager avec ses amis

*Explication : Un outil d'analyse regarde la réputation du lien sans que votre navigateur ne s'y connecte.*

#### Niveau 3 · Difficile

**Q277. Que cache une adresse comme « https://exemple.fr@site-pirate.com » ?**
- A. Rien, c'est une adresse normale
- B. Un courriel
- C. ✅ Tout ce qui précède le @ est ignoré : la vraie destination est site-pirate.com
- D. Un sous-domaine d'exemple.fr

*Explication : Le début ressemble à un vrai site, mais le navigateur se connecte à ce qui suit le @.*

**Q278. Pourquoi se méfier d'une adresse contenant « rn » à la place de « m » (par exemple « rnonsite.fr ») ?**
- A. ✅ Les deux ressemblent visuellement et peuvent tromper
- B. Elle est plus courte
- C. Elle est sans importance
- D. Elle est plus rapide

*Explication : Ces ressemblances se remarquent surtout en lisant l'adresse attentivement.*

#### Niveau 4 · Expert

**Q279. Qu'est-ce qu'une attaque homographe (IDN) ?**
- A. Faire une faute de grammaire dans un message
- B. Traduire une page
- C. Changer le mode sombre
- D. ✅ Utiliser des lettres d'un autre alphabet qui ressemblent aux lettres latines pour imiter un domaine

*Explication : Par exemple une lettre « а » cyrillique à la place d'un « a » latin : identique à l'œil, mais différente pour l'ordinateur.*

**Q280. Que fait un navigateur moderne face à un site signalé comme malveillant ?**
- A. Rien du tout
- B. ✅ Il affiche un avertissement pleine page avant l'ouverture du site
- C. Il supprime le site d'Internet
- D. Il formate l'ordinateur

*Explication : Ne contournez pas cet avertissement sauf si vous êtes absolument certain de la sécurité du site.*
