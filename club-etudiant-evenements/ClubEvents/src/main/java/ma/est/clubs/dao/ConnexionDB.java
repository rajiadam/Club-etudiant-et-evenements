package ma.est.clubs.dao;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/**
 * Ouvre une connexion JDBC vers MySQL (ch. 20).
 * Les paramètres sont lus dans db.properties (à mettre dans src/main/java).
 */
public final class ConnexionDB {

    private static final String URL;
    private static final String USER;
    private static final String PASSWORD;

    static {
        try (InputStream in = ConnexionDB.class.getResourceAsStream("/db.properties")) {
            if (in == null) {
                throw new IllegalStateException("db.properties introuvable dans src/main/java");
            }
            Properties p = new Properties();
            p.load(in);
            URL = p.getProperty("db.url");
            USER = p.getProperty("db.user");
            PASSWORD = p.getProperty("db.password");

            Class.forName("com.mysql.cj.jdbc.Driver");      // pilote dans WEB-INF/lib
        } catch (IOException | ClassNotFoundException ex) {
            throw new IllegalStateException("Configuration de la base impossible", ex);
        }
    }

    private ConnexionDB() { }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
