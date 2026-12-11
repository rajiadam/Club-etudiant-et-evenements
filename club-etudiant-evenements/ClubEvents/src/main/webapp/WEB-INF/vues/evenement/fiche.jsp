<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="ma.est.clubs.domain.Compte,ma.est.clubs.domain.Evenement,ma.est.clubs.domain.Role" %>

<%!
    private String texteHtml(String texte) {
        if (texte == null) {
            return "";
        }
        return texte.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;");
    }
%>

<%
    Evenement evenement = (Evenement) request.getAttribute("evenement");
    Compte compte = (Compte) session.getAttribute("compte");
    String message = (String) session.getAttribute("message");
    session.removeAttribute("message");

    DateTimeFormatter formatDate = DateTimeFormatter.ofPattern("dd/MM/yyyy à HH:mm");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Fiche de l’événement</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/vues/commun/header.jsp" />
    <main>
        <p>
            <a href="${pageContext.request.contextPath}/evenements">
                Retour à la liste des événements
            </a>
        </p>

        <h1><%= texteHtml(evenement.getTitre()) %></h1>

        <% if (message != null) { %>
            <p role="status" class="message"><%= texteHtml(message) %></p>
        <% } %>

        <p><%= texteHtml(evenement.getDescription()) %></p>

        <dl>
            <dt>Lieu</dt>
            <dd><%= texteHtml(evenement.getLieu()) %></dd>

            <dt>Date de début</dt>
            <dd><%= evenement.getDateDebut().format(formatDate) %></dd>

            <dt>Capacité totale</dt>
            <dd>${evenement.capacite} places</dd>
        </dl>

        <% if (compte != null && compte.getRole() == Role.ADMIN) { %>
            <p>
                <a class="bouton clair"
                   href="${pageContext.request.contextPath}/inscriptions?idEvenement=${evenement.id}">
                    Voir les inscrits
                </a>
            </p>
        <% } %>

        <% if (compte != null && compte.getIdMembre() != null) { %>
            <form method="post"
                  action="${pageContext.request.contextPath}/inscriptions">
                <input type="hidden" name="idEvenement" value="${evenement.id}">
                <button type="submit">S’inscrire</button>
            </form>
        <% } %>
    </main>
    <jsp:include page="/WEB-INF/vues/commun/footer.jsp" />
</body>
</html>
