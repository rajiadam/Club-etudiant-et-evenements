package ma.est.clubs.web;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.est.clubs.domain.Membre;
import ma.est.clubs.service.MembreService;

@WebServlet("/membres/*")
public class MembreServlet extends HttpServlet {

    private final MembreService service = new MembreService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo();

        if (action == null || action.equals("/")) {
            req.setAttribute("membres", service.lister());
            vue(req, resp, "membre/liste");

        } else if (action.equals("/nouveau")) {
            vue(req, resp, "membre/form");

        } else {
            resp.sendError(404);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Membre m = new Membre();
        m.setPrenom(req.getParameter("prenom"));
        m.setNom(req.getParameter("nom"));
        m.setCourriel(req.getParameter("courriel"));

        try {
            service.ajouter(m);
            resp.sendRedirect(req.getContextPath() + "/membres");     // PRG

        } catch (RuntimeException ex) {
            req.setAttribute("erreur", ex.getMessage());             // ex : courriel déjà utilisé
            req.setAttribute("membre", m);
            vue(req, resp, "membre/form");
        }
    }

    private void vue(HttpServletRequest req, HttpServletResponse resp, String nom)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/vues/" + nom + ".jsp").forward(req, resp);
    }
}
