<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    boolean sesionActiva = session.getAttribute("adminLogueado") != null && (Boolean) session.getAttribute("adminLogueado");
    if (!sesionActiva) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Leemos el rol y el correo desde la sesión establecida en el login
    String correoActual = (String) session.getAttribute("correoAdmin");
    String rolUsuario = (String) session.getAttribute("rolUsuario");
    if (rolUsuario == null) rolUsuario = "Usuario General";

    // Verificamos si es Administrador principal con permisos de escritura/CRUD
    boolean esAdminPrincipal = rolUsuario.equalsIgnoreCase("Administrador") || (correoActual != null && correoActual.equalsIgnoreCase("admin@plataforma.ia"));

    String url = "jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8";
    Connection conn = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection(url, "root", "");
    } catch (Exception e) {
        // Manejo de conexión
    }

    if (request.getParameter("logout") != null) {
        session.invalidate();
        if (conn != null) try { conn.close(); } catch(Exception e) {}
        response.sendRedirect("index.jsp");
        return;
    }

    // Operación CREATE / EDIT (Solo Administrador)
    if (esAdminPrincipal && "POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("accion") != null) {
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        String titulo = request.getParameter("titulo");
        String prompt = request.getParameter("prompt");
        
        PreparedStatement ps = null;
        try {
            if ("crear".equals(accion)) {
                ps = conn.prepareStatement("INSERT INTO tips (titulo, consejo, ejemplo_prompt, id_categoria, id_admin) VALUES (?, 'Consejo institucional', ?, 1, 1)");
                ps.setString(1, titulo);
                ps.setString(2, prompt);
                ps.executeUpdate();
            } else if ("editar".equals(accion)) {
                String idTip = request.getParameter("id_tip");
                ps = conn.prepareStatement("UPDATE tips SET titulo = ?, ejemplo_prompt = ? WHERE id_tip = ?");
                ps.setString(1, titulo);
                ps.setString(2, prompt);
                ps.setString(3, idTip);
                ps.executeUpdate();
            }
        } catch(Exception e) {
            // Manejo de error en escritura
        } finally {
            if (ps != null) try { ps.close(); } catch(Exception e) {}
            if (conn != null) try { conn.close(); } catch(Exception e) {}
        }
        response.sendRedirect("admin_panel.jsp");
        return;
    }

    // Operación DELETE (Solo Administrador)
    if (esAdminPrincipal && request.getParameter("eliminar") != null) {
        PreparedStatement ps = null;
        try {
            ps = conn.prepareStatement("DELETE FROM tips WHERE id_tip = ?");
            ps.setString(1, request.getParameter("eliminar"));
            ps.executeUpdate();
        } catch(Exception e) {
            // Manejo de error en borrado
        } finally {
            if (ps != null) try { ps.close(); } catch(Exception e) {}
            if (conn != null) try { conn.close(); } catch(Exception e) {}
        }
        response.sendRedirect("admin_panel.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel de Administración - Plataforma IA (Paleta ECCO)</title>
    <style>
        /* Paleta ECCO de 5 Colores Integrada */
        :root {
            --ecco-negro: #0B0F12;        /* Fondo general */
            --ecco-verde-oscuro: #2C3A1E; /* Tarjetas y contenedores */
            --ecco-verde-oliva: #7A8B3A;  /* Acentos y botones secundarios */
            --ecco-azul-cielo: #6CA6CD;   /* Botones principales y bordes */
            --ecco-celeste: #D2E8F3;      /* Textos claros */
            --ecco-border: #3F4F35;       /* Bordes */
            --ecco-danger: #A83232;       /* Alertas / Eliminar */
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif; }
        body { background-color: var(--ecco-negro); color: var(--ecco-celeste); padding: 40px; }
        
        .container { 
            max-width: 1000px; 
            width: 100%;
            margin: 0 auto; 
            background: var(--ecco-verde-oscuro); 
            padding: 35px; 
            border-radius: 12px; 
            border: 1px solid var(--ecco-border); 
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }

        .header-bar { 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            margin-bottom: 25px; 
            border-bottom: 1px solid var(--ecco-border); 
            padding-bottom: 15px; 
        }

        h2 { color: var(--ecco-celeste); font-weight: 600; letter-spacing: 0.5px; }

        .btn { 
            display: inline-block; 
            padding: 10px 18px; 
            background: var(--ecco-azul-cielo); 
            color: var(--ecco-negro); 
            font-weight: 700; 
            text-decoration: none; 
            border-radius: 8px; 
            border: none; 
            cursor: pointer; 
            transition: 0.2s; 
            font-size: 0.9rem;
        }
        .btn:hover { background: #85B8DE; }
        .btn-secondary { background: var(--ecco-negro); color: var(--ecco-celeste); border: 1px solid var(--ecco-border); }
        .btn-secondary:hover { background: var(--ecco-verde-oliva); color: #fff; }
        .btn-danger { background: var(--ecco-danger); color: #fff; }
        .btn-danger:hover { background: #8B2626; }

        .form-control { 
            width: 100%; 
            padding: 12px; 
            margin-bottom: 15px; 
            background: var(--ecco-negro); 
            border: 1px solid var(--ecco-border); 
            color: var(--ecco-celeste); 
            border-radius: 8px; 
            font-size: 0.95rem;
        }
        .form-control:focus { outline: none; border-color: var(--ecco-azul-cielo); }

        table { width: 100%; border-collapse: collapse; margin-top: 20px; background: var(--ecco-negro); border-radius: 8px; overflow: hidden; }
        th, td { padding: 14px; border: 1px solid var(--ecco-border); text-align: left; font-size: 0.9rem; }
        th { background: var(--ecco-verde-oscuro); color: var(--ecco-celeste); font-weight: 600; }
        tr:hover { background: rgba(255,255,255,0.02); }
    </style>
</head>
<body>
    <div class="container">
        <div class="header-bar">
            <div>
                <h2>Panel de Administración (CRUD)</h2>
                <!-- Aquí se muestra dinámicamente el nombre y el rol real del usuario -->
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

        <% if (esAdminPrincipal) { %>
            <h3 style="color: var(--ecco-celeste); font-size: 1.1rem; margin-bottom: 12px;">Agregar o Modificar Registro (Tips y Prompts)</h3>
            <% 
                String editId = request.getParameter("edit_id");
                String editTitulo = "";
                String editPrompt = "";
                String accionForm = "crear";
                if (editId != null && conn != null) {
                    PreparedStatement psEdit = null;
                    ResultSet rsEdit = null;
                    try {
                        psEdit = conn.prepareStatement("SELECT * FROM tips WHERE id_tip = ?");
                        psEdit.setString(1, editId);
                        rsEdit = psEdit.executeQuery();
                        if (rsEdit.next()) {
                            editTitulo = rsEdit.getString("titulo");
                            editPrompt = rsEdit.getString("ejemplo_prompt");
                            accionForm = "editar";
                        }
                    } catch(Exception e) {
                    } finally {
                        if (rsEdit != null) try { rsEdit.close(); } catch(Exception e) {}
                        if (psEdit != null) try { psEdit.close(); } catch(Exception e) {}
                    }
                }
            %>
            <form method="POST" style="background: var(--ecco-verde-oscuro); padding: 25px; border-radius: 10px; border: 1px solid var(--ecco-border); margin-bottom: 35px;">
                <input type="hidden" name="accion" value="<%= accionForm %>">
                <% if (editId != null) { %>
                    <input type="hidden" name="id_tip" value="<%= editId %>">
                <% } %>
                <input type="text" name="titulo" class="form-control" placeholder="Título del tip o guía" value="<%= editTitulo %>" required>
                <textarea name="prompt" class="form-control" placeholder="Ejemplo de prompt" rows="3" required><%= editPrompt %></textarea>
                <button type="submit" class="btn"><%= editId != null ? "ACTUALIZAR REGISTRO" : "GUARDAR NUEVO REGISTRO" %></button>
                <% if (editId != null) { %>
                    <a href="admin_panel.jsp" class="btn btn-secondary" style="margin-left: 10px;">Cancelar</a>
                <% } %>
            </form>
        <% } else { %>
            <div style="background: var(--ecco-negro); padding: 15px; border-radius: 8px; border: 1px solid var(--ecco-border); margin-bottom: 25px;">
                <p style="color: var(--ecco-celeste); font-size: 0.9rem;">
                    💡 Estás ingresando bajo el perfil de <strong><%= rolUsuario %></strong>. Tienes acceso de consulta a los registros institucionales de la plataforma.
                </p>
            </div>
        <% } %>

        <h3 style="color: var(--ecco-celeste); font-size: 1.1rem; margin-bottom: 12px;">Registros en la Base de Datos</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Título</th>
                <th>Ejemplo de Prompt</th>
                <th>Acciones</th>
            </tr>
            <%
                Statement st = null;
                ResultSet rs = null;
                try {
                    if (conn != null) {
                        st = conn.createStatement();
                        rs = st.executeQuery("SELECT * FROM tips");
                        while (rs.next()) {
                            int idTip = rs.getInt("id_tip");
                            String tituloTip = rs.getString("titulo");
                            String promptTip = rs.getString("ejemplo_prompt");
            %>
            <tr>
                <td><%= idTip %></td>
                <td><%= (tituloTip != null) ? tituloTip : "" %></td>
                <td><%= (promptTip != null) ? promptTip : "" %></td>
                <td>
                    <% if (esAdminPrincipal) { %>
                        <a href="admin_panel.jsp?edit_id=<%= idTip %>" style="color: var(--ecco-azul-cielo); text-decoration: none; margin-right: 15px; font-weight: bold;">Modificar</a>
                        <a href="admin_panel.jsp?eliminar=<%= idTip %>" style="color: #E57373; text-decoration: none; font-weight: bold;" onclick="return confirm('¿Seguro que deseas eliminar este registro?')">Eliminar</a>
                    <% } else { %>
                        <span style="color: #A8B89E; font-size: 0.85rem;">Solo lectura</span>
                    <% } %>
                </td>
            </tr>
            <% 
                        }
                    }
                } catch(Exception e) {
                    out.println("<tr><td colspan='4' style='color: red;'>Error al cargar registros: " + e.getMessage() + "</td></tr>");
                } finally {
                    if (rs != null) try { rs.close(); } catch(Exception e) {}
                    if (st != null) try { st.close(); } catch(Exception e) {}
                    if (conn != null) try { conn.close(); } catch(Exception e) {}
                }
            %>
        </table>
    </div>
</body>
</html>