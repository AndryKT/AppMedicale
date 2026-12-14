<%@page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.util.List"%>
<%@page import="model.Patient"%>

<%!
  private String echapperHtml(String valeur) {
    if (valeur == null) return "";
    return valeur.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
        .replace("\"", "&quot;").replace("'", "&#39;");
  }
%>
<%
    List<Patient> patients = (List<Patient>) request.getAttribute("patients");
    String recherche = (String) request.getAttribute("recherche");
    String message = (String) request.getAttribute("message");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:wght@500;700&family=Figtree:wght@400;500&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/app.css">
  <title>Patients &ndash; AppM&eacute;dicale</title>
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
        <h1>Patients</h1>
        <p><%= patients.size() %> dossier(s)</p>
      </div>
      <a class="btn btn-primary" href="<%= request.getContextPath() %>/patient/form">Ajouter un patient</a>
    </div>

    <% if (message != null) { %>
      <p role="status"><%= echapperHtml(message) %></p>
    <% } %>

    <form class="search" role="search" action="<%= request.getContextPath() %>/patient" method="get">
      <label for="q" class="sr-only" style="position:absolute;left:-9999px">Rechercher un patient</label>
      <input type="search" id="q" name="q" value="<%= echapperHtml(recherche) %>" placeholder="Rechercher par nom ou pr&eacute;nom">
      <button type="submit" class="btn">Rechercher</button>
    </form>

    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th>N&deg; dossier</th>
            <th>Nom</th>
            <th>Pr&eacute;nom</th>
            <th>N&eacute;(e) le</th>
            <th>T&eacute;l&eacute;phone</th>
            <th><span style="position:absolute;left:-9999px">Actions</span></th>
          </tr>
        </thead>
        <tbody>
        <% for (Patient patient : patients) { %>
          <tr>
            <td class="num">P-<%= patient.getId() %></td>
            <td><%= echapperHtml(patient.getNom()) %></td>
            <td><%= echapperHtml(patient.getPrenom()) %></td>
            <td><%= patient.getDateNaissance() %></td>
            <td><%= echapperHtml(patient.getTelephone()) %></td>
            <td class="row-actions">
              <a class="btn btn-small" href="<%= request.getContextPath() %>/patient/detail?id=<%= patient.getId() %>">Voir</a>
              <a class="btn btn-small" href="<%= request.getContextPath() %>/patient/modifier?id=<%= patient.getId() %>">Modifier</a>
              <button type="button" class="btn btn-small btn-link-danger" data-delete
                      data-id="<%= patient.getId() %>"
                      data-name="<%= echapperHtml(patient.getPrenom() + " " + patient.getNom()) %>">Supprimer</button>
            </td>
          </tr>
        <% if (patients.isEmpty()) { %>
          <tr><td colspan="6">Aucun patient trouv&eacute;.</td></tr>
        <% } %>
        <% } %>
          
        </tbody>
      </table>
    </div>
  </main>

  <!-- Confirmation de suppression -->
  <dialog id="confirm">
    <form method="post" action="<%= request.getContextPath() %>/patient/supprimer">
      <h2>Supprimer ce patient ?</h2>
      <p>Le dossier de <strong id="confirm-name"></strong> sera supprim&eacute; d&eacute;finitivement, avec ses ant&eacute;c&eacute;dents.</p>
      <input type="hidden" name="id" id="delete-id">
      <div class="actions">
        <button type="button" class="btn" id="cancel">Annuler</button>
        <button type="submit" class="btn btn-danger">Supprimer le patient</button>
      </div>
    </form>
  </dialog>

  <script>
    const dialog = document.getElementById('confirm');
    document.querySelectorAll('[data-delete]').forEach(btn => {
      btn.addEventListener('click', () => {
        document.getElementById('confirm-name').textContent = btn.dataset.name;
        document.getElementById('delete-id').value = btn.dataset.id;
        dialog.showModal();
      });
    });
    document.getElementById('cancel').addEventListener('click', () => dialog.close());
  </script>
</body>
</html>
