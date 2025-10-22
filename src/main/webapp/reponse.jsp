<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.estn.servlets.Etudiant"%>

<html>
<head>
<title>Résultat</title>
</head>
<body align="center">
	<h1>Résultat de la demande</h1>

	<jsp:useBean id="etudiant" type="com.estn.servlets.Etudiant"
		scope="request" />

	<p>
		Nom :
		<jsp:getProperty name="etudiant" property="nom" /></p>
	<p>
		Prénom :
		<jsp:getProperty name="etudiant" property="prenom" /></p>
	<p>
		Note :
		<jsp:getProperty name="etudiant" property="note" />
		/ 20
	</p>
</body>
</html>