<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    // Invalidamos y borramos toda la sesión activa
    if (session != null) {
        session.invalidate();
    }
    
    // Prevenir almacenamiento en caché del navegador (Evita que el botón "Atrás" muestre datos protegidos)
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); 
    response.setHeader("Pragma", "no-cache"); 
    response.setDateHeader("Expires", 0); 
    
    // Redirigimos al inicio de la plataforma o al login
    response.sendRedirect("login.jsp");
%>