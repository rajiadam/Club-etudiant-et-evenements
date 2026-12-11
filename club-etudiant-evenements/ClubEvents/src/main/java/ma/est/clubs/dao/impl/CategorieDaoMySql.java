package ma.est.clubs.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.est.clubs.dao.CategorieDao;
import ma.est.clubs.domain.Categorie;

public class CategorieDaoMySql implements CategorieDao {

    @Override
    public List<Categorie> lister(Connection cnx) throws SQLException {
        String sql = "SELECT id_categorie, nom FROM categorie ORDER BY nom";
        List<Categorie> liste = new ArrayList<>();
        try (PreparedStatement ps = cnx.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Categorie c = new Categorie();
                c.setId(rs.getInt("id_categorie"));
                c.setNom(rs.getString("nom"));
                liste.add(c);
            }
        }
        return liste;
    }

    @Override
    public boolean existe(Connection cnx, int id) throws SQLException {
        String sql = "SELECT 1 FROM categorie WHERE id_categorie = ?";
        try (PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }
}
