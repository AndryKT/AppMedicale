<%@page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="model.Patient"%>
<%!
  private String echapperHtml(String valeur) {
    if (valeur == null) return "";
    return valeur.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
        .replace("\"", "&quot;").replace("'", "&#39;");
  }
%>
<%
  Patient patient = (Patient) request.getAttribute("patient");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:wght@500;700&family=Figtree:wght@400;500&display=swap" rel="stylesheet">
 <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/app.css">
  <title>Fiche patient &ndash; AppM&eacute;dicale</title>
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
        <h1><%= echapperHtml(patient.getPrenom()) %> <%= echapperHtml(patient.getNom()) %></h1>
        <p>Dossier P-<%= patient.getId() %></p>
      </div>
      <div class="actions">
        <a class="btn" href="<%= request.getContextPath() %>/patient">Retour &agrave; la liste</a>
        <a class="btn btn-primary" href="<%= request.getContextPath() %>/patient/modifier?id=<%= patient.getId() %>">Modifier</a>
      </div>
    </div>

    <dl class="detail">
      <dt>Nom</dt><dd><%= echapperHtml(patient.getNom()) %></dd>
      <dt>Pr&eacute;nom</dt><dd><%= echapperHtml(patient.getPrenom()) %></dd>
      <dt>Date de naissance</dt><dd><%= patient.getDateNaissance() %></dd>
      <dt>Sexe</dt><dd><%= "M".equals(patient.getSexe()) ? "Masculin" : "F&eacute;minin" %></dd>
      <dt>T&eacute;l&eacute;phone</dt><dd><%= echapperHtml(patient.getTelephone()) %></dd>
      <dt>Adresse e-mail</dt><dd><%= echapperHtml(patient.getEmail()) %></dd>
      <dt>Adresse</dt><dd><%= echapperHtml(patient.getAdresse()) %></dd>
      <dt>QR Code</dt>
      <dd>
        <img
          src="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}/qrcodes/patient_${patient.getId()}_${patient.getNom()}/qrcode.png"
          alt="QR Code du patient"
          width="200"
          height="200"
        />
      </dd>
    </dl>
    

    
  </main>
</body>
</html>