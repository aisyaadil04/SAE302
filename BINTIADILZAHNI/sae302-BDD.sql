USE quiz;

-- Suppression des tables (pour éviter toute confusion)
DROP TABLE IF EXISTS badgeJoueur;
DROP TABLE IF EXISTS resultatExamen;
DROP TABLE IF EXISTS quizValide;
DROP TABLE IF EXISTS joueur;
DROP TABLE IF EXISTS reponse;
DROP TABLE IF EXISTS question;
DROP TABLE IF EXISTS source;
DROP TABLE IF EXISTS sujet;
DROP TABLE IF EXISTS theme;


CREATE TABLE theme (
  idTheme INT AUTO_INCREMENT PRIMARY KEY,
  ordre TINYINT NOT NULL UNIQUE,
  nomTheme VARCHAR(100) NOT NULL UNIQUE
) DEFAULT CHARSET=utf8mb4;


CREATE TABLE sujet (
  idSujet INT AUTO_INCREMENT PRIMARY KEY,
  themeId INT NOT NULL,
  ordre TINYINT NOT NULL,
  nomSujet VARCHAR(100) NOT NULL,
  FOREIGN KEY (themeId) REFERENCES theme(idTheme) ON DELETE CASCADE --supprime automatiquement tous les enregistrements liés dans une table dès que l’enregistrement principal dont ils dépendent est supprimé d’une autre table
) DEFAULT CHARSET=utf8mb4;


CREATE TABLE source (
  idSource INT AUTO_INCREMENT PRIMARY KEY,
  nomSource VARCHAR(100) NOT NULL,
  url VARCHAR(255) NOT NULL UNIQUE
) DEFAULT CHARSET=utf8mb4;


CREATE TABLE question (
  idQuestion INT AUTO_INCREMENT PRIMARY KEY,
  typeQuestion VARCHAR(50) NOT NULL,
  enonce VARCHAR(500) NOT NULL UNIQUE,
  sujetId INT NULL,
  niveau TINYINT NULL CHECK (niveau BETWEEN 1 AND 4),
  explication TEXT NULL,
  sourceId INT NULL,
  FOREIGN KEY (sujetId) REFERENCES sujet(idSujet) ON DELETE SET NULL,
  FOREIGN KEY (sourceId) REFERENCES source(idSource) ON DELETE SET NULL
) DEFAULT CHARSET=utf8mb4;


CREATE TABLE reponse (
  idReponse INT AUTO_INCREMENT PRIMARY KEY,
  questionId INT NOT NULL,
  typeReponse VARCHAR(50) NOT NULL,
  contenu TEXT NOT NULL,
  valide BOOLEAN NOT NULL DEFAULT FALSE,
  FOREIGN KEY (questionId) REFERENCES question(idQuestion) ON DELETE CASCADE
) DEFAULT CHARSET=utf8mb4;


CREATE TABLE joueur (
  idJoueur INT AUTO_INCREMENT PRIMARY KEY,
  identifiant CHAR(32) NOT NULL UNIQUE,
  codeReprise VARCHAR(12) NULL UNIQUE,
  xpTotal INT NOT NULL DEFAULT 0,
  dateDerniereVisite DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) DEFAULT CHARSET=utf8mb4;


CREATE TABLE quizValide (
  joueurId INT NOT NULL,
  sujetId INT NOT NULL,
  niveau TINYINT NOT NULL CHECK (niveau BETWEEN 1 AND 4),
  valide BOOLEAN NOT NULL DEFAULT FALSE,
  meilleurScore TINYINT UNSIGNED NOT NULL DEFAULT 0 CHECK (meilleurScore <= 100),
  PRIMARY KEY (joueurId, sujetId, niveau),
  FOREIGN KEY (joueurId) REFERENCES joueur(idJoueur) ON DELETE CASCADE,
  FOREIGN KEY (sujetId) REFERENCES sujet(idSujet) ON DELETE CASCADE
) DEFAULT CHARSET=utf8mb4;


CREATE TABLE resultatExamen (
  joueurId INT NOT NULL,
  themeId INT NOT NULL,
  examenBlancFait BOOLEAN NOT NULL DEFAULT FALSE,
  meilleurScore TINYINT UNSIGNED NOT NULL DEFAULT 0 CHECK (meilleurScore <= 100),
  etoiles TINYINT NOT NULL DEFAULT 0 CHECK (etoiles BETWEEN 0 AND 3),
  PRIMARY KEY (joueurId, themeId),
  FOREIGN KEY (joueurId) REFERENCES joueur(idJoueur) ON DELETE CASCADE,
  FOREIGN KEY (themeId) REFERENCES theme(idTheme) ON DELETE CASCADE
) DEFAULT CHARSET=utf8mb4;


CREATE TABLE badgeJoueur (
  joueurId INT NOT NULL,
  badge VARCHAR(50) NOT NULL,
  PRIMARY KEY (joueurId, badge),
  FOREIGN KEY (joueurId) REFERENCES joueur(idJoueur) ON DELETE CASCADE
) DEFAULT CHARSET=utf8mb4;


INSERT INTO theme (ordre, nomTheme) VALUES
(1, 'Architecture d''Internet'),
(2, 'Cyberattaques'),
(3, 'Mots de passe'),
(4, 'Sécurité du matériel'),
(5, 'Sécurité en ligne'),
(6, 'Sécurité des données'),
(7, 'Courrier électronique');
