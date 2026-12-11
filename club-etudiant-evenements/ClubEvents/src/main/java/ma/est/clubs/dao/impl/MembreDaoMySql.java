package ma.est.clubs.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import ma.est.clubs.dao.MembreDao;
import ma.est.clubs.domain.Membre;

public class MembreDaoMySql implements MembreDao {

    @Override
    public List<Membre> lister(Connection cnx) throws SQLException {
        String sql = "SELECT id_membre, prenom, nom, courriel FROM membre ORDER BY nom, prenom";
        List<Membre> liste = new ArrayList<>();
        try (PreparedStatement ps = cnx.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(lire(rs));
            }
        }
        return liste;
    }

    @Override
    public Optional<Membre> trouver(Connection cnx, int id) throws SQLException {
        String sql = "SELECT id_membre, prenom, nom, courriel FROM membre WHERE id_membre = ?";
        try (PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? Optional.of(lire(rs)) : Optional.empty();
            }
        }
    }

    @Override
    public boolean existeParCourriel(Connection cnx, String courriel) throws SQLException {
        String sql = "SELECT 1 FROM membre WHERE courriel = ?";
        try (PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setString(1, courriel);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    @Override
    public int ajouter(Connection cnx, Membre m) throws SQLException {
        String sql = "INSERT INTO membre (prenom, nom, courriel) VALUES (?, ?, ?)";
        try (PreparedStatement ps = cnx.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, m.getPrenom());
            ps.setString(2, m.getNom());
            ps.setString(3, m.getCourriel());
            ps.executeUpdate();
            try (ResultSet cles = ps.getGeneratedKeys()) {
                cles.next();
                return cles.getInt(1);
            }
        }
    }

    /** Ligne du ResultSet -> JavaBean Membre. */
    static Membre lire(ResultSet rs) throws SQLException {
        Membre m = new Membre();
        m.setId(rs.getInt("id_membre"));
        m.setPrenom(rs.getString("prenom"));
        m.setNom(rs.getString("nom"));
        m.setCourriel(rs.getString("courriel"));
        return m;
    }
}
