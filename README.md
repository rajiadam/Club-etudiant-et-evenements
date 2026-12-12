<div align="center">

# 🎟️ Club étudiant et événements

**Application web de gestion des événements d’un club étudiant**

Mini-projet du module *Architecture MVC et JEE* · EST Khénifra · 2026 – 2027

![Java](https://img.shields.io/badge/Java-17-0a4044?style=flat-square)
![Jakarta EE](https://img.shields.io/badge/Servlets%20%2B%20JSP-Jakarta%20EE-0a4044?style=flat-square)
![Tomcat](https://img.shields.io/badge/Tomcat-10-9aab6b?style=flat-square)
![MySQL](https://img.shields.io/badge/MySQL-8-c18b4b?style=flat-square)

<img src="https://i.ibb.co/FkFfktk3/Whats-App-Image-2026-12-11-at-16-30-10-1.jpg" alt="Liste des événements" width="820">

</div>

---

## 📌 Le projet

Les membres d’un club étudiant peuvent **consulter les événements à venir** (ateliers, tournois, sorties…) et **réserver leur place en ligne**.
L’administrateur ajoute les événements et les membres, et voit qui est inscrit.

| | Fonctionnalité | Qui |
|---|---|---|
| 🏠 | Page d’accueil | Tout le monde |
| 🔐 | Connexion / déconnexion | Tout le monde |
| 📅 | Liste et fiche des événements | Connecté |
| ✅ | S’inscrire à un événement | Membre |
| ➕ | Ajouter un événement | Admin |
| 👥 | Liste et ajout des membres | Admin |
| 📋 | Voir les inscrits d’un événement | Admin |

**Règles métier :** pas d’inscription en double · pas d’inscription si l’événement est complet ou déjà passé · la date d’un nouvel événement doit être dans le futur · la capacité doit être supérieure à 0.

---

## 🖼️ Aperçu

| Connexion | Ajouter un événement |
|---|---|
| <img src="https://i.ibb.co/BKcDscyZ/Whats-App-Image-2026-12-11-at-16-29-55-1.jpg" width="400"> | <img src="https://i.ibb.co/Q7cW9hhW/Whats-App-Image-2026-12-11-at-16-30-26-1.jpg" width="400"> |

| Membres du club |
|---|
| <img src="https://i.ibb.co/vvX8pNgQ/Whats-App-Image-2026-12-11-at-16-30-40-1.jpg" width="820"> |

---

## 🏗️ Architecture

Architecture MVC en couches, comme dans le cours :

```
Navigateur ──► AuthFilter ──► Servlet ──► Service ──► DAO ──► MySQL
                                 │
                                 └──► JSP (vue)
```

| Paquetage | Rôle |
|---|---|
| `domain` | JavaBeans : `Categorie`, `Membre`, `Evenement`, `Inscription`, `Compte`, `Role` |
| `dao` | `ConnexionDB` + interfaces DAO · `dao/impl` : requêtes JDBC pour MySQL |
| `service` | Règles métier, transaction de l’inscription, vérification du mot de passe |
| `web` | Servlets (contrôleurs) + `AuthFilter` (connexion et rôle ADMIN) |
| `WEB-INF/vues` | Pages JSP |

**Bonnes pratiques utilisées :** `PreparedStatement` (contre l’injection SQL) · try-with-resources · transaction avec `commit` / `rollback` · Post-Redirect-Get · mots de passe stockés avec PBKDF2 · échappement HTML dans les JSP.

---

## 📁 Structure du dépôt

```
club-etudiant-evenements/
├── sql/
│   ├── schema.sql               création de la base
│   ├── data.sql                 données d’exemple
│   └── mots_de_passe_demo.sql   mots de passe de test
├── docs/
│   ├── conception.md
│   └── captures/
└── ClubEvents/
    └── src/main/
        ├── java/
        │   ├── db.properties.example
        │   └── ma/est/clubs/{domain, dao, service, web}
        └── webapp/
            ├── index.jsp
            ├── css/style.css
            └── WEB-INF/
                ├── lib/                 mysql-connector-j.jar
                └── vues/                commun/, evenement/, membre/, inscription/, login.jsp
```

---

## 🚀 Lancer le projet

**Prérequis :** Java 17, Apache Tomcat 10, MySQL 8, Eclipse (Enterprise Java).

1. **Créer la base** dans MySQL, dans cet ordre :
   ```sql
   SOURCE sql/schema.sql;
   SOURCE sql/data.sql;
   SOURCE sql/mots_de_passe_demo.sql;
   ```
2. **Configurer la connexion** : copier `ClubEvents/src/main/java/db.properties.example` en `db.properties` (même dossier) et mettre votre mot de passe MySQL.
   > `db.properties` n’est pas envoyé sur GitHub (voir `.gitignore`).
3. **Ajouter le pilote** : télécharger `mysql-connector-j` (version *Platform Independent*) et mettre le `.jar` dans `ClubEvents/src/main/webapp/WEB-INF/lib/`.
4. **Importer dans Eclipse** : *File → Import → Existing Projects into Workspace*, puis *Run As → Run on Server* (Tomcat 10).
5. Ouvrir **http://localhost:8080/ClubEvents/**

### 🔑 Comptes de test

| Identifiant | Mot de passe | Rôle |
|---|---|---|
| `admin` | `admin123` | ADMIN |
| `salma` | `salma123` | MEMBRE |

---

## 👥 Équipe

Adam Raji
Krimi ben cheqroun rayane
Salim rghani 
Travail commun : conception de la base (Merise), scripts SQL, classes `domain`, tests et rapport.

Encadré par **Pr. Mouhcine Slimani** · École Supérieure de Technologie de Khénifra
