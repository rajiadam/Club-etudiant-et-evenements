package ma.est.clubs.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Optional;

import ma.est.clubs.dao.CompteDao;
import ma.est.clubs.domain.Compte;
import ma.est.clubs.domain.Role;

public class CompteDaoMySql implements CompteDao {

    @Override
    public Optional<Compte> trouverParIdentifiant(Connection cnx, String identifiant) throws SQLException {
        String sql = "SELECT id_compte, identifiant, role_compte, id_membre, "
                   + "sel_mot_de_passe, empreinte_mot_de_passe, iterations_mot_de_passe "
                   + "FROM compte WHERE identifiant = ?";
        try (PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setString(1, identifiant);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    return Optional.empty();
                }
                Compte c = new Compte();
                c.setId(rs.getInt("id_compte"));
                c.setIdentifiant(rs.getString("identifiant"));
                c.setRole(Role.valueOf(rs.getString("role_compte")));
                c.setIdMembre(rs.getObject("id_membre", Integer.class));   // NULL pour ADMIN
                c.setSel(rs.getBytes("sel_mot_de_passe"));
                c.setEmpreinte(rs.getBytes("empreinte_mot_de_passe"));
                c.setIterations(rs.getInt("iterations_mot_de_passe"));
                return Optional.of(c);
            }
        }
    }
}
