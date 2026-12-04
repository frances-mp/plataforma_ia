<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    // Detectamos si hay un Administrador con sesión activa (sin bloquear el acceso público)
    String rolActual = (String) session.getAttribute("rolUsuario");
    boolean esAdmin = (session.getAttribute("adminLogueado") != null && "Administrador".equalsIgnoreCase(rolActual));

    String url = "jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false";
    Connection conn = null;
    Statement st = null;
    ResultSet rs = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection(url, "root", "");
    } catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Módulo de Aprendizaje - Guías</title>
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

        /* Estilo para los enlaces de la barra lateral en el formato de 3 columnas */
        .sidebar-link {
            display: block;
            width: 100%;
            padding: 10px 15px;
            background: rgba(11, 15, 18, 0.4);
            border: 1px solid var(--ecco-border);
            color: #C2D0B6;
            border-radius: 6px;
            text-decoration: none;
            margin-bottom: 8px;
            font-size: 0.88rem;
            box-sizing: border-box;
            transition: all 0.2s ease;
        }
        .sidebar-link:hover, .sidebar-link.active {
            background: var(--ecco-azul-cielo);
            color: var(--ecco-verde-oscuro);
            font-weight: bold;
        }

        /* =========================================================
           BOTÓN FLOTANTE AZUL CLÁSICO
           ========================================================= */
        .btn-subir {
            position: fixed;
            bottom: 25px;
            right: 25px;
            width: 48px;
            height: 48px;
            background-color: var(--ecco-azul-cielo);
            color: var(--ecco-negro);
            border: 1px solid var(--ecco-border);
            border-radius: 50%;
            font-size: 22px;
            font-weight: bold;
            cursor: pointer;
            display: none;
            align-items: center;
            justify-content: center;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.6);
            z-index: 9999;
            transition: all 0.2s ease;
        }

        .btn-subir:hover {
            background-color: #85B8DE;
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(108, 166, 205, 0.4);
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
            <% if (session.getAttribute("adminLogueado") != null) { %>
                <a href="logout.jsp">Cerrar Sesión →</a>
            <% } else { %>
                <a href="index.jsp">← Volver al Inicio</a>
            <% } %>
        </nav>
    </header>

    <!-- Estructura de 3 Columnas (Diseño Documentación) -->
    <div class="docs-layout">
        
        <!-- COLUMNA 1: Barra lateral de navegación / Módulos -->
        <aside class="docs-sidebar">
            <h3>Módulos</h3>
            <a href="tips.jsp" class="sidebar-link"><i class="fa-solid fa-lightbulb"></i> Tips y Prompts</a>
            <a href="guias.jsp" class="sidebar-link active"><i class="fa-solid fa-book"></i> Guías</a>
            <a href="consejos.jsp" class="sidebar-link"><i class="fa-solid fa-star"></i> Consejos</a>
            <a href="normatividades.jsp" class="sidebar-link"><i class="fa-solid fa-scale-balanced"></i> Normativas</a>
        </aside>

        <!-- COLUMNA 2: Contenido Principal -->
        <main class="docs-main-content" style="background: rgba(44, 58, 30, 0.85); padding: 30px; border-radius: 12px; border: 1px solid var(--ecco-border);">
            <div class="header-bar" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h2 style="color: var(--ecco-celeste); font-size: 1.3rem;"><i class="fa-solid fa-book-open"></i> Módulo de Aprendizaje: Guías</h2>
            </div>

            <div class="search-filter-bar" style="margin-bottom: 20px;">
                <input type="text" id="buscadorModulo" class="search-input" placeholder="Buscar guía por título o palabra clave...">
                <select id="filtroModulo" class="filter-select">
                    <option value="todos">Todos los niveles</option>
                    <option value="basico">Nivel: Básico</option>
                    <option value="intermedio">Nivel: Intermedio</option>
                </select>
            </div>

            <%
                try {
                    if (conn != null) {
                        st = conn.createStatement();
                        rs = st.executeQuery("SELECT * FROM guias");
                        while(rs.next()) {
                            int idGuia = rs.getInt("id_guia");
                            String nivel = rs.getString("nivel");
                            String titulo = rs.getString("titulo");
                            String leccionBreve = rs.getString("leccion");
                            String contenidoCompleto = rs.getString("contenido_completo");
                            if (contenidoCompleto == null || contenidoCompleto.trim().isEmpty()) {
                                contenidoCompleto = "Contenido detallado próximamente.";
                            }
                            String claseBadge = (nivel != null && nivel.equalsIgnoreCase("basico")) ? "badge" : "badge badge-intermedio";
                            String textoNivel = (nivel != null) ? nivel.toUpperCase() : "GENERAL";
            %>
            <div class="card filtrable" data-categoria="<%= nivel != null ? nivel.toLowerCase() : "" %>" style="margin-bottom: 15px;">
                <span class="<%= claseBadge %>">Nivel: <%= textoNivel %></span>
                <h3><%= (titulo != null) ? titulo : "" %></h3>
                <p><%= (leccionBreve != null) ? leccionBreve : "" %></p>
                
                <div class="clearfix" style="display: flex; justify-content: space-between; align-items: center; margin-top: 10px;">
                    <a href="#modal_<%= idGuia %>" class="btn-leer">LEER LECCIÓN</a>

                    <!-- SOLO ADMINISTRADOR: Botones Editar y Eliminar -->
                    <% if (esAdmin) { %>
                        <div style="display: flex; gap: 8px;">
                            <a href="editarGuia.jsp?id=<%= idGuia %>" style="background: var(--ecco-azul-cielo); color: var(--ecco-negro); padding: 6px 14px; border-radius: 4px; text-decoration: none; font-weight: bold; font-size: 0.8rem;">
                                <i class="fa-solid fa-pen"></i> EDITAR
                            </a>
                            <a href="eliminarGuia.jsp?id=<%= idGuia %>" style="background: #c83232; color: #fff; padding: 6px 14px; border-radius: 4px; text-decoration: none; font-weight: bold; font-size: 0.8rem;" onclick="return confirm('¿Estás seguro de eliminar esta guía?');">
                                <i class="fa-solid fa-trash"></i> ELIMINAR
                            </a>
                        </div>
                    <% } %>
                </div>
            </div>

            <div id="modal_<%= idGuia %>" class="modalDialog">
                <div class="modalBox">
                    <h3 style="color: var(--ecco-celeste); font-size: 1.2rem; margin-bottom: 15px;"><%= titulo %></h3>
                    <p style="color: #C2D0B6; font-size: 0.92rem; line-height: 1.6; margin-bottom: 20px; white-space: pre-line;"><%= contenidoCompleto %></p>
                    <div style="text-align: right; border-top: 1px solid var(--ecco-border); padding-top: 15px;">
                        <a href="#close" class="btn">Cerrar Lección</a>
                    </div>
                </div>
            </div>
            <% 
                        }
                    }
                } catch (Exception e) {
                    out.println("<p style='color: #E57373;'>Error al cargar las guías: " + e.getMessage() + "</p>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (st != null) st.close(); } catch (Exception e) {}
                    try { if (conn != null) conn.close(); } catch (Exception e) {}
                }
            %>
            <div id="sinResultados" class="no-results">No se encontraron guías que coincidan con tu búsqueda.</div>
        </main>

        <!-- COLUMNA 3: Tabla de Contenido / Acciones Rápidas -->
        <aside class="docs-toc">
            <h4>Navegación</h4>
            <ul>
                <li><a href="index.jsp"><i class="fa-solid fa-house"></i> Inicio</a></li>
                <% if (esAdmin) { %>
                    <li style="margin-top: 10px; border-top: 1px solid var(--ecco-border); padding-top: 10px;">
                        <a href="nuevaGuia.jsp" style="color: var(--ecco-azul-cielo); font-weight: bold;"><i class="fa-solid fa-plus"></i> Agregar Guía</a>
                    </li>
                    <li><a href="admin_panel.jsp"><i class="fa-solid fa-gauge"></i> Panel Admin</a></li>
                <% } %>
            </ul>
        </aside>

    </div>

    <!-- Botón flotante azul clásico para subir -->
    <button id="btnSubir" class="btn-subir" title="Ir arriba">↑</button>

    <!-- Footer-->
    <footer style="margin-top: 80px; padding: 25px 20px; background-color: var(--ecco-verde-oscuro); border-top: 1px solid var(--ecco-border); text-align: center; color: var(--ecco-celeste);">
        <div style="max-width: 900px; margin: 0 auto; font-size: 0.85rem; line-height: 1.6;">
            <p style="font-size: 0.78rem; color: #8FA87B;">&copy; 2026 Todos los derechos reservados. Uso académico e institucional.</p>
        </div>
    </footer>

    <script src="js/main.js"></script>
</body>
</html>