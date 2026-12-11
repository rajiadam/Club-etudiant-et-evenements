package ma.est.clubs.web;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import ma.est.clubs.domain.Compte;
import ma.est.clubs.domain.Role;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String chemin = req.getRequestURI().substring(req.getContextPath().length());

        if (chemin.equals("/login") || chemin.startsWith("/css/")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        Compte compte = (session == null) ? null : (Compte) session.getAttribute("compte");
        if (compte == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        boolean pageAdmin = chemin.startsWith("/membres")
                || chemin.equals("/evenements/nouveau")
                || (chemin.equals("/evenements") && req.getMethod().equals("POST"));
        if (pageAdmin && compte.getRole() != Role.ADMIN) {
            resp.sendError(403);
            return;
        }

        chain.doFilter(request, response);
    }
}
