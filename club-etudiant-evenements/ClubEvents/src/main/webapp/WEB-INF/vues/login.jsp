<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion au club étudiant</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <main>
        <h1>Connexion au club étudiant</h1>

        <p role="alert">${requestScope.erreur}</p>

        <form method="post" action="${pageContext.request.contextPath}/login">
            <p>
                <label for="identifiant">Identifiant</label><br>
                <input type="text"
                       id="identifiant"
                       name="identifiant"
                       autocomplete="username"
                       required>
            </p>

            <p>
                <label for="motDePasse">Mot de passe</label><br>
                <input type="password"
                       id="motDePasse"
                       name="motDePasse"
                       autocomplete="current-password"
                       required>
            </p>

            <button type="submit">Se connecter</button>
        </form>
    </main>
</body>
</html>
