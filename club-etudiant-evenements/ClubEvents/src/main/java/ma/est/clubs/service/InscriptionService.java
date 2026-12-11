package ma.est.clubs.service;

import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;

import ma.est.clubs.dao.ConnexionDB;
import ma.est.clubs.dao.EvenementDao;
import ma.est.clubs.dao.InscriptionDao;
import ma.est.clubs.dao.impl.EvenementDaoMySql;
import ma.est.clubs.dao.impl.InscriptionDaoMySql;
import ma.est.clubs.domain.Evenement;
import ma.est.clubs.domain.Membre;

public class InscriptionService {

    private final InscriptionDao inscriptionDao = new InscriptionDaoMySql();
    private final EvenementDao evenementDao = new EvenementDaoMySql();

    public List<Membre> inscrits(int idEvenement) {
        try (Connection cnx = ConnexionDB.getConnection()) {
            return inscriptionDao.membresInscrits(cnx, idEvenement);
        } catch (SQLException ex) {
            throw Erreurs.traduire(ex);
        }
    }

    /** Vérifications + insertion dans une seule transaction (ch. 22 et 27). */
    public void inscrire(int idMembre, int idEvenement) {
        try (Connection cnx = ConnexionDB.getConnection()) {
            cnx.setAutoCommit(false);
            try {
                Evenement e = evenementDao.trouver(cnx, idEvenement)
                        .orElseThrow(() -> new IllegalArgumentException("Événement introuvable"));

                if (e.getDateDebut().isBefore(LocalDateTime.now())) {
                    throw new IllegalArgumentException("Cet événement est déjà passé");
                }
                if (inscriptionDao.existe(cnx, idMembre, idEvenement)) {
                    throw new IllegalArgumentException("Vous êtes déjà inscrit à cet événement");
                }
                if (inscriptionDao.compter(cnx, idEvenement) >= e.getCapacite()) {
                    throw new IllegalArgumentException("Événement complet");
                }

                inscriptionDao.ajouter(cnx, idMembre, idEvenement);
                cnx.commit();                               // tout s'est bien passé
            } catch (SQLException | RuntimeException ex) {
                cnx.rollback();                             // rien n'est enregistré
                throw ex;
            }
        } catch (SQLException ex) {
            throw Erreurs.traduire(ex);
        }
    }
}
