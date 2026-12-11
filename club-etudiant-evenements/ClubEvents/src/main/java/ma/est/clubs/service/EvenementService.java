package ma.est.clubs.service;

import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import ma.est.clubs.dao.CategorieDao;
import ma.est.clubs.dao.ConnexionDB;
import ma.est.clubs.dao.EvenementDao;
import ma.est.clubs.dao.impl.CategorieDaoMySql;
import ma.est.clubs.dao.impl.EvenementDaoMySql;
import ma.est.clubs.domain.Categorie;
import ma.est.clubs.domain.Evenement;

public class EvenementService {

    private final EvenementDao evenementDao = new EvenementDaoMySql();
    private final CategorieDao categorieDao = new CategorieDaoMySql();

    public List<Evenement> lister() {
        try (Connection cnx = ConnexionDB.getConnection()) {
            return evenementDao.lister(cnx);
        } catch (SQLException ex) {
            throw Erreurs.traduire(ex);
        }
    }

    /** null si l'événement n'existe pas (la servlet renvoie 404). */
    public Evenement trouver(int id) {
        try (Connection cnx = ConnexionDB.getConnection()) {
            return evenementDao.trouver(cnx, id).orElse(null);
        } catch (SQLException ex) {
            throw Erreurs.traduire(ex);
        }
    }

    public List<Categorie> categories() {
        try (Connection cnx = ConnexionDB.getConnection()) {
            return categorieDao.lister(cnx);
        } catch (SQLException ex) {
            throw Erreurs.traduire(ex);
        }
    }

    public void ajouter(Evenement e) {
        valider(e);
        try (Connection cnx = ConnexionDB.getConnection()) {
            if (!categorieDao.existe(cnx, e.getIdCategorie())) {
                throw new IllegalArgumentException("Catégorie inconnue");
            }
            int id = evenementDao.ajouter(cnx, e);
            e.setId(id);
        } catch (SQLException ex) {
            throw Erreurs.traduire(ex);
        }
    }

    /** Règles métier : toutes les erreurs sont rassemblées (ch. 25.5). */
    private void valider(Evenement e) {
        List<String> erreurs = new ArrayList<>();
        if (vide(e.getTitre()))       erreurs.add("le titre est obligatoire");
        if (vide(e.getDescription())) erreurs.add("la description est obligatoire");
        if (vide(e.getLieu()))        erreurs.add("le lieu est obligatoire");
        if (e.getCapacite() <= 0)     erreurs.add("la capacité doit être supérieure à 0");
        if (e.getDateDebut() == null || e.getDateDebut().isBefore(LocalDateTime.now())) {
            erreurs.add("la date doit être dans le futur");
        }
        if (!erreurs.isEmpty()) {
            throw new IllegalArgumentException(String.join(", ", erreurs));
        }
    }

    private boolean vide(String s) {
        return s == null || s.isBlank();
    }
}
