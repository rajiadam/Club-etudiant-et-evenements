package ma.est.clubs.service;

import java.sql.SQLException;

/** Transforme une SQLException en exception non vérifiée (ch. 25.6). */
final class Erreurs {

    private Erreurs() { }

    static RuntimeException traduire(SQLException ex) {
        String etat = ex.getSQLState();
        if (etat != null && etat.startsWith("23")) {          // contrainte violée (UNIQUE, FK...)
            return new IllegalArgumentException("Donnée en doublon ou référence invalide", ex);
        }
        return new RuntimeException("Erreur d'accès à la base de données", ex);
    }
}
