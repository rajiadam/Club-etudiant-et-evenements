package ma.est.clubs.service;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.est.clubs.dao.ConnexionDB;
import ma.est.clubs.dao.MembreDao;
import ma.est.clubs.dao.impl.MembreDaoMySql;
import ma.est.clubs.domain.Membre;

public class MembreService {

    private final MembreDao membreDao = new MembreDaoMySql();

    public List<Membre> lister() {
        try (Connection cnx = ConnexionDB.getConnection()) {
            return membreDao.lister(cnx);
        } catch (SQLException ex) {
            throw Erreurs.traduire(ex);
        }
    }

    public void ajouter(Membre m) {
        valider(m);
        try (Connection cnx = ConnexionDB.getConnection()) {
            if (membreDao.existeParCourriel(cnx, m.getCourriel())) {
                throw new IllegalArgumentException("Ce courriel est déjà utilisé");
            }
            int id = membreDao.ajouter(cnx, m);
            m.setId(id);
        } catch (SQLException ex) {
            throw Erreurs.traduire(ex);        // UNIQUE(courriel) : si deux ajouts en même temps
        }
    }

    private void valider(Membre m) {
        List<String> erreurs = new ArrayList<>();
        if (vide(m.getPrenom())) erreurs.add("le prénom est obligatoire");
        if (vide(m.getNom()))    erreurs.add("le nom est obligatoire");
        if (vide(m.getCourriel()) || !m.getCourriel().matches("[^@\\s]+@[^@\\s]+\\.[a-zA-Z]{2,}")) {
            erreurs.add("courriel invalide");
        }
        if (!erreurs.isEmpty()) {
            throw new IllegalArgumentException(String.join(", ", erreurs));
        }
    }

    private boolean vide(String s) {
        return s == null || s.isBlank();
    }
}
