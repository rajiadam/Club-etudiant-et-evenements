<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Club étudiant — EST Khénifra</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="accueil">

<header>
    <nav>
        <a class="logo" href="${pageContext.request.contextPath}/">Club étudiant</a>
        <a href="${pageContext.request.contextPath}/evenements">Événements</a>
        <a href="${pageContext.request.contextPath}/login">Se connecter</a>
    </nav>
</header>

<main>

    <!-- ===== Hero ===== -->
    <section class="hero">

        <!-- formes décoratives qui flottent -->
        <div class="formes" aria-hidden="true">
            <svg class="f1" viewBox="0 0 50 50"><circle cx="25" cy="25" r="22" fill="#9aab6b"/></svg>
            <svg class="f2" viewBox="0 0 60 60"><path d="M30 4l26 48H4z" fill="#c18b4b"/></svg>
            <svg class="f3" viewBox="0 0 40 40"><rect x="4" y="4" width="32" height="32" rx="6" fill="#4c9c9c"/></svg>
            <svg class="f4" viewBox="0 0 120 30"><path d="M4 15c12-14 24 14 36 0s24 14 36 0 24 14 36 0" fill="none" stroke="#4c9c9c" stroke-width="6" stroke-linecap="round"/></svg>
            <svg class="f5" viewBox="0 0 40 40"><path d="M20 2l5 13h13l-10 8 4 14-12-8-12 8 4-14L2 15h13z" fill="#d6b46a"/></svg>
            <svg class="f6" viewBox="0 0 60 60"><circle cx="30" cy="30" r="24" fill="none" stroke="#9aab6b" stroke-width="7"/></svg>
        </div>

        <div class="conteneur">
            <div>
                <h1>Tout ce qui se passe au club, au même endroit.</h1>
                <p>Ateliers, tournois, rencontres : consulte les événements à venir
                   et réserve ta place avant que l'événement soit complet.</p>
                <div class="actions">
                    <a class="bouton secondaire" href="${pageContext.request.contextPath}/evenements">Voir les événements</a>
                    <a class="bouton clair" href="${pageContext.request.contextPath}/login">Se connecter</a>
                </div>
            </div>
        </div>
    </section>

    <!-- ===== Catégories qui défilent ===== -->
    <section class="bandeau" aria-label="Catégories d'événements">
        <div class="piste">
            <ul>
                    <li class="c-cobalt"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M8 8l-4 4 4 4M16 8l4 4-4 4M13 6l-2 12"/></svg>Informatique</li>
                    <li class="c-rose"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="8" width="14" height="11" rx="2"/><path d="M12 4v4M9 13h.01M15 13h.01M9 16h6"/></svg>Robotique</li>
                    <li class="c-jaune"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="8"/><path d="M4 12h16M12 4c3 3 3 13 0 16M12 4c-3 3-3 13 0 16"/></svg>Sport</li>
                    <li class="c-menthe"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M9 18V6l10-2v12"/><circle cx="7" cy="18" r="2"/><circle cx="17" cy="16" r="2"/></svg>Musique</li>
                    <li class="c-orange"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 5h14v6a7 7 0 0 1-14 0z"/><path d="M9 10h.01M15 10h.01M9 14c2 1.5 4 1.5 6 0"/></svg>Théâtre</li>
                    <li class="c-violet"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M9 18h6M10 21h4M12 3a6 6 0 0 0-3 11v2h6v-2a6 6 0 0 0-3-11z"/></svg>Entrepreneuriat</li>
                    <li class="c-menthe"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 19c0-8 6-14 14-14 0 8-6 14-14 14zM5 19l7-7"/></svg>Environnement</li>
                    <li class="c-cobalt"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="7" width="18" height="13" rx="2"/><circle cx="12" cy="13" r="3.5"/><path d="M8 7l2-3h4l2 3"/></svg>Photographie</li>
                    <li class="c-jaune"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 5h6a2 2 0 0 1 2 2v13a2 2 0 0 0-2-2H4zM20 5h-6a2 2 0 0 0-2 2v13a2 2 0 0 1 2-2h6z"/></svg>Lecture</li>
                    <li class="c-rose"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 20s-7-4.5-7-10a4 4 0 0 1 7-2.5A4 4 0 0 1 19 10c0 5.5-7 10-7 10z"/></svg>Solidarité</li>
            </ul>
            <ul aria-hidden="true">
                    <li class="c-cobalt"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M8 8l-4 4 4 4M16 8l4 4-4 4M13 6l-2 12"/></svg>Informatique</li>
                    <li class="c-rose"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="8" width="14" height="11" rx="2"/><path d="M12 4v4M9 13h.01M15 13h.01M9 16h6"/></svg>Robotique</li>
                    <li class="c-jaune"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="8"/><path d="M4 12h16M12 4c3 3 3 13 0 16M12 4c-3 3-3 13 0 16"/></svg>Sport</li>
                    <li class="c-menthe"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M9 18V6l10-2v12"/><circle cx="7" cy="18" r="2"/><circle cx="17" cy="16" r="2"/></svg>Musique</li>
                    <li class="c-orange"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 5h14v6a7 7 0 0 1-14 0z"/><path d="M9 10h.01M15 10h.01M9 14c2 1.5 4 1.5 6 0"/></svg>Théâtre</li>
                    <li class="c-violet"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M9 18h6M10 21h4M12 3a6 6 0 0 0-3 11v2h6v-2a6 6 0 0 0-3-11z"/></svg>Entrepreneuriat</li>
                    <li class="c-menthe"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 19c0-8 6-14 14-14 0 8-6 14-14 14zM5 19l7-7"/></svg>Environnement</li>
                    <li class="c-cobalt"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="7" width="18" height="13" rx="2"/><circle cx="12" cy="13" r="3.5"/><path d="M8 7l2-3h4l2 3"/></svg>Photographie</li>
                    <li class="c-jaune"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 5h6a2 2 0 0 1 2 2v13a2 2 0 0 0-2-2H4zM20 5h-6a2 2 0 0 0-2 2v13a2 2 0 0 1 2-2h6z"/></svg>Lecture</li>
                    <li class="c-rose"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 20s-7-4.5-7-10a4 4 0 0 1 7-2.5A4 4 0 0 1 19 10c0 5.5-7 10-7 10z"/></svg>Solidarité</li>
            </ul>
        </div>
    </section>

    <!-- ===== Comment s'inscrire ===== -->
    <section class="etapes">
        <div class="conteneur">
            <h2>S'inscrire à un événement</h2>
            <ol>
                <li>
                    <div class="icone"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="8" r="4"/><path d="M4 21c0-4 4-7 8-7s8 3 8 7"/></svg></div>
                    <h3>Connecte-toi</h3>
                    <p>Avec l'identifiant et le mot de passe de ton compte membre.</p>
                </li>
                <li>
                    <div class="icone"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M3 10h18M8 3v4M16 3v4M8 14h3"/></svg></div>
                    <h3>Choisis un événement</h3>
                    <p>La liste montre le lieu, la date et le nombre de places.</p>
                </li>
                <li>
                    <div class="icone"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 9V6a1 1 0 0 1 1-1h16a1 1 0 0 1 1 1v3a3 3 0 0 0 0 6v3a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1v-3a3 3 0 0 0 0-6z"/><path d="M9 12l2 2 4-4"/></svg></div>
                    <h3>Réserve ta place</h3>
                    <p>Si l'événement est complet ou si tu es déjà inscrit, tu le vois tout de suite.</p>
                </li>
            </ol>
        </div>
    </section>

    <!-- ===== Appel final ===== -->
    <div class="conteneur">
        <section class="appel">
            <div>
                <h2>Les places partent vite.</h2>
                <p>Certains ateliers n'ont que quelques places : regarde la liste dès maintenant.</p>
            </div>
            <a class="bouton" href="${pageContext.request.contextPath}/evenements">Voir les événements</a>
        </section>
    </div>

</main>

<footer>Club étudiant · École Supérieure de Technologie de Khénifra</footer>

</body>
</html>
