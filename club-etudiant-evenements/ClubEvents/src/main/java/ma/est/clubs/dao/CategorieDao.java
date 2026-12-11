package ma.est.clubs.dao;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import ma.est.clubs.domain.Categorie;

public interface CategorieDao {

    List<Categorie> lister(Connection cnx) throws SQLException;

    boolean existe(Connection cnx, int id) throws SQLException;
}
