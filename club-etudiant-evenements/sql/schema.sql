CREATE DATABASE IF NOT EXISTS club_etudiant
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE club_etudiant;

CREATE TABLE categorie (
    id_categorie INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(80) NOT NULL,
    CONSTRAINT uq_categorie_nom UNIQUE (nom)
) ENGINE = InnoDB;

CREATE TABLE membre (
    id_membre INT AUTO_INCREMENT PRIMARY KEY,
    prenom VARCHAR(80) NOT NULL,
    nom VARCHAR(80) NOT NULL,
    courriel VARCHAR(160) NOT NULL,
    CONSTRAINT uq_membre_courriel UNIQUE (courriel)
) ENGINE = InnoDB;

CREATE TABLE evenement (
    id_evenement INT AUTO_INCREMENT PRIMARY KEY,
    id_categorie INT NOT NULL,
    titre VARCHAR(150) NOT NULL,
    description VARCHAR(1000) NOT NULL,
    lieu VARCHAR(150) NOT NULL,
    date_debut DATETIME NOT NULL,
    capacite INT NOT NULL,
    CONSTRAINT ck_evenement_capacite CHECK (capacite > 0),
    CONSTRAINT fk_evenement_categorie
        FOREIGN KEY (id_categorie) REFERENCES categorie (id_categorie)
        ON DELETE RESTRICT
) ENGINE = InnoDB;

CREATE TABLE inscription (
    id_inscription INT AUTO_INCREMENT PRIMARY KEY,
    id_membre INT NOT NULL,
    id_evenement INT NOT NULL,
    date_inscription DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_inscription_membre_evenement
        UNIQUE (id_membre, id_evenement),
    CONSTRAINT fk_inscription_membre
        FOREIGN KEY (id_membre) REFERENCES membre (id_membre)
        ON DELETE RESTRICT,
    CONSTRAINT fk_inscription_evenement
        FOREIGN KEY (id_evenement) REFERENCES evenement (id_evenement)
        ON DELETE RESTRICT
) ENGINE = InnoDB;

CREATE TABLE compte (
    id_compte INT AUTO_INCREMENT PRIMARY KEY,
    identifiant VARCHAR(80) NOT NULL,
    role_compte ENUM('ADMIN', 'MEMBRE') NOT NULL,
    id_membre INT NULL,
    sel_mot_de_passe BINARY(16) NOT NULL,
    empreinte_mot_de_passe BINARY(32) NOT NULL,
    iterations_mot_de_passe INT NOT NULL,
    CONSTRAINT uq_compte_identifiant UNIQUE (identifiant),
    CONSTRAINT uq_compte_membre UNIQUE (id_membre),
    CONSTRAINT ck_compte_iterations CHECK (iterations_mot_de_passe > 0),
    CONSTRAINT ck_compte_role_membre CHECK (
        (role_compte = 'ADMIN' AND id_membre IS NULL)
        OR
        (role_compte = 'MEMBRE' AND id_membre IS NOT NULL)
    ),
    CONSTRAINT fk_compte_membre
        FOREIGN KEY (id_membre) REFERENCES membre (id_membre)
        ON DELETE CASCADE
) ENGINE = InnoDB;