package ma.est.clubs.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import ma.est.clubs.dao.EvenementDao;
import ma.est.clubs.domain.Evenement;

public class EvenementDaoMySql implements EvenementDao {

    private static final String COLONNES =
            "id_evenement, id_categorie, titre, description, lieu, date_debut, capacite";

    @Override
    public List<Evenement> lister(Connection cnx) throws SQLException {
        String sql = "SELECT " + COLONNES + " FROM evenement ORDER BY date_debut";
        List<Evenement> liste = new ArrayList<>();
        try (PreparedStatement ps = cnx.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(lire(rs));
            }
        }
        return liste;
    }

    @Override
    public Optional<Evenement> trouver(Connection cnx, int id) throws SQLException {
        String sql = "SELECT " + COLONNES + " FROM evenement WHERE id_evenement = ?";
        try (PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? Optional.of(lire(rs)) : Optional.empty();
            }
        }
    }

    @Override
    public int ajouter(Connection cnx, Evenement e) throws SQLException {
        String sql = "INSERT INTO evenement (id_categorie, titre, description, lieu, date_debut, capacite) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = cnx.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, e.getIdCategorie());
            ps.setString(2, e.getTitre());
            ps.setString(3, e.getDescription());
            ps.setString(4, e.getLieu());
            ps.setObject(5, e.getDateDebut());              // LocalDateTime -> DATETIME
            ps.setInt(6, e.getCapacite());
            ps.executeUpdate();
            try (ResultSet cles = ps.getGeneratedKeys()) {
                cles.next();
                return cles.getInt(1);
            }
        }
    }

    private Evenement lire(ResultSet rs) throws SQLException {
        Evenement e = new Evenement();
        e.setId(rs.getInt("id_evenement"));
        e.setIdCategorie(rs.getInt("id_categorie"));
        e.setTitre(rs.getString("titre"));
        e.setDescription(rs.getString("description"));
        e.setLieu(rs.getString("lieu"));
        e.setDateDebut(rs.getObject("date_debut", LocalDateTime.class));   // DATETIME -> LocalDateTime
        e.setCapacite(rs.getInt("capacite"));
        return e;
    }
}
