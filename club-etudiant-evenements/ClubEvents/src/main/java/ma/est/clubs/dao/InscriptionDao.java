package ma.est.clubs.dao;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import ma.est.clubs.domain.Membre;

public interface InscriptionDao {

    boolean existe(Connection cnx, int idMembre, int idEvenement) throws SQLException;

    /** Nombre d'inscrits à un événement. */
    int compter(Connection cnx, int idEvenement) throws SQLException;

    void ajouter(Connection cnx, int idMembre, int idEvenement) throws SQLException;

    List<Membre> membresInscrits(Connection cnx, int idEvenement) throws SQLException;
}
