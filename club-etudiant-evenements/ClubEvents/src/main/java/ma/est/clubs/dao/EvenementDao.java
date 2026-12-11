package ma.est.clubs.dao;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

import ma.est.clubs.domain.Evenement;

public interface EvenementDao {

    List<Evenement> lister(Connection cnx) throws SQLException;

    Optional<Evenement> trouver(Connection cnx, int id) throws SQLException;

    /** Insère l'événement et renvoie l'id généré. */
    int ajouter(Connection cnx, Evenement e) throws SQLException;
}
