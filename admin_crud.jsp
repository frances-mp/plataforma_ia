<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    String url = "jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false";
    String user = "root";
    String pass = "";
    
    Class.forName("com.mysql.jdbc.Driver");
    Connection conn = DriverManager.getConnection(url, user, pass);

    // Obtener la entidad/tabla actual que se desea gestionar (por defecto "tips")
    String tabla = request.getParameter("tabla");
    if (tabla == null || (!tabla.equals("guias") && !tabla.equals("tips") && !tabla.equals("consejos") && !tabla.equals("normatividades"))) {
        tabla = "tips";
    }

    // Lógica para INSERTAR registros según la tabla seleccionada
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("accion") != null && request.getParameter("accion").equals("crear")) {
        PreparedStatement ps = null;
        if ("tips".equals(tabla)) {
            String titulo = request.getParameter("titulo");
            String desc = request.getParameter("descripcion_tip");
            String prompt = request.getParameter("ejemplo_prompt");
            ps = conn.prepareStatement("INSERT INTO tips (titulo, descripcion_tip, consejo, ejemplo_prompt, id_categoria, id_admin) VALUES (?, ?, 'Consejo institucional', ?, 1, 1)");
            ps.setString(1, titulo);
            ps.setString(2, desc);
            ps.setString(3, prompt);
        } else if ("guias".equals(tabla)) {
            String nivel = request.getParameter("nivel");
            String titulo = request.getParameter("titulo");
            String leccion = request.getParameter("leccion");
            String completo = request.getParameter("contenido_completo");
            ps = conn.prepareStatement("INSERT INTO guias (nivel, titulo, leccion, contenido_completo) VALUES (?, ?, ?, ?)");
            ps.setString(1, nivel);
            ps.setString(2, titulo);
            ps.setString(3, leccion);
            ps.setString(4, completo);
        } else if ("consejos".equals(tabla)) {
            String titulo = request.getParameter("titulo");
            String contenido = request.getParameter("contenido_consejo");
            ps = conn.prepareStatement("INSERT INTO consejos (titulo, contenido_consejo) VALUES (?, ?)");
            ps.setString(1, titulo);
            ps.setString(2, contenido);
        } else if ("normatividades".equals(tabla)) {
            String tipo = request.getParameter("tipo_norma");
            String titulo = request.getParameter("titulo");
            String doc = request.getParameter("documento");
            ps = conn.prepareStatement("INSERT INTO normatividades (tipo_norma, titulo, documento, fecha_actualizacion, id_admin) VALUES (?, ?, ?, CURDATE(), 1)");
            ps.setString(1, tipo);
            ps.setString(2, titulo);
            ps.setString(3, doc);
        }
        
        if (ps != null) {
            ps.executeUpdate();
            ps.close();
            response.sendRedirect("admin_crud.jsp?tabla=" + tabla);
            return;
        }
    }

    // Lógica para ELIMINAR registros según la tabla seleccionada (Identificando dinámicamente el nombre de la llave primaria)
    if (request.getParameter("eliminar") != null) {
        String idEliminar = request.getParameter("eliminar");
        PreparedStatement ps = null;
        if ("tips".equals(tabla)) {
            ps = conn.prepareStatement("DELETE FROM tips WHERE id_tip = ?");
        } else if ("guias".equals(tabla)) {
            ps = conn.prepareStatement("DELETE FROM guias WHERE id_guia = ?");
        } else if ("consejos".equals(tabla)) {
            ps = conn.prepareStatement("DELETE FROM consejos WHERE id_consejo = ?");
        } else if ("normatividades".equals(tabla)) {
            ps = conn.prepareStatement("DELETE FROM normatividades WHERE id_normatividad = ?");
        }
        
        if (ps != null) {
            ps.setString(1, idEliminar);
            ps.executeUpdate();
            ps.close();
            response.sendRedirect("admin_crud.jsp?tabla=" + tabla);
            return;
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel CRUD General - Plataforma IA</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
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

    <div class="parallax-bg"></div>
    <div class="parallax-grid"></div>

    <header>
        <nav>
            <div class="header-brand">
                <img src="img/logo.png" alt="Logo" class="header-logo">
                <h1>Plataforma WEB de Aprendizaje, Tips y Normatividades para la IA Generativa y Agéntica</h1>
            </div>
            <a href="admin_panel.jsp">← Volver al Panel Principal</a>
        </nav>
    </header>

    <div class="container container-admin">
        <div class="header-bar">
            <h2>Gestión CRUD General: <%= tabla.toUpperCase() %></h2>
            <a href="admin_panel.jsp" class="btn-regresar">Volver al Panel</a>
        </div>

        <!-- Selector para cambiar de tabla/módulo -->
        <div style="margin-bottom: 25px; display: flex; gap: 10px; flex-wrap: wrap;">
            <a href="admin_crud.jsp?tabla=tips" class="tab-btn <%= "tips".equals(tabla) ? "active" : "" %>">Tips y Prompts</a>
            <a href="admin_crud.jsp?tabla=guias" class="tab-btn <%= "guias".equals(tabla) ? "active" : "" %>">Guías</a>
            <a href="admin_crud.jsp?tabla=consejos" class="tab-btn <%= "consejos".equals(tabla) ? "active" : "" %>">Consejos</a>
            <a href="admin_crud.jsp?tabla=normatividades" class="tab-btn <%= "normatividades".equals(tabla) ? "active" : "" %>">Normatividades</a>
        </div>

        <!-- Formulario dinámico de inserción según la tabla activa -->
        <form method="POST" action="admin_crud.jsp?tabla=<%= tabla %>" style="background: var(--ecco-verde-oscuro); padding: 25px; border-radius: 10px; border: 1px solid var(--ecco-border); margin-bottom: 30px;">
            <input type="hidden" name="accion" value="crear">
            <h3 style="color: var(--ecco-celeste); font-size: 1rem; margin-bottom: 15px;">Agregar nuevo registro en <%= tabla.toUpperCase() %></h3>

            <% if ("tips".equals(tabla)) { %>
                <input type="text" name="titulo" placeholder="Título del tip *" required class="form-control">
                <input type="text" name="descripcion_tip" placeholder="Descripción breve *" required class="form-control">
                <textarea name="ejemplo_prompt" placeholder="Texto del prompt copiable *" rows="3" required class="form-control"></textarea>

            <% } else if ("guias".equals(tabla)) { %>
                <select name="nivel" class="form-control" required>
                    <option value="basico">Nivel: Básico</option>
                    <option value="intermedio">Nivel: Intermedio</option>
                </select>
                <input type="text" name="titulo" placeholder="Título de la guía *" required class="form-control">
                <textarea name="leccion" placeholder="Resumen corto para la tarjeta *" rows="2" required class="form-control"></textarea>
                <textarea name="contenido_completo" placeholder="Contenido completo (para la ventana modal) *" rows="4" required class="form-control"></textarea>

            <% } else if ("consejos".equals(tabla)) { %>
                <input type="text" name="titulo" placeholder="Título del consejo *" required class="form-control">
                <textarea name="contenido_consejo" placeholder="Desarrollo de la buena práctica *" rows="3" required class="form-control"></textarea>

            <% } else if ("normatividades".equals(tabla)) { %>
                <input type="text" name="tipo_norma" placeholder="Tipo de norma (Ej: AI Act, Privacidad) *" required class="form-control">
                <input type="text" name="titulo" placeholder="Título de la normativa *" required class="form-control">
                <textarea name="documento" placeholder="Resumen o articulado *" rows="3" required class="form-control"></textarea>
            <% } %>

            <button type="submit" class="btn btn-admin">Guardar Registro</button>
        </form>

        <!-- Tabla visualizadora de registros -->
        <table>
            <tr style="background: var(--ecco-verde-oscuro);">
                <th>ID</th>
                <th><%= "guias".equals(tabla) ? "Nivel" : ("normatividades".equals(tabla) ? "Tipo" : "Título") %></th>
                <th><%= "guias".equals(tabla) || "normatividades".equals(tabla) ? "Título" : "Detalle / Contenido" %></th>
                <th>Acción</th>
            </tr>
            <%
                Statement st = conn.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM " + tabla);
                while (rs.next()) {
                    int idFila = rs.getInt(1); // Lee la primera columna (ID) independientemente de su nombre exacto
                    String col1 = "", col2 = "";
                    if ("tips".equals(tabla)) {
                        col1 = rs.getString("titulo");
                        col2 = rs.getString("ejemplo_prompt");
                    } else if ("guias".equals(tabla)) {
                        col1 = rs.getString("nivel");
                        col2 = rs.getString("titulo");
                    } else if ("consejos".equals(tabla)) {
                        col1 = rs.getString("titulo");
                        col2 = rs.getString("contenido_consejo");
                    } else if ("normatividades".equals(tabla)) {
                        col1 = rs.getString("tipo_norma");
                        col2 = rs.getString("titulo");
                    }
            %>
            <tr>
                <td><%= idFila %></td>
                <td><%= col1 != null ? col1 : "" %></td>
                <td><%= col2 != null ? col2 : "" %></td>
                <td><a href="?tabla=<%= tabla %>&eliminar=<%= idFila %>" onclick="return confirm('¿Seguro que deseas eliminar este registro?')" style="color: #E57373; text-decoration: none; font-weight: bold;">Eliminar</a></td>
            </tr>
            <% 
                }
                rs.close();
                st.close();
                conn.close(); 
            %>
        </table>
    </div>

    <button id="btnSubir" class="btn-subir" title="Ir arriba">↑</button>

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