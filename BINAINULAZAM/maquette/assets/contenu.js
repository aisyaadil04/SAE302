'use strict';
// Chaque monde correspond à une entrée de topics, dans le même ordre.
const worlds = [
  {
    name: 'Architecture d’Internet',
    icon: 'globe',
    color: '#6FA8B8',
    desc: 'Découvre comment les réseaux nous connectent.',
    art: 'globe',
  },
  {
    name: 'Cyberattaques',
    icon: 'shieldalert',
    color: '#D9825B',
    desc: 'Reconnais les menaces et adopte les bons réflexes.',
    art: 'bug',
  },
  {
    name: 'Mots de passe',
    icon: 'key',
    color: '#9A8CC9',
    desc: 'Apprends à créer des mots de passe solides et à protéger tes comptes.',
    art: 'key',
  },
  {
    name: 'Sécurité du matériel',
    icon: 'monitor',
    color: '#6B7FB8',
    desc: 'Protège tes appareils au quotidien.',
    art: 'laptop',
  },
  {
    name: 'Sécurité en ligne',
    icon: 'web',
    color: '#8CA060',
    desc: 'Navigue sur le Web en toute confiance.',
    art: 'browser',
  },
  {
    name: 'Sécurité des données',
    icon: 'database',
    color: '#C98AA6',
    desc: 'Prends soin de tes informations personnelles.',
    art: 'database',
  },
  {
    name: 'Courrier électronique',
    icon: 'mail',
    color: '#E0B44D',
    desc: 'Déjoue les pièges cachés dans tes messages.',
    art: 'mail',
  },
].map((world, index) => ({
  ...world,
  id: index,
  code: 'M0' + (index + 1),
  l: mix(world.color, 0.78, 255),
  d: mix(world.color, 0.3, 0),
}));

// Dans chaque question, correct est la position de la bonne réponse : 0 pour la première.
const topics = [
  // Monde 1 — Architecture d’Internet
  [
    {
      name: 'Les protocoles',
      icon: 'book',
      questions: [
        {
          enonce: 'Comment les appareils échangent-ils sur Internet ?',
          answers: [
            'Grâce à des protocoles de communication',
            'Uniquement par Bluetooth',
            'Sans aucune adresse',
            'Par le câble électrique uniquement',
          ],
          correct: 0,
          explanation: 'Les protocoles définissent les règles d’échange entre appareils.',
        },
        {
          enonce: 'Pourquoi deux appareils doivent-ils suivre les mêmes règles d’échange ?',
          answers: [
            'Pour comprendre les messages reçus',
            'Pour avoir le même écran',
            'Pour utiliser le même clavier',
          ],
          correct: 0,
          explanation: 'Un protocole commun permet aux appareils de comprendre leurs échanges.',
        },
      ],
    },
    {
      name: 'Le DNS',
      icon: 'shield',
      questions: [
        {
          enonce: 'Quel service traduit un nom de domaine en adresse IP ?',
          answers: ['Le DNS', 'Le clavier', 'Le gestionnaire de mots de passe', 'La corbeille'],
          correct: 0,
          explanation: 'Le DNS associe les noms de domaine aux adresses IP.',
        },
        {
          enonce: 'Tu saisis un nom de site. Quel service aide à trouver son adresse réseau ?',
          answers: ['Le DNS', 'Le traitement de texte', 'La corbeille'],
          correct: 0,
          explanation:
            'Le DNS traduit le nom demandé en une adresse IP utilisable sur le réseau.',
        },
      ],
    },
    {
      name: 'Les routeurs',
      icon: 'key',
      questions: [
        {
          enonce: 'À quoi sert un routeur ?',
          answers: [
            'À stocker les mots de passe',
            'À acheminer des paquets entre réseaux',
            'À créer des photos',
            'À bloquer tout Internet',
          ],
          correct: 1,
          explanation: 'Un routeur dirige les paquets vers leur destination.',
        },
        {
          enonce: 'Quel équipement relie habituellement le réseau de la maison à Internet ?',
          answers: ['Une imprimante', 'Le routeur de la box', 'Un écran'],
          correct: 1,
          explanation:
            'Le routeur de la box fait circuler les données entre le réseau local et Internet.',
        },
      ],
    },
    {
      name: 'Les adresses IP',
      icon: 'target',
      questions: [
        {
          enonce: 'À quoi sert une adresse IP ?',
          answers: [
            'À identifier un appareil sur un réseau',
            'À remplacer un mot de passe',
            'À supprimer un virus',
            'À stocker une photo',
          ],
          correct: 0,
          explanation:
            'Une adresse IP permet de désigner une interface réseau pour acheminer les échanges.',
        },
        {
          enonce:
            'Deux appareils d’un même réseau doivent-ils avoir la même adresse IP au même moment ?',
          answers: ['Oui, toujours', 'Non, cela peut créer un conflit', 'Seulement le soir'],
          correct: 1,
          explanation:
            'Une adresse IP doit identifier sans ambiguïté une interface dans le réseau concerné.',
        },
      ],
    },
    {
      name: 'Les paquets',
      icon: 'flag',
      questions: [
        {
          enonce: 'Un paquet réseau correspond à…',
          answers: [
            'Un antivirus',
            'Une portion de données transmise',
            'Une application de dessin',
            'Une sauvegarde papier',
          ],
          correct: 1,
          explanation:
            'Les données sont découpées en paquets pour être transportées sur les réseaux.',
        },
        {
          enonce: 'Pourquoi découper un gros fichier en paquets ?',
          answers: [
            'Pour le rendre secret',
            'Pour faciliter son transport sur le réseau',
            'Pour supprimer son contenu',
          ],
          correct: 1,
          explanation:
            'Les échanges réseau transportent les données en portions appelées paquets.',
        },
      ],
    },
  ],
  // Monde 2 — Cyberattaques
  [
    {
      name: 'Le phishing',
      icon: 'book',
      questions: [
        {
          enonce: 'Qu’est-ce qu’une attaque par phishing ?',
          answers: [
            'Une méthode de sauvegarde',
            'Une mise à jour',
            'Une usurpation d’identité pour voler des informations',
            'Un protocole de routage',
          ],
          correct: 2,
          explanation:
            'Le phishing utilise un message trompeur pour obtenir des informations ou provoquer une action.',
        },
        {
          enonce: 'Un courriel imite ta banque et demande ton code. Quel réflexe adopter ?',
          answers: [
            'Répondre avec le code',
            'Ouvrir le service par son canal habituel',
            'Transférer le code à un ami',
          ],
          correct: 1,
          explanation:
            'Rejoins le service par son adresse ou son application habituelle pour vérifier la demande.',
        },
      ],
    },
    {
      name: 'Les rançongiciels',
      icon: 'shield',
      questions: [
        {
          enonce: 'Que fait un rançongiciel ?',
          answers: [
            'Il accélère le réseau',
            'Il chiffre des fichiers et réclame une rançon',
            'Il nettoie le clavier',
            'Il crée une sauvegarde',
          ],
          correct: 1,
          explanation:
            'Un rançongiciel peut rendre les fichiers inaccessibles. Des sauvegardes isolées facilitent la récupération.',
        },
        {
          enonce: 'Quelle précaution aide à récupérer des fichiers après un rançongiciel ?',
          answers: [
            'Une sauvegarde séparée et testée',
            'Un écran plus grand',
            'Un dossier nommé sauvegarde sur le même disque',
          ],
          correct: 0,
          explanation:
            'Une copie séparée et récupérable peut aider à restaurer les données touchées.',
        },
      ],
    },
    {
      name: 'Les faux appels',
      icon: 'key',
      questions: [
        {
          enonce: 'Un appel te demande un code de connexion. Que fais-tu ?',
          answers: [
            'Je le partage',
            'Je publie le code',
            'Je raccroche et contacte le service par un canal officiel',
            'Je désactive ma protection',
          ],
          correct: 2,
          explanation:
            'Ne transmets jamais un code de connexion à un interlocuteur non vérifié.',
        },
        {
          enonce:
            'Un prétendu technicien te demande ton mot de passe par téléphone. Que faire ?',
          answers: [
            'Le donner',
            'Refuser et vérifier par un numéro officiel',
            'Le lui envoyer par SMS',
          ],
          correct: 1,
          explanation:
            'Un interlocuteur peut usurper une identité. Vérifie sa demande sans transmettre tes secrets.',
        },
      ],
    },
    {
      name: 'Les offres pièges',
      icon: 'target',
      questions: [
        {
          enonce: 'Un site promet un cadeau contre tes coordonnées bancaires. Que faire ?',
          answers: [
            'Remplir vite le formulaire',
            'Vérifier l’offre par une source indépendante',
            'Envoyer aussi son code',
            'Partager son compte',
          ],
          correct: 1,
          explanation:
            'Une promesse inhabituelle peut servir à te pousser à divulguer des informations.',
        },
        {
          enonce:
            'Une offre promet un gain énorme mais exige un paiement immédiat. Quel indice doit alerter ?',
          answers: [
            'La couleur du site',
            'La promesse et la pression pour agir vite',
            'Le fait d’avoir un navigateur',
          ],
          correct: 1,
          explanation:
            'Une promesse trop avantageuse et une urgence artificielle peuvent signaler une arnaque.',
        },
      ],
    },
    {
      name: 'Réagir à une attaque',
      icon: 'flag',
      questions: [
        {
          enonce: 'Que faire si tu suspectes une attaque sur un poste de travail ?',
          answers: [
            'Cacher le problème',
            'Supprimer tous les fichiers',
            'Prévenir le service informatique',
            'Partager les accès',
          ],
          correct: 2,
          explanation:
            'Signaler rapidement un incident aide les responsables à limiter ses conséquences.',
        },
        {
          enonce:
            'Après un incident professionnel, que faut-il transmettre au service informatique ?',
          answers: [
            'Les faits observés et l’heure approximative',
            'Ton mot de passe',
            'Une accusation non vérifiée',
          ],
          correct: 0,
          explanation: 'Des observations précises aident à comprendre et traiter l’incident.',
        },
      ],
    },
  ],
  // Monde 3 — Mots de passe
  [
    {
      name: 'Une phrase solide',
      icon: 'book',
      questions: [
        {
          enonce: 'Quel mot de passe est le plus sécurisé ?',
          answers: [
            '123456',
            'password2026',
            'Une phrase de passe longue et unique',
            'azerty123',
          ],
          correct: 2,
          explanation:
            'Une phrase de passe longue et unique est plus difficile à deviner et limite les risques liés à la réutilisation des mots de passe.',
        },
        {
          enonce: 'Quelle caractéristique renforce une phrase de passe ?',
          answers: [
            'La longueur et un choix difficile à deviner',
            'Le prénom de son propriétaire',
            'La suite 123 à la fin',
          ],
          correct: 0,
          explanation:
            'Une phrase longue, unique et difficile à deviner est préférable à des informations prévisibles.',
        },
      ],
    },
    {
      name: 'Un compte, un mot de passe',
      icon: 'shield',
      questions: [
        {
          enonce: 'Pourquoi utiliser un mot de passe différent pour chaque compte ?',
          answers: [
            'Pour ralentir le navigateur',
            'Pour limiter les conséquences d’une fuite',
            'Pour recevoir moins de messages',
            'Pour partager ses accès',
          ],
          correct: 1,
          explanation:
            'Si un service est compromis, un mot de passe unique protège tes autres comptes.',
        },
        {
          enonce:
            'Le mot de passe d’un site a fuité. Pourquoi les autres comptes sont-ils mieux protégés avec des codes différents ?',
          answers: [
            'La fuite ne donne pas leur mot de passe',
            'Ils n’ont plus besoin de mises à jour',
            'Ils deviennent invisibles',
          ],
          correct: 0,
          explanation:
            'Un mot de passe unique empêche de réutiliser automatiquement ce secret sur les autres comptes.',
        },
      ],
    },
    {
      name: 'Le coffre-fort',
      icon: 'key',
      questions: [
        {
          enonce: 'À quoi sert un gestionnaire de mots de passe ?',
          answers: [
            'À publier tes codes',
            'À supprimer tes comptes',
            'À créer et conserver des mots de passe uniques',
            'À éviter toute mise à jour',
          ],
          correct: 2,
          explanation:
            'Il aide à générer et stocker des mots de passe différents dans un coffre protégé.',
        },
        {
          enonce: 'Comment protéger son gestionnaire de mots de passe ?',
          answers: [
            'Avec un secret principal solide et une protection supplémentaire si disponible',
            'En partageant le coffre',
            'En publiant la clé de récupération',
          ],
          correct: 0,
          explanation:
            'Le secret principal et les protections supplémentaires sécurisent l’accès au coffre.',
        },
      ],
    },
    {
      name: 'La double authentification',
      icon: 'target',
      questions: [
        {
          enonce: 'À quoi sert la double authentification ?',
          answers: [
            'À ajouter une vérification pour se connecter',
            'À réutiliser un mot de passe',
            'À supprimer tous les codes',
            'À rendre ses données publiques',
          ],
          correct: 0,
          explanation:
            'Un deuxième facteur rend plus difficile une connexion avec un seul mot de passe volé.',
        },
        {
          enonce:
            'Tu reçois une demande de validation de connexion que tu n’as pas lancée. Que faire ?',
          answers: [
            'L’accepter',
            'La refuser et vérifier ton compte',
            'La transmettre à tout le monde',
          ],
          correct: 1,
          explanation:
            'Une demande inattendue peut venir d’une tentative d’accès non autorisée.',
        },
      ],
    },
    {
      name: 'Récupérer son compte',
      icon: 'flag',
      questions: [
        {
          enonce: 'Où conserver ses codes de récupération ?',
          answers: [
            'Sur un profil public',
            'Dans un endroit protégé et accessible en cas de besoin',
            'Dans un message collectif',
            'Dans le nom du compte',
          ],
          correct: 1,
          explanation:
            'Les codes de récupération doivent rester confidentiels et disponibles si le second facteur est perdu.',
        },
        {
          enonce:
            'Pourquoi conserver des codes de récupération avant de perdre son téléphone ?',
          answers: [
            'Pour récupérer l’accès au compte si nécessaire',
            'Pour publier ses accès',
            'Pour éviter tout mot de passe',
          ],
          correct: 0,
          explanation:
            'Les codes de secours peuvent permettre de retrouver l’accès si le second facteur est indisponible.',
        },
      ],
    },
  ],
  // Monde 4 — Sécurité du matériel
  [
    {
      name: 'Verrouiller son ordinateur',
      icon: 'book',
      questions: [
        {
          enonce: 'Que faire avant de quitter son ordinateur ?',
          answers: [
            'Laisser sa session ouverte',
            'Verrouiller sa session',
            'Éteindre seulement l’écran',
            'Partager son code',
          ],
          correct: 1,
          explanation: 'Verrouiller la session empêche un accès immédiat à tes données.',
        },
        {
          enonce: 'Fermer seulement une fenêtre empêche-t-il d’utiliser ta session ?',
          answers: [
            'Oui',
            'Non, il faut verrouiller la session',
            'Seulement sur un grand écran',
          ],
          correct: 1,
          explanation:
            'Une session laissée ouverte reste accessible. Le verrouillage demande une nouvelle vérification.',
        },
      ],
    },
    {
      name: 'Les mises à jour',
      icon: 'shield',
      questions: [
        {
          enonce: 'Pourquoi installer les mises à jour ?',
          answers: [
            'Pour corriger notamment des failles de sécurité',
            'Pour partager ses fichiers',
            'Pour désactiver le réseau',
            'Pour supprimer ses sauvegardes',
          ],
          correct: 0,
          explanation: 'Les mises à jour corrigent des bugs et des vulnérabilités.',
        },
        {
          enonce: 'Une mise à jour corrige une faille connue. Que faire ?',
          answers: [
            'La repousser indéfiniment',
            'L’installer via le mécanisme officiel',
            'Télécharger un correctif reçu au hasard',
          ],
          correct: 1,
          explanation:
            'Les mises à jour officielles réduisent l’exposition aux failles connues.',
        },
      ],
    },
    {
      name: 'Les clés USB',
      icon: 'key',
      questions: [
        {
          enonce: 'Tu trouves une clé USB inconnue. Que fais-tu ?',
          answers: [
            'Je la branche',
            'Je la confie au service compétent sans la brancher',
            'Je l’essaie partout',
            'Je la partage',
          ],
          correct: 1,
          explanation: 'Un support inconnu peut contenir des fichiers malveillants.',
        },
        {
          enonce:
            'Une clé USB inconnue porte le logo de ton entreprise. Est-elle forcément sûre ?',
          answers: ['Oui', 'Non, son origine doit être vérifiée', 'Oui si elle est neuve'],
          correct: 1,
          explanation: 'Un logo ne garantit pas l’origine ou l’innocuité d’un support.',
        },
      ],
    },
    {
      name: 'Protéger son téléphone',
      icon: 'target',
      questions: [
        {
          enonce: 'Comment protéger l’accès à un téléphone ?',
          answers: [
            'Sans verrouillage',
            'Avec un code robuste et un verrouillage automatique',
            'Avec un fond d’écran',
            'En désactivant les mises à jour',
          ],
          correct: 1,
          explanation: 'Le verrouillage aide à protéger l’accès aux données en cas de perte.',
        },
        {
          enonce: 'Pourquoi activer le verrouillage automatique du téléphone ?',
          answers: [
            'Pour limiter les accès quand il reste sans surveillance',
            'Pour doubler sa batterie',
            'Pour publier ses photos',
          ],
          correct: 0,
          explanation:
            'Le verrouillage automatique réduit le temps pendant lequel un appareil reste accessible.',
        },
      ],
    },
    {
      name: 'Installer un logiciel',
      icon: 'flag',
      questions: [
        {
          enonce: 'D’où télécharger un logiciel ?',
          answers: [
            'D’une publicité inconnue',
            'D’une pièce jointe inattendue',
            'Du site officiel ou d’une source reconnue',
            'D’un lien reçu au hasard',
          ],
          correct: 2,
          explanation:
            'Une source reconnue réduit le risque de télécharger une copie modifiée.',
        },
        {
          enonce: 'Un faux bouton Télécharger apparaît dans une publicité. Que privilégier ?',
          answers: [
            'Le bouton le plus gros',
            'Le lien de téléchargement du site officiel',
            'Tous les boutons',
          ],
          correct: 1,
          explanation:
            'Les publicités peuvent imiter les liens de téléchargement. Vérifie la source choisie.',
        },
      ],
    },
  ],
  // Monde 5 — Sécurité en ligne
  [
    {
      name: 'Les liens suspects',
      icon: 'book',
      questions: [
        {
          enonce: 'Que faut-il faire avant de cliquer sur un lien suspect ?',
          answers: [
            'Cliquer immédiatement',
            'Vérifier l’expéditeur et l’adresse du lien',
            'Désactiver l’antivirus',
            'Partager le lien',
          ],
          correct: 1,
          explanation:
            'Vérifie le domaine et le contexte. En cas de doute, ouvre le site par son adresse habituelle.',
        },
        {
          enonce: 'Tu doutes d’un lien vers un service connu. Comment y accéder ?',
          answers: [
            'En ouvrant son application ou son adresse habituelle',
            'En cliquant plusieurs fois',
            'En désactivant la protection du navigateur',
          ],
          correct: 0,
          explanation: 'Utiliser un accès connu permet d’éviter le lien suspect.',
        },
      ],
    },
    {
      name: 'Comprendre HTTPS',
      icon: 'shield',
      questions: [
        {
          enonce: 'Le cadenas HTTPS garantit-il qu’un site est honnête ?',
          answers: [
            'Oui, toujours',
            'Non, il indique une connexion chiffrée',
            'Il garantit une livraison',
            'Il supprime les virus',
          ],
          correct: 1,
          explanation:
            'Un site frauduleux peut aussi utiliser HTTPS. Vérifie toujours son identité.',
        },
        {
          enonce: 'Que protège principalement HTTPS ?',
          answers: [
            'Le transport des données entre le navigateur et le site',
            'La véracité de tout le contenu',
            'La livraison des achats',
          ],
          correct: 0,
          explanation:
            'HTTPS chiffre la connexion et ne garantit pas à lui seul que le site est honnête.',
        },
      ],
    },
    {
      name: 'Les extensions',
      icon: 'key',
      questions: [
        {
          enonce: 'Une extension demande beaucoup d’autorisations. Que faire ?',
          answers: [
            'Tout accepter',
            'Évaluer sa source et les autorisations nécessaires',
            'Désactiver les mises à jour',
            'Partager ses codes',
          ],
          correct: 1,
          explanation:
            'N’accorde que les permissions utiles et privilégie des sources fiables.',
        },
        {
          enonce: 'Une extension inutilisée possède de nombreux accès. Que faire ?',
          answers: [
            'La conserver pour toujours',
            'La supprimer si elle n’est plus utile',
            'Lui ajouter des permissions',
          ],
          correct: 1,
          explanation:
            'Retirer les extensions inutiles limite les accès et la surface exposée.',
        },
      ],
    },
    {
      name: 'Les permissions',
      icon: 'target',
      questions: [
        {
          enonce: 'Un site demande une permission inutile. Que faire ?',
          answers: [
            'Refuser cette permission',
            'Tout autoriser',
            'Donner son mot de passe',
            'Désactiver le navigateur',
          ],
          correct: 0,
          explanation:
            'Limiter les permissions réduit les accès inutiles à tes informations et appareils.',
        },
        {
          enonce:
            'Un site de recettes demande l’accès à ton microphone sans raison. Que choisir ?',
          answers: ['Refuser', 'Autoriser systématiquement', 'Partager un mot de passe'],
          correct: 0,
          explanation:
            'Une permission doit correspondre à une fonctionnalité utile et souhaitée.',
        },
      ],
    },
    {
      name: 'Les appareils partagés',
      icon: 'flag',
      questions: [
        {
          enonce: 'Sur un ordinateur partagé, comment terminer sa visite ?',
          answers: [
            'Fermer seulement un onglet',
            'Se déconnecter de ses comptes',
            'Enregistrer ses codes',
            'Laisser sa session ouverte',
          ],
          correct: 1,
          explanation:
            'Se déconnecter réduit le risque que la personne suivante accède à tes comptes.',
        },
        {
          enonce: 'Faut-il enregistrer son mot de passe sur un ordinateur public ?',
          answers: ['Oui', 'Non', 'Seulement si le clavier est neuf'],
          correct: 1,
          explanation:
            'Un ordinateur public peut être utilisé par d’autres personnes. Évite d’y conserver tes accès.',
        },
      ],
    },
  ],
  // Monde 6 — Sécurité des données
  [
    {
      name: 'Sauvegarder ses fichiers',
      icon: 'book',
      questions: [
        {
          enonce: 'Quelle pratique protège tes fichiers contre une perte ?',
          answers: [
            'Une sauvegarde régulière et séparée',
            'Un seul exemplaire',
            'Un mot de passe public',
            'Une corbeille vide',
          ],
          correct: 0,
          explanation:
            'Une sauvegarde distincte permet de récupérer les fichiers après un incident.',
        },
        {
          enonce: 'Une copie sur le même disque suffit-elle contre une panne de ce disque ?',
          answers: [
            'Oui',
            'Non, une copie sur un autre support est nécessaire',
            'Oui si son nom est différent',
          ],
          correct: 1,
          explanation:
            'Une panne du disque peut affecter à la fois l’original et sa copie locale.',
        },
      ],
    },
    {
      name: 'Sa vie privée',
      icon: 'shield',
      questions: [
        {
          enonce: 'Que partager publiquement sur un profil ?',
          answers: [
            'Son mot de passe',
            'Son adresse complète',
            'Seulement les informations nécessaires',
            'Ses codes de récupération',
          ],
          correct: 2,
          explanation:
            'Limiter les informations publiées réduit l’exposition de tes données personnelles.',
        },
        {
          enonce: 'Avant de publier une photo, que vérifier ?',
          answers: [
            'Les informations personnelles visibles',
            'Seulement la luminosité',
            'La marque de l’écran',
          ],
          correct: 0,
          explanation:
            'Une photo peut révéler une adresse, des documents ou d’autres données personnelles.',
        },
      ],
    },
    {
      name: 'Le chiffrement',
      icon: 'key',
      questions: [
        {
          enonce: 'Pourquoi chiffrer un support contenant des données sensibles ?',
          answers: [
            'Pour protéger leur lecture sans la clé',
            'Pour doubler sa capacité',
            'Pour le rendre incassable',
            'Pour le publier',
          ],
          correct: 0,
          explanation:
            'Le chiffrement protège la confidentialité des données si le support est perdu.',
        },
        {
          enonce: 'Un disque chiffré est perdu. Pourquoi la clé doit-elle rester séparée ?',
          answers: [
            'Pour empêcher la lecture des données par celui qui trouve le disque',
            'Pour augmenter la capacité',
            'Pour rendre le disque plus léger',
          ],
          correct: 0,
          explanation:
            'Le chiffrement protège les données si la clé de déchiffrement n’est pas accessible avec le support.',
        },
      ],
    },
    {
      name: 'Partager un document',
      icon: 'target',
      questions: [
        {
          enonce: 'Avant de partager un document, que vérifier ?',
          answers: [
            'Seulement sa couleur',
            'Les destinataires et les droits d’accès',
            'Le fond d’écran',
            'La taille du clavier',
          ],
          correct: 1,
          explanation:
            'Vérifier les autorisations évite de rendre des informations accessibles à trop de personnes.',
        },
        {
          enonce:
            'Tu veux partager un document avec une seule personne. Quel réglage choisir ?',
          answers: [
            'Accès limité au destinataire prévu',
            'Accès public',
            'Modification pour toute personne ayant le lien',
          ],
          correct: 0,
          explanation:
            'Restreindre l’accès évite de diffuser le document plus largement que prévu.',
        },
      ],
    },
    {
      name: 'Restaurer ses données',
      icon: 'flag',
      questions: [
        {
          enonce: 'Comment vérifier qu’une sauvegarde est utile ?',
          answers: [
            'Ne jamais y toucher',
            'La rendre publique',
            'Tester la restauration de fichiers',
            'La renommer seulement',
          ],
          correct: 2,
          explanation:
            'Tester la restauration permet de vérifier que les fichiers sauvegardés peuvent être récupérés.',
        },
        {
          enonce: 'Après une restauration de test, que vérifier ?',
          answers: [
            'Que les fichiers récupérés s’ouvrent correctement',
            'Uniquement le nom du dossier',
            'Seulement le fond d’écran',
          ],
          correct: 0,
          explanation:
            'Le test doit confirmer que les données utiles peuvent réellement être récupérées.',
        },
      ],
    },
  ],
  // Monde 7 — Courrier électronique
  [
    {
      name: 'Les messages urgents',
      icon: 'book',
      questions: [
        {
          enonce: 'Un courriel urgent demande tes identifiants. Que fais-tu ?',
          answers: [
            'Je réponds vite',
            'Je vérifie par un canal officiel indépendant',
            'Je transfère mon mot de passe',
            'Je télécharge tout',
          ],
          correct: 1,
          explanation: 'La pression et l’urgence sont des signes fréquents de manipulation.',
        },
        {
          enonce: 'Un message menace de fermer ton compte dans dix minutes. Que faire ?',
          answers: [
            'Agir sans vérifier',
            'Vérifier depuis le service officiel',
            'Envoyer tous tes codes',
          ],
          correct: 1,
          explanation:
            'L’urgence vise souvent à empêcher la réflexion. Vérifie directement auprès du service.',
        },
      ],
    },
    {
      name: 'Les pièces jointes',
      icon: 'shield',
      questions: [
        {
          enonce: 'Une pièce jointe inattendue semble étrange. Que faire ?',
          answers: [
            'L’ouvrir pour voir',
            'La renommer',
            'Vérifier auprès de l’expéditeur par un autre canal',
            'Désactiver les protections',
          ],
          correct: 2,
          explanation:
            'Vérifier la demande avant ouverture réduit le risque d’exécuter un fichier malveillant.',
        },
        {
          enonce: 'Tu attends une facture, mais la pièce jointe est inhabituelle. Que faire ?',
          answers: [
            'L’ouvrir forcément',
            'Confirmer l’envoi par un autre canal',
            'Désactiver les protections',
          ],
          correct: 1,
          explanation:
            'Même une demande plausible mérite une vérification quand le fichier semble suspect.',
        },
      ],
    },
    {
      name: 'Vérifier l’expéditeur',
      icon: 'key',
      questions: [
        {
          enonce: 'Pourquoi vérifier l’adresse complète d’un expéditeur ?',
          answers: [
            'Le nom affiché peut être usurpé',
            'Elle indique toujours son âge',
            'Elle garantit la vérité',
            'Elle remplace une sauvegarde',
          ],
          correct: 0,
          explanation: 'Un nom familier peut masquer une adresse frauduleuse.',
        },
        {
          enonce: 'Le nom affiché est celui d’un collègue. Est-ce une preuve suffisante ?',
          answers: ['Oui', 'Non, le nom peut être imité', 'Oui s’il y a une photo'],
          correct: 1,
          explanation:
            'Le nom affiché peut être falsifié. L’adresse et le contexte doivent aussi être vérifiés.',
        },
      ],
    },
    {
      name: 'Les comptes piratés',
      icon: 'target',
      questions: [
        {
          enonce: 'Un message vient d’un proche mais demande de l’argent. Que faire ?',
          answers: [
            'Payer immédiatement',
            'L’appeler sur son numéro habituel pour vérifier',
            'Envoyer ses codes',
            'Répondre avec sa carte bancaire',
          ],
          correct: 1,
          explanation:
            'Un compte peut être compromis. Vérifier par un autre canal permet de confirmer la demande.',
        },
        {
          enonce:
            'Un ami t’envoie une demande d’argent inhabituelle. Quel canal choisir pour vérifier ?',
          answers: [
            'Un appel sur son numéro déjà connu',
            'Le lien du message',
            'Le numéro inconnu ajouté au message',
          ],
          correct: 0,
          explanation:
            'Un canal indépendant et déjà connu permet de vérifier l’identité de la personne.',
        },
      ],
    },
    {
      name: 'Vérifier un lien',
      icon: 'flag',
      questions: [
        {
          enonce: 'Un lien affiche une adresse connue. Est-ce suffisant ?',
          answers: [
            'Oui, le texte garantit sa destination',
            'Non, il faut vérifier la destination réelle',
            'Oui, si le message est urgent',
            'Oui, avec un logo',
          ],
          correct: 1,
          explanation:
            'Le texte affiché peut différer de l’adresse réellement ouverte par le lien.',
        },
        {
          enonce: 'Le texte d’un lien et sa destination sont différents. Que faire ?',
          answers: [
            'Vérifier la destination avant toute ouverture',
            'Faire confiance au texte',
            'Entrer ses identifiants immédiatement',
          ],
          correct: 0,
          explanation:
            'La destination réelle du lien est plus informative que son libellé affiché.',
        },
      ],
    },
  ],
];
