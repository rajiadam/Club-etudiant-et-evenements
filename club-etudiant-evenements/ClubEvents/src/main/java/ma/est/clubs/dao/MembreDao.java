package ma.est.clubs.dao;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

import ma.est.clubs.domain.Membre;

public interface MembreDao {

    List<Membre> lister(Connection cnx) throws SQLException;

    Optional<Membre> trouver(Connection cnx, int id) throws SQLException;

    boolean existeParCourriel(Connection cnx, String courriel) throws SQLException;

    /** Insère le membre et renvoie l'id généré. */
    int ajouter(Connection cnx, Membre m) throws SQLException;
}
