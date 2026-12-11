<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.est.clubs.domain.Compte,ma.est.clubs.domain.Role" %>
<%
    Compte compteConnecte = (Compte) session.getAttribute("compte");
    boolean estAdmin = compteConnecte != null && compteConnecte.getRole() == Role.ADMIN;
%>
<header>
    <nav>
        <a class="logo" href="${pageContext.request.contextPath}/">Club étudiant</a>
        <a href="${pageContext.request.contextPath}/evenements">Événements</a>
        <% if (estAdmin) { %>
            <a href="${pageContext.request.contextPath}/evenements/nouveau">Ajouter un événement</a>
            <a href="${pageContext.request.contextPath}/membres">Membres</a>
        <% } %>
        <% if (compteConnecte != null) { %>
            <a href="${pageContext.request.contextPath}/logout">Déconnexion</a>
        <% } else { %>
            <a href="${pageContext.request.contextPath}/login">Se connecter</a>
        <% } %>
    </nav>
</header>
