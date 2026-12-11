package ma.est.clubs.web;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import ma.est.clubs.domain.Compte;
import ma.est.clubs.service.AuthService;

@WebServlet({"/login", "/logout"})
public class LoginServlet extends HttpServlet {

    private final AuthService service = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (req.getServletPath().equals("/logout")) {
            HttpSession session = req.getSession(false);
            if (session != null) {
                session.invalidate();                       // on oublie le compte
            }
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        req.getRequestDispatcher("/WEB-INF/vues/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String identifiant = req.getParameter("identifiant");
        String motDePasse = req.getParameter("motDePasse");

        Compte compte = service.connecter(identifiant, motDePasse);   // null si incorrect

        if (compte == null) {
            req.setAttribute("erreur", "Identifiant ou mot de passe incorrect");
            req.getRequestDispatcher("/WEB-INF/vues/login.jsp").forward(req, resp);
            return;
        }

        // KNDIRO HNA NOUVEL SESSION APRES CONNECTION 3LA WD SECURITE 
        HttpSession ancienne = req.getSession(false);
        if (ancienne != null) {
            ancienne.invalidate();
        }
        req.getSession(true).setAttribute("compte", compte);

        resp.sendRedirect(req.getContextPath() + "/evenements");
    }
}
