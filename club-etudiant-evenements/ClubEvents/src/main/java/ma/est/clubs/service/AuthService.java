package ma.est.clubs.service;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.spec.InvalidKeySpecException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Optional;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

import ma.est.clubs.dao.CompteDao;
import ma.est.clubs.dao.ConnexionDB;
import ma.est.clubs.dao.impl.CompteDaoMySql;
import ma.est.clubs.domain.Compte;

public class AuthService {

    private final CompteDao compteDao = new CompteDaoMySql();

    /** Le compte si identifiant + mot de passe sont corrects, sinon null. */
    public Compte connecter(String identifiant, String motDePasse) {
        if (identifiant == null || motDePasse == null) {
            return null;
        }
        Optional<Compte> trouve;
        try (Connection cnx = ConnexionDB.getConnection()) {
            trouve = compteDao.trouverParIdentifiant(cnx, identifiant);
        } catch (SQLException ex) {
            throw Erreurs.traduire(ex);
        }
        if (trouve.isEmpty()) {
            return null;
        }

        Compte c = trouve.get();
        byte[] calculee = empreinte(motDePasse, c.getSel(), c.getIterations());
        // comparaison en temps constant
        return MessageDigest.isEqual(calculee, c.getEmpreinte()) ? c : null;
    }

    /** PBKDF2-HMAC-SHA256, 32 octets : la même méthode que data.sql. */
    public static byte[] empreinte(String motDePasse, byte[] sel, int iterations) {
        try {
            PBEKeySpec spec = new PBEKeySpec(motDePasse.toCharArray(), sel, iterations, 256);
            return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).getEncoded();
        } catch (NoSuchAlgorithmException | InvalidKeySpecException ex) {
            throw new IllegalStateException(ex);
        }
    }
}
