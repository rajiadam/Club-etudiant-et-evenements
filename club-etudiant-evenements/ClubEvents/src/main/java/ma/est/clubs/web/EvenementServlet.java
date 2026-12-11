package ma.est.clubs.web;

import java.io.IOException;
import java.time.LocalDateTime;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.est.clubs.domain.Evenement;
import ma.est.clubs.service.EvenementService;

@WebServlet("/evenements/*")
public class EvenementServlet extends HttpServlet {

    private final EvenementService service = new EvenementService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo();              
        if (action == null || action.equals("/")) {
            req.setAttribute("evenements", service.lister());
            vue(req, resp, "evenement/liste");

        } else if (action.equals("/fiche")) {
            int id = Integer.parseInt(req.getParameter("id"));
            Evenement e = service.trouver(id);
            if (e == null) {
                resp.sendError(404);                    
                return;
            }
            req.setAttribute("evenement", e);
            vue(req, resp, "evenement/fiche");

        } else if (action.equals("/nouveau")) {
            req.setAttribute("categories", service.categories());
            vue(req, resp, "evenement/form");

        } else {
            resp.sendError(404);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Evenement e = new Evenement();
        e.setTitre(req.getParameter("titre"));
        e.setDescription(req.getParameter("description"));
        e.setLieu(req.getParameter("lieu"));

        try {
            e.setIdCategorie(Integer.parseInt(req.getParameter("idCategorie")));
            e.setCapacite(Integer.parseInt(req.getParameter("capacite")));
            e.setDateDebut(LocalDateTime.parse(req.getParameter("dateDebut")));

            service.ajouter(e);

            resp.sendRedirect(req.getContextPath() + "/evenements");

        } catch (RuntimeException ex) {
            req.setAttribute("erreur", "Données invalides : " + ex.getMessage());
            req.setAttribute("evenement", e);
            req.setAttribute("categories", service.categories());
            vue(req, resp, "evenement/form");
        }
    }

    private void vue(HttpServletRequest req, HttpServletResponse resp, String nom)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/vues/" + nom + ".jsp").forward(req, resp);
    }
}
