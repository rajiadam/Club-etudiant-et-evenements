<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,ma.est.clubs.domain.Categorie" %>

<%!
    private String texteHtml(String texte) {
        if (texte == null) {
            return "";
        }
        return texte.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;");
    }
%>

<%
    List<Categorie> categories =
            (List<Categorie>) request.getAttribute("categories");
    boolean categoriesDisponibles = categories != null && !categories.isEmpty();
    String categorieChoisie = request.getParameter("idCategorie");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter un événement</title>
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

        <h1>Ajouter un événement</h1>

        <% if (request.getAttribute("erreur") != null) { %>
            <p role="alert"><%= texteHtml((String) request.getAttribute("erreur")) %></p>
        <% } %>

        <% if (!categoriesDisponibles) { %>
            <p role="alert">
                Aucune catégorie disponible. Ajoutez une catégorie avant de créer un événement.
            </p>
        <% } %>

        <form method="post" action="${pageContext.request.contextPath}/evenements">
            <p>
                <label for="titre">Titre</label><br>
                <input type="text" id="titre" name="titre" maxlength="150"
                       value="<%= texteHtml(request.getParameter("titre")) %>" required>
            </p>

            <p>
                <label for="idCategorie">Catégorie</label><br>
                <select id="idCategorie" name="idCategorie" required>
                    <option value="">Choisir une catégorie</option>
                    <% if (categoriesDisponibles) {
                           for (Categorie categorie : categories) {
                               boolean choisie =
                                       String.valueOf(categorie.getId()).equals(categorieChoisie);
                    %>
                        <option value="<%= categorie.getId() %>" <%= choisie ? "selected" : "" %>>
                            <%= texteHtml(categorie.getNom()) %>
                        </option>
                    <%     }
                       }
                    %>
                </select>
            </p>

            <p>
                <label for="description">Description</label><br>
                <textarea id="description" name="description" rows="4" cols="45"
                          maxlength="1000" required><%= texteHtml(request.getParameter("description")) %></textarea>
            </p>

            <p>
                <label for="lieu">Lieu</label><br>
                <input type="text" id="lieu" name="lieu" maxlength="150"
                       value="<%= texteHtml(request.getParameter("lieu")) %>" required>
            </p>

            <p>
                <label for="dateDebut">Date et heure de début</label><br>
                <input type="datetime-local" id="dateDebut" name="dateDebut"
                       value="<%= texteHtml(request.getParameter("dateDebut")) %>" required>
            </p>

            <p>
                <label for="capacite">Nombre de places</label><br>
                <input type="number" id="capacite" name="capacite" min="1" step="1"
                       value="<%= texteHtml(request.getParameter("capacite")) %>" required>
            </p>

            <button type="submit" <%= categoriesDisponibles ? "" : "disabled" %>>
                Enregistrer l’événement
            </button>
        </form>
    </main>
    <jsp:include page="/WEB-INF/vues/commun/footer.jsp" />
</body>
</html>
