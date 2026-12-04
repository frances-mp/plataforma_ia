<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    String url = "jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false";
    String user = "root";
    String pass = "";
    
    String tabla = request.getParameter("tabla");
    if (tabla == null || (!tabla.equals("guias") && !tabla.equals("tips") && !tabla.equals("consejos") && !tabla.equals("normatividades"))) {
        tabla = "tips";
    }

    Connection conn = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, pass);

        if ("POST".equalsIgnoreCase(request.getMethod()) && "crear".equals(request.getParameter("accion"))) {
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

        /* DISEÑO DE 3 COLUMNAS (Inspirado en la referencia visual) */
        .docs-layout {
            display: grid;
            grid-template-columns: 240px 1fr 220px;
            gap: 20px;
            max-width: 1350px;
            margin: 30px auto;
            padding: 0 20px;
            align-items: start;
        }
        .docs-sidebar, .docs-toc {
            background: rgba(44, 58, 30, 0.75);
            border: 1px solid var(--ecco-border);
            border-radius: 10px;
            padding: 20px;
            position: sticky;
            top: 20px;
        }
        .docs-sidebar h3, .docs-toc h4 {
            color: var(--ecco-celeste);
            font-size: 0.9rem;
            margin-bottom: 15px;
            text-transform: uppercase;
        }
        .docs-sidebar ul, .docs-toc ul {
            list-style: none;
            padding: 0;
        }
        .docs-sidebar li, .docs-toc li {
            margin-bottom: 10px;
        }
        .docs-sidebar a, .docs-toc a {
            color: #C2D0B6;
            text-decoration: none;
            font-size: 0.85rem;
            transition: color 0.2s;
        }
        .docs-sidebar a:hover, .docs-toc a:hover {
            color: var(--ecco-azul-cielo);
        }
        .tab-btn {
            display: block;
            padding: 10px 15px;
            background: rgba(11, 15, 18, 0.4);
            border: 1px solid var(--ecco-border);
            color: #C2D0B6;
            border-radius: 6px;
            text-decoration: none;
            margin-bottom: 8px;
            font-size: 0.88rem;
            transition: all 0.2s ease;
        }
        .tab-btn.active, .tab-btn:hover {
            background: var(--ecco-azul-cielo);
            color: var(--ecco-verde-oscuro);
            font-weight: bold;
        }
        @media (max-width: 950px) {
            .docs-layout {
                grid-template-columns: 1fr;
            }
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

    <!-- Estructura de 3 Columnas aplicada al CRUD -->
    <div class="docs-layout">
        
        <!-- COLUMNA 1: Barra lateral de navegación / Módulos -->
        <aside class="docs-sidebar">
            <h3>Secciones CRUD</h3>
            <a href="admin_crud.jsp?tabla=tips" class="tab-btn <%= "tips".equals(tabla) ? "active" : "" %>"><i class="fa-solid fa-lightbulb"></i> Tips y Prompts</a>
            <a href="admin_crud.jsp?tabla=guias" class="tab-btn <%= "guias".equals(tabla) ? "active" : "" %>"><i class="fa-solid fa-book"></i> Guías</a>
            <a href="admin_crud.jsp?tabla=consejos" class="tab-btn <%= "consejos".equals(tabla) ? "active" : "" %>"><i class="fa-solid fa-star"></i> Consejos</a>
            <a href="admin_crud.jsp?tabla=normatividades" class="tab-btn <%= "normatividades".equals(tabla) ? "active" : "" %>"><i class="fa-solid fa-scale-balanced"></i> Normativas</a>
        </aside>

        <!-- COLUMNA 2: Contenido Principal (Formulario y Tabla de Registros) -->
        <main class="docs-main-content" style="background: rgba(44, 58, 30, 0.85); padding: 30px; border-radius: 12px; border: 1px solid var(--ecco-border);">
            <div class="header-bar" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h2 style="color: var(--ecco-celeste); font-size: 1.3rem;">Gestión: <%= tabla.toUpperCase() %></h2>
            </div>

            <!-- Formulario dinámico de inserción -->
            <form method="POST" action="admin_crud.jsp?tabla=<%= tabla %>" style="background: rgba(11, 15, 18, 0.5); padding: 20px; border-radius: 8px; border: 1px solid var(--ecco-border); margin-bottom: 25px;">
                <input type="hidden" name="accion" value="crear">
                <h3 style="color: var(--ecco-celeste); font-size: 0.95rem; margin-bottom: 12px;">Nuevo Registro</h3>

                <% if ("tips".equals(tabla)) { %>
                    <input type="text" name="titulo" placeholder="Título del tip *" required class="form-control" style="margin-bottom:10px; width:100%;">
                    <input type="text" name="descripcion_tip" placeholder="Descripción breve *" required class="form-control" style="margin-bottom:10px; width:100%;">
                    <textarea name="ejemplo_prompt" placeholder="Texto del prompt copiable *" rows="3" required class="form-control" style="margin-bottom:10px; width:100%;"></textarea>
                <% } else if ("guias".equals(tabla)) { %>
                    <select name="nivel" class="form-control" required style="margin-bottom:10px; width:100%;">
                        <option value="basico">Nivel: Básico</option>
                        <option value="intermedio">Nivel: Intermedio</option>
                    </select>
                    <input type="text" name="titulo" placeholder="Título de la guía *" required class="form-control" style="margin-bottom:10px; width:100%;">
                    <textarea name="leccion" placeholder="Resumen corto para la tarjeta *" rows="2" required class="form-control" style="margin-bottom:10px; width:100%;"></textarea>
                    <textarea name="contenido_completo" placeholder="Contenido completo *" rows="3" required class="form-control" style="margin-bottom:10px; width:100%;"></textarea>
                <% } else if ("consejos".equals(tabla)) { %>
                    <input type="text" name="titulo" placeholder="Título del consejo *" required class="form-control" style="margin-bottom:10px; width:100%;">
                    <textarea name="contenido_consejo" placeholder="Desarrollo de la buena práctica *" rows="3" required class="form-control" style="margin-bottom:10px; width:100%;"></textarea>
                <% } else if ("normatividades".equals(tabla)) { %>
                    <input type="text" name="tipo_norma" placeholder="Tipo de norma (Ej: AI Act) *" required class="form-control" style="margin-bottom:10px; width:100%;">
                    <input type="text" name="titulo" placeholder="Título de la normativa *" required class="form-control" style="margin-bottom:10px; width:100%;">
                    <textarea name="documento" placeholder="Resumen o articulado *" rows="3" required class="form-control" style="margin-bottom:10px; width:100%;"></textarea>
                <% } %>

                <button type="submit" class="btn btn-admin" style="width: 100%; padding: 10px; background: var(--ecco-azul-cielo); color: var(--ecco-verde-oscuro); font-weight: bold; border: none; border-radius: 6px; cursor: pointer;">Guardar Registro</button>
            </form>

            <!-- Tabla de visualización -->
            <div style="overflow-x: auto;">
                <table style="width: 100%; border-collapse: collapse;">
                    <tr style="background: var(--ecco-verde-oscuro); color: var(--ecco-celeste); text-align: left;">
                        <th style="padding: 10px;">ID</th>
                        <th style="padding: 10px;"><%= "guias".equals(tabla) ? "Nivel" : ("normatividades".equals(tabla) ? "Tipo" : "Título") %></th>
                        <th style="padding: 10px;"><%= "guias".equals(tabla) || "normatividades".equals(tabla) ? "Título" : "Detalle" %></th>
                        <th style="padding: 10px;">Acción</th>
                    </tr>
                    <%
                        Statement st = null;
                        ResultSet rs = null;
                        try {
                            st = conn.createStatement();
                            rs = st.executeQuery("SELECT * FROM " + tabla);
                            while (rs.next()) {
                                int idFila = rs.getInt(1); 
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
                    <tr style="border-bottom: 1px solid var(--ecco-border);">
                        <td style="padding: 10px;"><%= idFila %></td>
                        <td style="padding: 10px; color: #C2D0B6;"><%= col1 != null ? col1 : "" %></td>
                        <td style="padding: 10px; color: #C2D0B6; max-width: 200px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;"><%= col2 != null ? col2 : "" %></td>
                        <td style="padding: 10px;"><a href="?tabla=<%= tabla %>&eliminar=<%= idFila %>" onclick="return confirm('¿Seguro que deseas eliminar este registro?')" style="color: #E57373; text-decoration: none; font-weight: bold;">Eliminar</a></td>
                    </tr>
                    <% 
                            }
                        } catch (Exception e) {
                            out.println("<tr><td colspan='4' style='color: #E57373; text-align: center;'>Error al cargar: " + e.getMessage() + "</td></tr>");
                        } finally {
                            if (rs != null) try { rs.close(); } catch (SQLException e) {}
                            if (st != null) try { st.close(); } catch (SQLException e) {}
                        }
                    %>
                </table>
            </div>
        </main>

        <!-- COLUMNA 3: Tabla de Contenido / Acciones rápidas ("En esta página") -->
        <aside class="docs-toc">
            <h4>Acciones Rápidas</h4>
            <ul>
                <li><a href="admin_panel.jsp"><i class="fa-solid fa-gauge"></i> Panel Principal</a></li>
                <li><a href="index.jsp"><i class="fa-solid fa-house"></i> Ir al Sitio Web</a></li>
                <li><a href="#" onclick="window.scrollTo({top:0, behavior:'smooth'});"><i class="fa-solid fa-arrow-up"></i> Subir Arriba</a></li>
            </ul>
        </aside>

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
<%
    } catch (Exception e) {
        out.println("<div style='color: red; padding: 20px;'>Error crítico de conexión: " + e.getMessage() + "</div>");
    } finally {
        if (conn != null) {
            try { conn.close(); } catch (SQLException e) {}
        }
    }
%>