package ma.est.clubs.web;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.est.clubs.domain.Compte;
import ma.est.clubs.service.InscriptionService;

@WebServlet("/inscriptions/*")
public class InscriptionServlet extends HttpServlet {

    private final InscriptionService service = new InscriptionService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int idEvenement = Integer.parseInt(req.getParameter("idEvenement"));
        req.setAttribute("idEvenement", idEvenement);
        req.setAttribute("inscrits", service.inscrits(idEvenement));
        req.getRequestDispatcher("/WEB-INF/vues/inscription/liste.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int idEvenement = Integer.parseInt(req.getParameter("idEvenement"));

        Compte compte = (Compte) req.getSession().getAttribute("compte");
        if (compte.getIdMembre() == null) {                 // un ADMIN n'est pas membre
            resp.sendError(403, "Seul un membre peut s'inscrire");
            return;
        }

        try {
            service.inscrire(compte.getIdMembre(), idEvenement);
            req.getSession().setAttribute("message", "Inscription enregistrée");
        } catch (RuntimeException ex) {
            // déjà inscrit, événement complet...
            req.getSession().setAttribute("message", ex.getMessage());
        }

        // PRG - POST REDIRECT GET 
        resp.sendRedirect(req.getContextPath() + "/evenements/fiche?id=" + idEvenement);
    }
}
