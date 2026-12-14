<%@page contentType="text/html;charset=UTF-8" language="java" %>
<%!
  private String echapperHtml(String valeur) {
    if (valeur == null) return "";
    return valeur.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
        .replace("\"", "&quot;").replace("'", "&#39;");
  }
%>
<%
  String erreur = (String) request.getAttribute("erreur");
  String nom = (String) request.getAttribute("nom");
  String prenom = (String) request.getAttribute("prenom");
  String dateNaissance = (String) request.getAttribute("dateNaissance");
  String sexe = (String) request.getAttribute("sexe");
  String telephone = (String) request.getAttribute("telephone");
  String email = (String) request.getAttribute("email");
  String adresse = (String) request.getAttribute("adresse");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:wght@500;700&family=Figtree:wght@400;500&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/app.css">
  <title>Nouveau patient &ndash; AppM&eacute;dicale</title>
</head>
<body>
  <header class="topbar">
    <a class="brand" href="<%= request.getContextPath() %>/patient">
      <svg viewBox="0 0 24 24" width="22" height="22" aria-hidden="true"><rect x="9" y="2" width="6" height="20" rx="1.5" fill="currentColor"/><rect x="2" y="9" width="20" height="6" rx="1.5" fill="currentColor"/></svg>
      AppM&eacute;dicale
    </a>
    <nav>
      <a href="<%= request.getContextPath() %>/patient" aria-current="page">Patients</a>
      <a href="<%= request.getContextPath() %>/">D&eacute;connexion</a>
    </nav>
  </header>

  <main class="container">
    <div class="page-head">
      <div>
        <h1>Nouveau patient</h1>
        <p>Renseignez les informations du dossier.</p>
      </div>
    </div>

    <% if (erreur != null) { %><p role="alert"><%= echapperHtml(erreur) %></p><% } %>
    <form class="form-card" action="<%= request.getContextPath() %>/patient/creer" method="post">
      <div class="form-grid">
        <div class="field">
          <label for="num">N&deg; de dossier</label>
          <input type="text" id="num" value="Attribu&eacute; apr&egrave;s enregistrement" readonly>
        </div>
        <div class="field">
          <label for="naissance">Date de naissance</label>
          <input type="date" id="naissance" name="personne.dateNaissance" value="<%= echapperHtml(dateNaissance) %>" required>
        </div>
        <div class="field">
          <label for="nom">Nom</label>
          <input type="text" id="nom" name="personne.nom" value="<%= echapperHtml(nom) %>" maxlength="100" autocomplete="family-name" required>
        </div>
        <div class="field">
          <label for="prenom">Pr&eacute;nom</label>
          <input type="text" id="prenom" name="personne.prenom" value="<%= echapperHtml(prenom) %>" maxlength="100" autocomplete="given-name" required>
        </div>
        <div class="field">
          <label for="sexe">Sexe</label>
        <select id="sexe" name="personne.sexe" required>
            <option value="">Choisir</option>
            <option value="1" <%= "1".equals(sexe) ? "selected" : "" %>>Masculin</option>
            <option value="2" <%= "2".equals(sexe) ? "selected" : "" %>>F&eacute;minin</option>
          </select>
        </div>
        <div class="field">
          <label for="tel">T&eacute;l&eacute;phone</label>
          <input type="tel" id="tel" name="personne.telephone" value="<%= echapperHtml(telephone) %>" maxlength="20" autocomplete="tel" required>
        </div>
        <div class="field">
          <label for="email">Adresse e-mail</label>
          <input type="email" id="email" name="personne.email" value="<%= echapperHtml(email) %>" maxlength="254" autocomplete="email">
        </div>
        <div class="field full">
          <label for="adresse">Adresse</label>
          <textarea id="adresse" name="personne.adresse" maxlength="255" autocomplete="street-address" required><%= echapperHtml(adresse) %></textarea>
        </div>
      </div>
      <div class="form-actions">
        <button type="submit" class="btn btn-primary">Enregistrer le patient</button>
        <a class="btn" href="<%= request.getContextPath() %>/patient">Annuler</a>
      </div>
    </form>
  </main>
</body>
</html>
