<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
    if (session.getAttribute("adminLogueado") == null || !"Administrador".equalsIgnoreCase((String) session.getAttribute("rolUsuario"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    String mensaje = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String titulo = request.getParameter("titulo");
        String nivel = request.getParameter("nivel");
        String leccion = request.getParameter("leccion");
        String contenido = request.getParameter("contenido_completo");

        Connection conn = null;
        PreparedStatement ps = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false", "root", "");
            ps = conn.prepareStatement("INSERT INTO guias (titulo, nivel, leccion, contenido_completo) VALUES (?, ?, ?, ?)");
            ps.setString(1, titulo);
            ps.setString(2, nivel);
            ps.setString(3, leccion);
            ps.setString(4, contenido);
            ps.executeUpdate();
            response.sendRedirect("guias.jsp");
            return;
        } catch (Exception e) {
            mensaje = "Error al guardar: " + e.getMessage();
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Nueva Guía - Panel Admin</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body { background-color: var(--ecco-negro); color: var(--ecco-celeste); font-family: 'Segoe UI', sans-serif; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; }
        .form-card { width: 100%; max-width: 600px; background: var(--ecco-verde-oscuro); padding: 30px; border-radius: 12px; border: 1px solid var(--ecco-border); box-shadow: 0 10px 30px rgba(0,0,0,0.6); }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-weight: 600; margin-bottom: 5px; color: var(--ecco-celeste); }
        input, select, textarea { width: 100%; padding: 10px; background: var(--ecco-negro); border: 1px solid var(--ecco-border); color: var(--ecco-celeste); border-radius: 6px; outline: none; }
        textarea { resize: vertical; height: 120px; }
        .btn-guardar { background: var(--ecco-azul-cielo); color: var(--ecco-negro); padding: 11px; border: none; border-radius: 6px; font-weight: bold; cursor: pointer; width: 100%; }
        .btn-guardar:hover { background: #85B8DE; }
    </style>
</head>
<body>
    <div class="form-card">
        <h2 style="margin-bottom: 20px; color: var(--ecco-celeste);"><i class="fa-solid fa-plus-circle"></i> Agregar Nueva Guía</h2>
        <% if (!mensaje.isEmpty()) { %><p style="color: #ff9999;"><%= mensaje %></p><% } %>
        <form method="POST">
            <div class="form-group">
                <label>Título de la Guía</label>
                <input type="text" name="titulo" required>
            </div>
            <div class="form-group">
                <label>Nivel</label>
                <select name="nivel">
                    <option value="basico">Básico</option>
                    <option value="intermedio">Intermedio</option>
                </select>
            </div>
            <div class="form-group">
                <label>Lección Breve (Resumen tarjeta)</label>
                <input type="text" name="leccion" required>
            </div>
            <div class="form-group">
                <label>Contenido Completo (Modal)</label>
                <textarea name="contenido_completo" required></textarea>
            </div>
            <button type="submit" class="btn-guardar">GUARDAR GUÍA</button>
        </form>
        <div style="text-align: center; margin-top: 15px;">
            <a href="guias.jsp" style="color: #C2D0B6; text-decoration: none; font-size: 0.85rem;">← Cancelar y Volver</a>
        </div>
    </div>
</body>
</html>