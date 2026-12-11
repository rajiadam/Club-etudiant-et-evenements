<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.est.clubs.domain.Membre" %>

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
    List<Membre> inscrits = (List<Membre>) request.getAttribute("inscrits");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Membres inscrits</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/vues/commun/header.jsp" />
    <main>
        <h1>Membres inscrits à l’événement n° ${idEvenement}</h1>

        <% if (inscrits == null || inscrits.isEmpty()) { %>
            <p>Aucun membre inscrit pour le moment.</p>
        <% } else { %>
            <p>Nombre de membres inscrits : <%= inscrits.size() %></p>

            <table>
                <thead>
                    <tr>
                        <th scope="col">Prénom</th>
                        <th scope="col">Nom</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Membre membre : inscrits) { %>
                        <tr>
                            <td><%= texteHtml(membre.getPrenom()) %></td>
                            <td><%= texteHtml(membre.getNom()) %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } %>

        <p>
            <a href="${pageContext.request.contextPath}/evenements/fiche?id=${idEvenement}">
                Retour à la fiche de l’événement
            </a>
        </p>
    </main>
    <jsp:include page="/WEB-INF/vues/commun/footer.jsp" />
</body>
</html>
