<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.estn.servlets.Etudiant" %>

<jsp:useBean id="etudiant" class="com.estn.servlets.Etudiant" scope="request">
    <jsp:setProperty name="etudiant" property="*" />
</jsp:useBean>

<%
// Forward vers la servlet
RequestDispatcher dispatcher = request.getRequestDispatcher("/TraitementServlet");
dispatcher.forward(request, response);
%>