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
        String descripcion = request.getParameter("descripcion_tip");
        String prompt = request.getParameter("ejemplo_prompt");

        Connection conn = null;
        PreparedStatement ps = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false", "root", "");
            ps = conn.prepareStatement("INSERT INTO tips (titulo, descripcion_tip, ejemplo_prompt) VALUES (?, ?, ?)");
            ps.setString(1, titulo);
            ps.setString(2, descripcion);
            ps.setString(3, prompt);
            ps.executeUpdate();
            response.sendRedirect("tips.jsp");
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
    <title>Nuevo Tip - Panel Admin</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body { background-color: var(--ecco-negro); color: var(--ecco-celeste); font-family: 'Segoe UI', sans-serif; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; }
        .form-card { width: 100%; max-width: 600px; background: var(--ecco-verde-oscuro); padding: 30px; border-radius: 12px; border: 1px solid var(--ecco-border); box-shadow: 0 10px 30px rgba(0,0,0,0.6); }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-weight: 600; margin-bottom: 5px; color: var(--ecco-celeste); }
        input, textarea { width: 100%; padding: 10px; background: var(--ecco-negro); border: 1px solid var(--ecco-border); color: var(--ecco-celeste); border-radius: 6px; outline: none; }
        textarea { resize: vertical; height: 100px; }
        .btn-guardar { background: var(--ecco-azul-cielo); color: var(--ecco-negro); padding: 11px; border: none; border-radius: 6px; font-weight: bold; cursor: pointer; width: 100%; }
        .btn-guardar:hover { background: #85B8DE; }
    </style>
</head>
<body>
    <div class="form-card">
        <h2 style="margin-bottom: 20px; color: var(--ecco-celeste);"><i class="fa-solid fa-lightbulb"></i> Agregar Nuevo Tip o Prompt</h2>
        <% if (!mensaje.isEmpty()) { %><p style="color: #ff9999;"><%= mensaje %></p><% } %>
        <form method="POST">
            <div class="form-group">
                <label>Título del Tip</label>
                <input type="text" name="titulo" required>
            </div>
            <div class="form-group">
                <label>Descripción</label>
                <textarea name="descripcion_tip" required></textarea>
            </div>
            <div class="form-group">
                <label>Ejemplo de Prompt (Código)</label>
                <textarea name="ejemplo_prompt" required></textarea>
            </div>
            <button type="submit" class="btn-guardar">GUARDAR TIP</button>
        </form>
        <div style="text-align: center; margin-top: 15px;">
            <a href="tips.jsp" style="color: #C2D0B6; text-decoration: none; font-size: 0.85rem;">← Cancelar y Volver</a>
        </div>
    </div>
</body>
</html>