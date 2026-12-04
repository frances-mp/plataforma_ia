<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    boolean sesionActiva = session.getAttribute("adminLogueado") != null && (Boolean) session.getAttribute("adminLogueado");
    if (!sesionActiva) {
        response.sendRedirect("login.jsp");
        return;
    }

    String correoActual = (String) session.getAttribute("correoAdmin");
    String rolUsuario = (String) session.getAttribute("rolUsuario");
    if (rolUsuario == null) rolUsuario = "Usuario General";

    boolean esAdminPrincipal = rolUsuario.equalsIgnoreCase("Administrador") || (correoActual != null && correoActual.equalsIgnoreCase("admin@plataforma.ia"));

    String tab = request.getParameter("tab");
    if (tab == null || (!tab.equals("guias") && !tab.equals("tips") && !tab.equals("consejos") && !tab.equals("normatividades"))) {
        tab = "tips";
    }

    String url = "jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false";
    Connection conn = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection(url, "root", "");
    } catch (Exception e) {}

    if (request.getParameter("logout") != null) {
        session.invalidate();
        if (conn != null) try { conn.close(); } catch(Exception e) {}
        response.sendRedirect("index.jsp");
        return;
    }

    if (esAdminPrincipal && "POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("accion") != null) {
        String accion = request.getParameter("accion");
        String idReg = request.getParameter("id_reg");
        PreparedStatement ps = null;
        String errorSql = "";

        try {
            if ("tips".equals(tab)) {
                String titulo = request.getParameter("titulo");
                String desc = request.getParameter("descripcion_tip");
                String prompt = request.getParameter("ejemplo_prompt");
                if ("crear".equals(accion)) {
                    ps = conn.prepareStatement("INSERT INTO tips (titulo, descripcion_tip, consejo, ejemplo_prompt, id_categoria, id_admin) VALUES (?, ?, 'Consejo institucional', ?, 1, 1)");
                    ps.setString(1, titulo);
                    ps.setString(2, desc);
                    ps.setString(3, prompt);
                } else {
                    ps = conn.prepareStatement("UPDATE tips SET titulo = ?, descripcion_tip = ?, ejemplo_prompt = ? WHERE id_tip = ?");
                    ps.setString(1, titulo);
                    ps.setString(2, desc);
                    ps.setString(3, prompt);
                    ps.setString(4, idReg);
                }
                ps.executeUpdate();

            } else if ("guias".equals(tab)) {
                String nivel = request.getParameter("nivel");
                String titulo = request.getParameter("titulo");
                String leccion = request.getParameter("leccion");
                String completo = request.getParameter("contenido_completo");
                if ("crear".equals(accion)) {
                    ps = conn.prepareStatement("INSERT INTO guias (nivel, titulo, leccion, contenido_completo) VALUES (?, ?, ?, ?)");
                    ps.setString(1, nivel);
                    ps.setString(2, titulo);
                    ps.setString(3, leccion);
                    ps.setString(4, completo);
                } else {
                    ps = conn.prepareStatement("UPDATE guias SET nivel = ?, titulo = ?, leccion = ?, contenido_completo = ? WHERE id_guia = ?");
                    ps.setString(1, nivel);
                    ps.setString(2, titulo);
                    ps.setString(3, leccion);
                    ps.setString(4, completo);
                    ps.setString(5, idReg);
                }
                ps.executeUpdate();

            } else if ("consejos".equals(tab)) {
                String titulo = request.getParameter("titulo");
                String contenido = request.getParameter("contenido_consejo");
                if ("crear".equals(accion)) {
                    ps = conn.prepareStatement("INSERT INTO consejos (titulo, contenido_consejo) VALUES (?, ?)");
                    ps.setString(1, titulo);
                    ps.setString(2, contenido);
                } else {
                    ps = conn.prepareStatement("UPDATE consejos SET titulo = ?, contenido_consejo = ? WHERE id_consejo = ?");
                    ps.setString(1, titulo);
                    ps.setString(2, contenido);
                    ps.setString(3, idReg);
                }
                ps.executeUpdate();

            } else if ("normatividades".equals(tab)) {
                String tipo = request.getParameter("tipo_norma");
                String titulo = request.getParameter("titulo");
                String doc = request.getParameter("documento");
                if ("crear".equals(accion)) {
                    ps = conn.prepareStatement("INSERT INTO normatividades (tipo_norma, titulo, documento, fecha_actualizacion, id_admin) VALUES (?, ?, ?, CURDATE(), 1)");
                    ps.setString(1, tipo);
                    ps.setString(2, titulo);
                    ps.setString(3, doc);
                } else {
                    ps = conn.prepareStatement("UPDATE normatividades SET tipo_norma = ?, titulo = ?, documento = ?, fecha_actualizacion = CURDATE() WHERE id_normatividad = ?");
                    ps.setString(1, tipo);
                    ps.setString(2, titulo);
                    ps.setString(3, doc);
                    ps.setString(4, idReg);
                }
                ps.executeUpdate();
            }
        } catch (Exception e) {
            errorSql = e.getMessage();
        } finally {
            if (ps != null) try { ps.close(); } catch(Exception e) {}
            if (conn != null) try { conn.close(); } catch(Exception e) {}
        }

        if (!errorSql.isEmpty()) {
            response.setContentType("text/html;charset=UTF-8");
            out.println("<div style='background: #ffebee; color: #c62828; padding: 20px; margin: 30px; border: 1px solid #ef9a9a; border-radius: 8px; font-family: sans-serif;'>");
            out.println("<h3>❌ Error al intentar guardar en la Base de Datos:</h3>");
            out.println("<p><strong>Detalle técnico:</strong> " + errorSql + "</p>");
            out.println("<br><a href='admin_panel.jsp?tab=" + tab + "' style='background: #c62828; color: white; padding: 10px 15px; text-decoration: none; border-radius: 4px;'>Regresar al Panel</a>");
            out.println("</div>");
            return;
        }

        response.sendRedirect("admin_panel.jsp?tab=" + tab);
        return;
    }

    if (esAdminPrincipal && request.getParameter("eliminar") != null) {
        PreparedStatement ps = null;
        String sqlDelete = "";
        if ("tips".equals(tab)) sqlDelete = "DELETE FROM tips WHERE id_tip = ?";
        else if ("guias".equals(tab)) sqlDelete = "DELETE FROM guias WHERE id_guia = ?";
        else if ("consejos".equals(tab)) sqlDelete = "DELETE FROM consejos WHERE id_consejo = ?";
        else if ("normatividades".equals(tab)) sqlDelete = "DELETE FROM normatividades WHERE id_normatividad = ?";

        try {
            ps = conn.prepareStatement(sqlDelete);
            ps.setString(1, request.getParameter("eliminar"));
            ps.executeUpdate();
        } catch (Exception e) {
        } finally {
            if (ps != null) try { ps.close(); } catch(Exception e) {}
            if (conn != null) try { conn.close(); } catch(Exception e) {}
        }
        response.sendRedirect("admin_panel.jsp?tab=" + tab);
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel de Administración - Plataforma IA</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        /* Estilos específicos integrados para el Header unificado */
        header {
            background-color: var(--ecco-verde-oscuro);
            border-bottom: 1px solid var(--ecco-border);
            padding: 12px 25px;
        }

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1250px;
            margin: 0 auto;
        }

        .header-brand {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .header-logo {
            width: 38px;
            height: auto;
            border-radius: 6px;
            mix-blend-mode: lighten;
            filter: drop-shadow(0 0 8px rgba(108, 166, 205, 0.4));
        }

        nav h1 {
            color: var(--ecco-celeste);
            font-size: 0.92rem;
            font-weight: 600;
            line-height: 1.2;
        }

        nav a {
            color: var(--ecco-celeste);
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: bold;
            white-space: nowrap;
            margin-left: 20px;
        }
        nav a:hover {
            color: var(--ecco-azul-cielo);
        }
    </style>
</head>
<body class="page-interna">

    <!-- Fondo unificado (Parallax y Retícula) -->
    <div class="parallax-bg"></div>
    <div class="parallax-grid"></div>

    <!-- Header unificado con Logotipo y Título Completo -->
    <header>
        <nav>
            <div class="header-brand">
                <img src="img/logo.png" alt="Logo" class="header-logo">
                <h1>Plataforma WEB de Aprendizaje, Tips y Normatividades para la IA Generativa y Agéntica</h1>
            </div>
            <a href="index.jsp">← Volver al Inicio</a>
        </nav>
    </header>

    <div class="container container-admin">
        <div class="header-bar">
            <div>
                <h2>Panel de Administración (CRUD Integral)</h2>
                <p style="color: #A8B89E; font-size: 0.9rem; margin-top: 6px;">
                    Usuario: <strong style="color: var(--ecco-celeste);"><%= session.getAttribute("nombreAdmin") %></strong> 
                    (<span style="color: var(--ecco-azul-cielo);"><%= rolUsuario %></span> <%= esAdminPrincipal ? "- Control Total" : "- Solo Lectura" %>)
                </p>
            </div>
            <div>
                <a href="index.jsp" class="btn btn-secondary" style="margin-right: 10px;">Ver Sitio Web</a>
                <a href="admin_panel.jsp?logout=true" class="btn btn-danger">Cerrar Sesión</a>
            </div>
        </div>

        <div class="admin-tabs">
            <a href="admin_panel.jsp?tab=guias" class="tab-btn <%= "guias".equals(tab) ? "active" : "" %>">
                <i class="fa-solid fa-book-open"></i> Guías
            </a>
            <a href="admin_panel.jsp?tab=tips" class="tab-btn <%= "tips".equals(tab) ? "active" : "" %>">
                <i class="fa-solid fa-bolt"></i> Tips y Prompts
            </a>
            <a href="admin_panel.jsp?tab=consejos" class="tab-btn <%= "consejos".equals(tab) ? "active" : "" %>">
                <i class="fa-solid fa-lightbulb"></i> Consejos
            </a>
            <a href="admin_panel.jsp?tab=normatividades" class="tab-btn <%= "normatividades".equals(tab) ? "active" : "" %>">
                <i class="fa-solid fa-scale-balanced"></i> Normatividades
            </a>
        </div>

        <% if (esAdminPrincipal) { 
            String editId = request.getParameter("edit_id");
            String accionForm = (editId != null) ? "editar" : "crear";
            String v1 = "", v2 = "", v3 = "", v4 = "";

            if (editId != null && conn != null) {
                PreparedStatement psE = null;
                ResultSet rsE = null;
                try {
                    if ("tips".equals(tab)) {
                        psE = conn.prepareStatement("SELECT * FROM tips WHERE id_tip = ?");
                        psE.setString(1, editId);
                        rsE = psE.executeQuery();
                        if (rsE.next()) { v1 = rsE.getString("titulo"); v2 = rsE.getString("descripcion_tip"); v3 = rsE.getString("ejemplo_prompt"); }
                    } else if ("guias".equals(tab)) {
                        psE = conn.prepareStatement("SELECT * FROM guias WHERE id_guia = ?");
                        psE.setString(1, editId);
                        rsE = psE.executeQuery();
                        if (rsE.next()) { v1 = rsE.getString("nivel"); v2 = rsE.getString("titulo"); v3 = rsE.getString("leccion"); v4 = rsE.getString("contenido_completo"); }
                    } else if ("consejos".equals(tab)) {
                        psE = conn.prepareStatement("SELECT * FROM consejos WHERE id_consejo = ?");
                        psE.setString(1, editId);
                        rsE = psE.executeQuery();
                        if (rsE.next()) { v1 = rsE.getString("titulo"); v2 = rsE.getString("contenido_consejo"); }
                    } else if ("normatividades".equals(tab)) {
                        psE = conn.prepareStatement("SELECT * FROM normatividades WHERE id_normatividad = ?");
                        psE.setString(1, editId);
                        rsE = psE.executeQuery();
                        if (rsE.next()) { v1 = rsE.getString("tipo_norma"); v2 = rsE.getString("titulo"); v3 = rsE.getString("documento"); }
                    }
                } catch (Exception e) {
                } finally {
                    if (rsE != null) try { rsE.close(); } catch(Exception e) {}
                    if (psE != null) try { psE.close(); } catch(Exception e) {}
                }
            }
        %>
            <h3 style="color: var(--ecco-celeste); font-size: 1.1rem; margin-bottom: 12px;">
                <%= editId != null ? "Modificar Registro en " : "Agregar Nuevo Registro en " %><%= tab.toUpperCase() %>
            </h3>

            <form method="POST" action="admin_panel.jsp?tab=<%= tab %>" accept-charset="UTF-8" style="background: var(--ecco-verde-oscuro); padding: 25px; border-radius: 10px; border: 1px solid var(--ecco-border); margin-bottom: 35px;">
                <input type="hidden" name="accion" value="<%= accionForm %>">
                <% if (editId != null) { %><input type="hidden" name="id_reg" value="<%= editId %>"><% } %>

                <% if ("tips".equals(tab)) { %>
                    <input type="text" name="titulo" class="form-control" placeholder="Título del tip" value="<%= v1 != null ? v1 : "" %>" required>
                    <input type="text" name="descripcion_tip" class="form-control" placeholder="Descripción breve de uso" value="<%= v2 != null ? v2 : "" %>" required>
                    <textarea name="ejemplo_prompt" class="form-control" placeholder="Texto del prompt copiable" rows="3" required><%= v3 != null ? v3 : "" %></textarea>

                <% } else if ("guias".equals(tab)) { %>
                    <select name="nivel" class="form-control" required>
                        <option value="basico" <%= "basico".equalsIgnoreCase(v1) ? "selected" : "" %>>Nivel: Básico</option>
                        <option value="intermedio" <%= "intermedio".equalsIgnoreCase(v1) ? "selected" : "" %>>Nivel: Intermedio</option>
                    </select>
                    <input type="text" name="titulo" class="form-control" placeholder="Título de la guía" value="<%= v2 != null ? v2 : "" %>" required>
                    <textarea name="leccion" class="form-control" placeholder="Resumen corto para la tarjeta" rows="2" required><%= v3 != null ? v3 : "" %></textarea>
                    <textarea name="contenido_completo" class="form-control" placeholder="Contenido completo de la lección (para la ventana modal)" rows="5" required><%= v4 != null ? v4 : "" %></textarea>

                <% } else if ("consejos".equals(tab)) { %>
                    <input type="text" name="titulo" class="form-control" placeholder="Título del consejo" value="<%= v1 != null ? v1 : "" %>" required>
                    <textarea name="contenido_consejo" class="form-control" placeholder="Desarrollo de la buena práctica" rows="4" required><%= v2 != null ? v2 : "" %></textarea>

                <% } else if ("normatividades".equals(tab)) { %>
                    <input type="text" name="tipo_norma" class="form-control" placeholder="Tipo de norma (Ej: AI Act, Ética Institucional, Privacidad)" value="<%= v1 != null ? v1 : "" %>" required>
                    <input type="text" name="titulo" class="form-control" placeholder="Título de la normativa" value="<%= v2 != null ? v2 : "" %>" required>
                    <textarea name="documento" class="form-control" placeholder="Resumen o articulado de la normativa" rows="4" required><%= v3 != null ? v3 : "" %></textarea>
                <% } %>

                <button type="submit" class="btn"><%= editId != null ? "ACTUALIZAR REGISTRO" : "GUARDAR NUEVO REGISTRO" %></button>
                <% if (editId != null) { %>
                    <a href="admin_panel.jsp?tab=<%= tab %>" class="btn btn-secondary" style="margin-left: 10px;">Cancelar</a>
                <% } %>
            </form>
        <% } else { %>
            <div class="card">
                <p>💡 Estás ingresando bajo el perfil de <strong><%= rolUsuario %></strong>. Tienes acceso de consulta a los registros de la plataforma.</p>
            </div>
        <% } %>

        <h3 style="color: var(--ecco-celeste); font-size: 1.1rem; margin-bottom: 12px;">Registros Actuales (<%= tab.toUpperCase() %>)</h3>
        <table>
            <tr>
                <th>ID</th>
                <th><%= "guias".equals(tab) ? "Nivel" : ("normatividades".equals(tab) ? "Tipo" : "Título") %></th>
                <th><%= "guias".equals(tab) || "normatividades".equals(tab) ? "Título" : "Detalle / Contenido" %></th>
                <th>Acciones</th>
            </tr>
            <%
                Statement st = null;
                ResultSet rs = null;
                try {
                    if (conn != null) {
                        st = conn.createStatement();
                        rs = st.executeQuery("SELECT * FROM " + tab);
                        while (rs.next()) {
                            int idFila = rs.getInt(1);
                            String col1 = "", col2 = "";
                            if ("tips".equals(tab)) { col1 = rs.getString("titulo"); col2 = rs.getString("ejemplo_prompt"); }
                            else if ("guias".equals(tab)) { col1 = rs.getString("nivel"); col2 = rs.getString("titulo"); }
                            else if ("consejos".equals(tab)) { col1 = rs.getString("titulo"); col2 = rs.getString("contenido_consejo"); }
                            else if ("normatividades".equals(tab)) { col1 = rs.getString("tipo_norma"); col2 = rs.getString("titulo"); }
            %>
            <tr>
                <td><%= idFila %></td>
                <td><%= col1 != null ? col1 : "" %></td>
                <td><%= col2 != null ? col2 : "" %></td>
                <td>
                    <% if (esAdminPrincipal) { %>
                        <a href="admin_panel.jsp?tab=<%= tab %>&edit_id=<%= idFila %>" style="color: var(--ecco-azul-cielo); text-decoration: none; margin-right: 15px; font-weight: bold;">Modificar</a>
                        <a href="admin_panel.jsp?tab=<%= tab %>&eliminar=<%= idFila %>" style="color: #E57373; text-decoration: none; font-weight: bold;" onclick="return confirm('¿Seguro que deseas eliminar este registro?')">Eliminar</a>
                    <% } else { %>
                        <span style="color: #A8B89E; font-size: 0.85rem;">Solo lectura</span>
                    <% } %>
                </td>
            </tr>
            <%
                        }
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='4' style='color: red;'>Error al cargar datos: " + e.getMessage() + "</td></tr>");
                } finally {
                    if (rs != null) try { rs.close(); } catch(Exception e) {}
                    if (st != null) try { st.close(); } catch(Exception e) {}
                    if (conn != null) try { conn.close(); } catch(Exception e) {}
                }
            %>
        </table>
    </div>

    <!-- Botón flotante para subir -->
    <button id="btnSubir" class="btn-subir" title="Ir arriba">↑</button>

    <!-- Pie de Página Institucional (Footer) con espacio superior -->
    <footer style="margin-top: 80px; padding: 25px 20px; background-color: var(--ecco-verde-oscuro); border-top: 1px solid var(--ecco-border); text-align: center; color: var(--ecco-celeste);">
        <div style="max-width: 900px; margin: 0 auto; font-size: 0.85rem; line-height: 1.6;">
            <p style="margin-bottom: 8px;"><strong>Plataforma WEB de Aprendizaje - IA Generativa e IA Agéntica</strong></p>
            <p style="color: #C2D0B6; margin-bottom: 12px;">Universidad de Londres | Licenciatura en Tecnologías de la Información</p>
            <p style="font-size: 0.78rem; color: #8FA87B;">&copy; 2026 Todos los derechos reservados. Uso académico e institucional.</p>
        </div>
    </footer>

    <script src="js/main.js"></script>
</body>
</html>