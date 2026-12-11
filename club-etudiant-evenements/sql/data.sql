USE club_etudiant;

SET NAMES utf8mb4;

START TRANSACTION;

INSERT INTO categorie (id_categorie, nom) VALUES
    (1, 'Informatique'),
    (2, 'Robotique'),
    (3, 'Sport'),
    (4, 'Musique'),
    (5, 'Théâtre'),
    (6, 'Entrepreneuriat'),
    (7, 'Environnement'),
    (8, 'Photographie'),
    (9, 'Lecture'),
    (10, 'Solidarité');

INSERT INTO membre (id_membre, prenom, nom, courriel) VALUES
    (1, 'Salma', 'Alaoui', 'salma.alaoui@example.org'),
    (2, 'Yassine', 'Amrani', 'yassine.amrani@example.org'),
    (3, 'Lina', 'Bennani', 'lina.bennani@example.org'),
    (4, 'Adam', 'Idrissi', 'adam.idrissi@example.org'),
    (5, 'Imane', 'El Fassi', 'imane.elfassi@example.org'),
    (6, 'Omar', 'Berrada', 'omar.berrada@example.org'),
    (7, 'Nora', 'Mansouri', 'nora.mansouri@example.org'),
    (8, 'Anas', 'Tazi', 'anas.tazi@example.org'),
    (9, 'Hiba', 'Filali', 'hiba.filali@example.org'),
    (10, 'Mehdi', 'Cherkaoui', 'mehdi.cherkaoui@example.org');

INSERT INTO evenement
    (id_evenement, id_categorie, titre, description, lieu, date_debut, capacite)
VALUES
    (1, 2, 'Atelier robotique', 'Construire un robot en équipe.',
     'Laboratoire 1', TIMESTAMP(CURDATE() + INTERVAL 2 DAY, '09:00:00'), 2),
    (2, 1, 'Initiation à Java', 'Écrire une première application Java.',
     'Salle informatique', TIMESTAMP(CURDATE() + INTERVAL 3 DAY, '14:00:00'), 12),
    (3, 3, 'Tournoi de tennis de table', 'Participer au tournoi du club.',
     'Salle de sport', TIMESTAMP(CURDATE() + INTERVAL 4 DAY, '10:00:00'), 16),
    (4, 4, 'Rencontre musicale', 'Jouer et écouter des morceaux en groupe.',
     'Salle polyvalente', TIMESTAMP(CURDATE() + INTERVAL 5 DAY, '16:00:00'), 20),
    (5, 5, 'Atelier théâtre', 'Découvrir les exercices d’improvisation.',
     'Amphithéâtre', TIMESTAMP(CURDATE() + INTERVAL 6 DAY, '15:00:00'), 15),
    (6, 6, 'Présenter son idée', 'Préparer une présentation de projet.',
     'Salle 4', TIMESTAMP(CURDATE() + INTERVAL 7 DAY, '11:00:00'), 18),
    (7, 7, 'Campus propre', 'Organiser une collecte sur le campus.',
     'Cour principale', TIMESTAMP(CURDATE() + INTERVAL 8 DAY, '09:30:00'), 25),
    (8, 8, 'Sortie photo', 'Pratiquer la photographie en extérieur.',
     'Entrée du campus', TIMESTAMP(CURDATE() + INTERVAL 9 DAY, '08:30:00'), 10),
    (9, 9, 'Cercle de lecture', 'Échanger autour de lectures récentes.',
     'Bibliothèque', TIMESTAMP(CURDATE() + INTERVAL 10 DAY, '14:30:00'), 12),
    (10, 10, 'Collecte solidaire', 'Préparer des fournitures pour une association.',
     'Local du club', TIMESTAMP(CURDATE() + INTERVAL 11 DAY, '10:30:00'), 20);

INSERT INTO inscription (id_inscription, id_membre, id_evenement) VALUES
    (1, 2, 1),
    (2, 3, 1),
    (3, 1, 2),
    (4, 4, 2),
    (5, 5, 3),
    (6, 6, 4),
    (7, 7, 5),
    (8, 8, 6),
    (9, 9, 7),
    (10, 10, 8);

-- Empreintes de démonstration calculées avec PBKDF2-HMAC-SHA256.
-- Chaque compte possède son propre sel et une empreinte de 32 octets.
INSERT INTO compte
    (id_compte, identifiant, role_compte, id_membre,
     sel_mot_de_passe, empreinte_mot_de_passe, iterations_mot_de_passe)
VALUES
    (1, 'admin', 'ADMIN', NULL,
     UNHEX('A0A8634D090634AA5A0FAB5CEC608942'),
     UNHEX('998AB528D8BE52561FB9A4A2BDF37E9EDB432C6BCAF3A0EEC901187F51D01244'),
     600000),
    (2, 'salma', 'MEMBRE', 1,
     UNHEX('5FD1762D12E3D49A3DB5B28DA87C4F9E'),
     UNHEX('46B3C920BA24232B663A79362698C9316238845CC047F9FCC2FB3844A1C3C687'),
     600000);

COMMIT;