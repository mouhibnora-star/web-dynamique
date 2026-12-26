
<%@ page contentType="text/html; charset=UTF-8" %>

<html>
<head>
    <title>Fiche de salaire</title>
</head>
<body>

<%
    String nom = "Ahmed";

    double salaireBase = 5000;
    double prime = 800;
    double retenue = 300;

    double salaireBrut = salaireBase + prime;

    double salaireNet = salaireBrut - retenue;
%>

    <h1>Fiche de salaire</h1>

    <p>Nom de l'employé : <%= nom %></p>

    <p>Salaire de base : <%= salaireBase %> DH</p>

    <p>Prime : <%= prime %> DH</p>

    <p>Retenue : <%= retenue %> DH</p>

    <p>Salaire brut : <%= salaireBrut %> DH</p>

    <h2>Salaire net : <%= salaireNet %> DH</h2>

</body>
</html>
