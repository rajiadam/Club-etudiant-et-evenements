package ma.est.clubs.dao;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.Optional;

import ma.est.clubs.domain.Compte;

public interface CompteDao {

    Optional<Compte> trouverParIdentifiant(Connection cnx, String identifiant) throws SQLException;
}
