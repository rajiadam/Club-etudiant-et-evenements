<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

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

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter un membre</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/vues/commun/header.jsp" />
    <main>
        <h1>Ajouter un membre</h1>

        <% if (request.getAttribute("erreur") != null) { %>
            <p role="alert"><%= texteHtml((String) request.getAttribute("erreur")) %></p>
        <% } %>

        <form method="post" action="${pageContext.request.contextPath}/membres">
            <p>
                <label for="prenom">Prénom</label><br>
                <input type="text" id="prenom" name="prenom"
                       maxlength="80" autocomplete="given-name"
                       value="<%= texteHtml(request.getParameter("prenom")) %>"
                       required>
            </p>

            <p>
                <label for="nom">Nom</label><br>
                <input type="text" id="nom" name="nom"
                       maxlength="80" autocomplete="family-name"
                       value="<%= texteHtml(request.getParameter("nom")) %>"
                       required>
            </p>

            <p>
                <label for="courriel">Courriel</label><br>
                <input type="email" id="courriel" name="courriel"
                       maxlength="160" autocomplete="email"
                       value="<%= texteHtml(request.getParameter("courriel")) %>"
                       required>
            </p>

            <button type="submit">Enregistrer le membre</button>
        </form>

        <p>
            <a href="${pageContext.request.contextPath}/membres">
                Retour à la liste des membres
            </a>
        </p>
    </main>
    <jsp:include page="/WEB-INF/vues/commun/footer.jsp" />
</body>
</html>
