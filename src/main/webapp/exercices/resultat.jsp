<%@ page
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
%>
<%
    request.setCharacterEncoding("UTF-8");

    String nom = request.getParameter("nom");
    String age = request.getParameter("age");

    String nomSafe = (nom == null)
        ? ""
        : nom
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;");

    String ageSafe = (age == null)
        ? ""
        : age
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Résultat</title>
</head>
<body>
    <h1>Informations reçues</h1>

    <p>Bonjour : <%= nomSafe %></p>
    <p>Votre âge : <%= ageSafe %></p>
</body>
</html>
