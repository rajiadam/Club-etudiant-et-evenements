<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,ma.est.clubs.domain.Membre" %>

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
    List<Membre> membres = (List<Membre>) request.getAttribute("membres");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Membres du club</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/vues/commun/header.jsp" />
    <main>
        <h1>Membres du club</h1>

        <p>
            <a href="${pageContext.request.contextPath}/membres/nouveau">
                Ajouter un membre
            </a>
        </p>

        <% if (membres == null || membres.isEmpty()) { %>
            <p>Aucun membre enregistré.</p>
        <% } else { %>
            <table>
                <thead>
                    <tr>
                        <th scope="col">Prénom</th>
                        <th scope="col">Nom</th>
                        <th scope="col">Courriel</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Membre membre : membres) { %>
                        <tr>
                            <td><%= texteHtml(membre.getPrenom()) %></td>
                            <td><%= texteHtml(membre.getNom()) %></td>
                            <td><%= texteHtml(membre.getCourriel()) %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } %>

        <p>
            <a href="${pageContext.request.contextPath}/evenements">
                Retour aux événements
            </a>
        </p>
    </main>
    <jsp:include page="/WEB-INF/vues/commun/footer.jsp" />
</body>
</html>
