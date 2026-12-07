<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");
    
    String mensaje = "";
    String modulo = request.getParameter("modulo");
    String idParam = request.getParameter("id");
    
    String campo1 = "", campo2 = "", campo3 = "", tituloModulo = "Editar Registro";
    String tabla = "", pk = "";

    if (modulo != null) {
        if (modulo.equalsIgnoreCase("usuario")) {
            tabla = "administradores"; pk = "id_admin"; tituloModulo = "Editar Usuario";
        } else if (modulo.equalsIgnoreCase("guia")) {
            tabla = "guias"; pk = "id_guia"; tituloModulo = "Editar Guía";
        } else if (modulo.equalsIgnoreCase("tip")) {
            tabla = "tips"; pk = "id_tip"; tituloModulo = "Editar Tip";
        } else if (modulo.equalsIgnoreCase("consejo")) {
            tabla = "consejos"; pk = "id_consejo"; tituloModulo = "Editar Consejo";
        } else if (modulo.equalsIgnoreCase("normativa")) {
            tabla = "normatividades"; pk = "id_normativa"; tituloModulo = "Editar Normativa";
        }
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false", "root", "");

        // PROCESAR ACTUALIZACIÓN (POST)
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String idMod = request.getParameter("id");
            String modPost = request.getParameter("modulo");
            
            String t = "", p = "";
            if (modPost.equalsIgnoreCase("usuario")) { t = "administradores"; p = "id_admin"; }
            else if (modPost.equalsIgnoreCase("guia")) { t = "guias"; p = "id_guia"; }
            else if (modPost.equalsIgnoreCase("tip")) { t = "tips"; p = "id_tip"; }
            else if (modPost.equalsIgnoreCase("consejo")) { t = "consejos"; p = "id_consejo"; }
            else if (modPost.equalsIgnoreCase("normativa")) { t = "normatividades"; p = "id_normativa"; }

            String val1 = request.getParameter("val1") != null ? request.getParameter("val1").trim() : "";
            String val2 = request.getParameter("val2") != null ? request.getParameter("val2").trim() : "";
            String val3 = request.getParameter("val3") != null ? request.getParameter("val3").trim() : "";

            String sqlUpdate = "";
            if (modPost.equalsIgnoreCase("usuario")) {
                sqlUpdate = "UPDATE " + t + " SET nombre = ?, usuario = ?, correo = ? WHERE " + p + " = ?";
            } else if (modPost.equalsIgnoreCase("tip")) {
                sqlUpdate = "UPDATE " + t + " SET titulo = ?, descripcion_tip = ?, ejemplo_prompt = ? WHERE " + p + " = ?";
            } else if (modPost.equalsIgnoreCase("consejo")) {
                sqlUpdate = "UPDATE " + t + " SET titulo = ?, contenido_consejo = ? WHERE " + p + " = ?";
            } else if (modPost.equalsIgnoreCase("normativa")) {
                sqlUpdate = "UPDATE " + t + " SET tipo_norma = ?, titulo = ?, documento = ? WHERE " + p + " = ?";
            } else {
                sqlUpdate = "UPDATE " + t + " SET nivel = ?, titulo = ?, leccion = ? WHERE " + p + " = ?";
            }

            PreparedStatement psUpdate = conn.prepareStatement(sqlUpdate);
            psUpdate.setString(1, val1);
            psUpdate.setString(2, val2);
            if (!modPost.equalsIgnoreCase("consejo")) {
                psUpdate.setString(3, val3);
                psUpdate.setString(4, idMod);
            } else {
                psUpdate.setString(3, idMod);
            }
            psUpdate.executeUpdate();
            psUpdate.close();

            // Redirección inteligente
            if (modPost.equalsIgnoreCase("tip")) {
                response.sendRedirect("tips.jsp");
            } else if (modPost.equalsIgnoreCase("consejo")) {
                response.sendRedirect("consejos.jsp");
            } else if (modPost.equalsIgnoreCase("normativa")) {
                response.sendRedirect("normatividades.jsp");
            } else {
                response.sendRedirect("admin_panel.jsp");
            }
            return;
        }

        // CARGAR DATOS ACTUALES (GET)
        if (idParam != null && !tabla.isEmpty()) {
            String sqlSelect = "";
            if (modulo.equalsIgnoreCase("usuario")) {
                sqlSelect = "SELECT nombre AS v1, usuario AS v2, correo AS v3 FROM " + tabla + " WHERE " + pk + " = ?";
            } else if (modulo.equalsIgnoreCase("tip")) {
                sqlSelect = "SELECT titulo AS v1, descripcion_tip AS v2, ejemplo_prompt AS v3 FROM " + tabla + " WHERE " + pk + " = ?";
            } else if (modulo.equalsIgnoreCase("consejo")) {
                sqlSelect = "SELECT titulo AS v1, contenido_consejo AS v2, '' AS v3 FROM " + tabla + " WHERE " + pk + " = ?";
            } else if (modulo.equalsIgnoreCase("normativa")) {
                sqlSelect = "SELECT tipo_norma AS v1, titulo AS v2, documento AS v3 FROM " + tabla + " WHERE " + pk + " = ?";
            } else {
                sqlSelect = "SELECT nivel AS v1, titulo AS v2, leccion AS v3 FROM " + tabla + " WHERE " + pk + " = ?";
            }
            
            ps = conn.prepareStatement(sqlSelect);
            ps.setString(1, idParam);
            rs = ps.executeQuery();
            if (rs.next()) {
                campo1 = rs.getString("v1");
                campo2 = rs.getString("v2");
                campo3 = rs.getString("v3");
            }
        }
    } catch (Exception e) {
        mensaje = "Error en el servidor: " + e.getMessage();
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= tituloModulo %> - Plataforma IA</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body class="page-form">
    <header>
        <nav>
            <div class="header-brand">
                <img src="img/logo.png" alt="Logo" class="header-logo">
                <h1>Plataforma WEB de Aprendizaje, Tips y Normatividades</h1>
            </div>
            <a href="admin_panel.jsp" class="btn-regresar"><i class="fa-solid fa-arrow-left"></i> Volver al Panel</a>
        </nav>
    </header>
    <main>
        <div class="form-card">
            <div class="brand-logo">
                <i class="fa-solid fa-pen-to-square" style="font-size: 2rem; color: var(--ecco-azul-cielo); margin-bottom: 8px;"></i>
                <h1><%= tituloModulo %></h1>
                <span>Actualización de registros institucionales</span>
            </div>

            <% if (!mensaje.isEmpty()) { %>
                <div class="error" style="background: rgba(200,50,50,0.2); border:1px solid #c83232; padding:10px; border-radius:6px; color:#ff8080; margin-bottom:15px;"><%= mensaje %></div>
            <% } %>

            <form method="POST" accept-charset="UTF-8">
                <input type="hidden" name="id" value="<%= idParam %>">
                <input type="hidden" name="modulo" value="<%= modulo %>">

                <!-- CAMPO DESHABILITADO ("GRAYED FUERA") PARA CUMPLIR EL PUNTO DE USABILIDAD -->
                <div class="form-group" style="margin-bottom: 18px;">
                    <label style="color: #8FA87B;">ID del Registro (Bloqueado)</label>
                    <input type="text" value="<%= idParam != null ? idParam : "" %>" disabled style="background-color: #2b3028; color: #7a8a72; border-color: #3b4636; cursor: not-allowed; opacity: 0.8;">
                </div>

                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="val1"><%= modulo != null && modulo.equalsIgnoreCase("normativa") ? "Tipo de Norma" : (modulo != null && modulo.equalsIgnoreCase("guia") ? "Nivel" : "Título") %> *</label>
                    <input type="text" id="val1" name="val1" value="<%= campo1 != null ? campo1 : "" %>" maxlength="100" required>
                </div>

                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="val2"><%= modulo != null && modulo.equalsIgnoreCase("usuario") ? "Usuario" : "Descripción / Contenido" %> *</label>
                    <input type="text" id="val2" name="val2" value="<%= campo2 != null ? campo2 : "" %>" maxlength="255" required>
                </div>

                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="val3"><%= modulo != null && modulo.equalsIgnoreCase("usuario") ? "Correo Electrónico" : (modulo != null && modulo.equalsIgnoreCase("tip") ? "Ejemplo de Prompt" : "Documento / Categoría") %></label>
                    <input type="text" id="val3" name="val3" value="<%= campo3 != null ? campo3 : "" %>" maxlength="255">
                </div>

                <div class="action-buttons" style="display:flex; gap:10px; margin-top:20px;">
                    <button type="submit" class="btn-guardar" style="background:var(--ecco-azul-cielo); color:var(--ecco-negro); padding:10px 20px; border:none; border-radius:6px; font-weight:bold; cursor:pointer;">GUARDAR CAMBIOS</button>
                    <a href="admin_panel.jsp" class="btn-registrar-link" style="background:#333; color:#fff; padding:10px 20px; text-decoration:none; border-radius:6px;">CANCELAR</a>
                </div>
            </form>
        </div>
    </main>
</body>
</html>