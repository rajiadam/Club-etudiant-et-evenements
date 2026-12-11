# Conception

## Répartition

| Membre | Partie |
|---|---|
| Membre 1 | Événements (CategorieDao, EvenementDao, EvenementService, EvenementServlet, vues/evenement) |
| Membre 2 | Membres + Inscriptions (MembreDao, InscriptionDao, services, servlets, vues/membre, vues/inscription) |
| Membre 3 | Login + base commune (ConnexionDB, CompteDao, AuthService, LoginServlet, AuthFilter, web.xml, header/footer, CSS) |

## URLs

| Méthode | URL | Résultat |
|---|---|---|
| GET | /evenements | Liste des événements |
| GET | /evenements/fiche?id=1 | Détail d'un événement |
| GET | /evenements/nouveau | Formulaire |
| POST | /evenements | Enregistrer puis redirection (PRG) |
| GET | /membres | Liste des membres |
| POST | /inscriptions | Inscrire un membre à un événement |
| GET/POST | /login | Connexion |

## Règles métier

- La date d'un événement doit être dans le futur ; la capacité doit être > 0.
- Un membre ne peut pas s'inscrire deux fois au même événement.
- Pas d'inscription si l'événement est complet (capacité atteinte).
