<%@page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String login = (String) request.getAttribute("login");
    out.println("utilisateur conncter:" + request.getSession().getAttribute("utilisateurConnecte"));
%>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <title>Accueil &ndash; AppM&eacute;dicale</title>
 <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/app.css">

</head>
<body>
  <main>
    <h1>Bienvenue</h1>
    <p>Connexion r&eacute;ussie pour <%= login == null ? "" : login %>.</p>
    <p>Votre compte est actif.</p>
    <p><a href="<%= request.getContextPath() %>/patient">Acc&eacute;der &agrave; la liste des patients</a></p>
  </main>
</body>
</html>
