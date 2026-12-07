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
</head>
<body class="page-form">
    <header>
        <nav>
            <div class="header-brand">
                <img src="img/logo.png" alt="Logo" class="header-logo">
                <h1>Plataforma WEB de Aprendizaje, Tips y Normatividades para la IA Generativa y Agéntica</h1>
            </div>
            <a href="guias.jsp" class="btn-regresar"><i class="fa-solid fa-arrow-left" style="margin-right: 6px;"></i> Volver a Guías</a>
        </nav>
    </header>

    <main>
        <div class="form-card">
            <h2 style="margin-bottom: 20px; color: #FFFFFF;"><i class="fa-solid fa-plus-circle"></i> Agregar Nueva Guía</h2>
            <% if (!mensaje.isEmpty()) { %><div class="error"><%= mensaje %></div><% } %>
            <form method="POST">
                <div class="form-group" style="margin-bottom: 15px;">
                    <label>Título de la Guía</label>
                    <input type="text" name="titulo" maxlength="100" oninput="if(this.value.length >= 100) { alert('Este campo está limitado a 100 caracteres'); }" required>
                </div>
                <div class="form-group" style="margin-bottom: 15px;">
                    <label>Nivel</label>
                    <select name="nivel" class="filter-select">
                        <option value="basico">Básico</option>
                        <option value="intermedio">Intermedio</option>
                    </select>
                </div>
                <div class="form-group" style="margin-bottom: 15px;">
                    <label>Lección Breve (Resumen tarjeta)</label>
                    <input type="text" name="leccion" maxlength="255" oninput="if(this.value.length >= 255) { alert('Este campo está limitado a 255 caracteres'); }" required>
                </div>
                <div class="form-group" style="margin-bottom: 20px;">
                    <label>Contenido Completo (Modal)</label>
                    <textarea name="contenido_completo" maxlength="500" oninput="if(this.value.length >= 500) { alert('Este campo está limitado a 500 caracteres'); }" required></textarea>
                </div>
                <button type="submit" class="btn-guardar">GUARDAR GUÍA</button>
            </form>
            <div style="text-align: center; margin-top: 15px;">
                <a href="guias.jsp" style="color: var(--ecco-celeste); text-decoration: none; font-size: 0.85rem;">← Cancelar y Volver</a>
            </div>
        </div>
    </main>

    <footer>
        <div class="footer-content">
            <p>&copy; 2026 Todos los derechos reservados. Uso académico e institucional.</p>
        </div>
    </footer>
</body>
</html>