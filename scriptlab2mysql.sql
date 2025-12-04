CREATE DATABASE bibliotheque
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE bibliotheque;
CREATE TABLE auteur (
  id   INT AUTO_INCREMENT PRIMARY KEY,
  nom  VARCHAR(100) NOT NULL
)ENGINE=InnoDB;
CREATE TABLE ouvrage (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  titre       VARCHAR(200) NOT NULL,
  disponible  BOOLEAN NOT NULL DEFAULT TRUE,
  auteur_id   INT NOT NULL,
  CONSTRAINT fk_ouvrage_auteur
    FOREIGN KEY (auteur_id)
    REFERENCES auteur(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;
CREATE TABLE abonne (
  id    INT AUTO_INCREMENT PRIMARY KEY,
  nom   VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE emprunt (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  ouvrage_id  INT NOT NULL,
  abonne_id   INT NOT NULL,
  date_debut  DATE NOT NULL ,
  date_fin    DATE,
  CONSTRAINT fk_emprunt_ouvrage
    FOREIGN KEY (ouvrage_id)
    REFERENCES ouvrage(id)
    ON DELETE RESTRICT,
  CONSTRAINT fk_emprunt_abonne
    FOREIGN KEY (abonne_id)
    REFERENCES abonne(id)
    ON DELETE CASCADE,
  CONSTRAINT ck_date_emprunt
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
) ENGINE=InnoDB;
ALTER TABLE ouvrage ADD INDEX (disponible);
ALTER TABLE emprunt ADD INDEX (date_fin);
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut)
VALUES (1, 176, '2025-12-01');
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut, date_fin)
VALUES (1, 17, '2025-12-02', '2025-01-01');

INSERT INTO auteur (nom) VALUES ('Jules Verne');
INSERT INTO ouvrage (titre, disponible, auteur_id)
VALUES ('Voyage au centre de la Terre', TRUE, 1);
DELETE FROM auteur WHERE id = 1;
SELECT * FROM ouvrage WHERE auteur_id = 1;
