-- Mots de passe de démonstration (à exécuter après data.sql).
-- admin / admin123   et   salma / salma123
USE club_etudiant;

UPDATE compte SET sel_mot_de_passe = UNHEX('54EDEB613856D8F2BEFD511AE7F828E3'),
    empreinte_mot_de_passe = UNHEX('CA6151AD5D0F7B9AA6870CC22ABC5CE6E4CB3E29591AEB6C866BBCFB58C37A11'),
    iterations_mot_de_passe = 600000
WHERE identifiant = 'admin';   -- mot de passe : admin123

UPDATE compte SET sel_mot_de_passe = UNHEX('D990F9D44EF570ECE8BCCEA20E0E40B0'),
    empreinte_mot_de_passe = UNHEX('F9BCB392A838E29F8CBE94E0D31A38E766FD974832CC9002B4283472C7AD6FDA'),
    iterations_mot_de_passe = 600000
WHERE identifiant = 'salma';   -- mot de passe : salma123

