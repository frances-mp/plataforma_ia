<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    // Invalidamos y borramos toda la sesión activa
    if (session != null) {
        session.invalidate();
    }
    
    // Redirigimos al inicio de la plataforma
    response.sendRedirect("index.jsp");
%>