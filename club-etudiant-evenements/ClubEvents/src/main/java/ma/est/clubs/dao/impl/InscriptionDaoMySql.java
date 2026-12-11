package ma.est.clubs.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.est.clubs.dao.InscriptionDao;
import ma.est.clubs.domain.Membre;

public class InscriptionDaoMySql implements InscriptionDao {

    @Override
    public boolean existe(Connection cnx, int idMembre, int idEvenement) throws SQLException {
        String sql = "SELECT 1 FROM inscription WHERE id_membre = ? AND id_evenement = ?";
        try (PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setInt(1, idMembre);
            ps.setInt(2, idEvenement);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    @Override
    public int compter(Connection cnx, int idEvenement) throws SQLException {
        String sql = "SELECT COUNT(*) FROM inscription WHERE id_evenement = ?";
        try (PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setInt(1, idEvenement);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getInt(1);
            }
        }
    }

    @Override
    public void ajouter(Connection cnx, int idMembre, int idEvenement) throws SQLException {
        // date_inscription : DEFAULT CURRENT_TIMESTAMP dans la base
        String sql = "INSERT INTO inscription (id_membre, id_evenement) VALUES (?, ?)";
        try (PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setInt(1, idMembre);
            ps.setInt(2, idEvenement);
            ps.executeUpdate();
        }
    }

    @Override
    public List<Membre> membresInscrits(Connection cnx, int idEvenement) throws SQLException {
        String sql = "SELECT m.id_membre, m.prenom, m.nom, m.courriel "
                   + "FROM inscription i JOIN membre m ON m.id_membre = i.id_membre "
                   + "WHERE i.id_evenement = ? ORDER BY i.date_inscription";
        List<Membre> liste = new ArrayList<>();
        try (PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setInt(1, idEvenement);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    liste.add(MembreDaoMySql.lire(rs));
                }
            }
        }
        return liste;
    }
}
