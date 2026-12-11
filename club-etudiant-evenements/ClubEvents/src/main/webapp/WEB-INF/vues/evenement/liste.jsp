<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,ma.est.clubs.domain.Evenement" %>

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
    List<Evenement> evenements =
        (List<Evenement>) request.getAttribute("evenements");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Événements du club</title>
</head>
<body>
    <main>
        <h1>Événements du club</h1>

        <% if (evenements == null || evenements.isEmpty()) { %>
            <p>Aucun événement pour le moment.</p>
        <% } else { %>
            <table>
                <thead>
                    <tr>
                        <th scope="col">Événement</th>
                        <th scope="col">Lieu</th>
                        <th scope="col">Date de début</th>
                        <th scope="col">Capacité</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Evenement evenement : evenements) {
                        pageContext.setAttribute("evenement", evenement);
                    %>
                        <tr>
                            <td>
                                <a href="${pageContext.request.contextPath}/evenements/fiche?id=${evenement.id}">
                                    <%= texteHtml(evenement.getTitre()) %>
                                </a>
                            </td>
                            <td><%= texteHtml(evenement.getLieu()) %></td>
                            <td>${evenement.dateDebut}</td>
                            <td>${evenement.capacite}</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } %>
    </main>
</body>
</html>
