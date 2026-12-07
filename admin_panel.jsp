<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    /* 1. Validar si el usuario ha iniciado sesión */
    if (session.getAttribute("adminLogueado") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    /* 2. Validar de forma estricta el rol de Administrador (Punto 13) */
    String rol = (String) session.getAttribute("rolUsuario");
    if (rol == null || !"Administrador".equalsIgnoreCase(rol)) {
        response.sendRedirect("login.jsp?error=no_autorizado");
        return;
    }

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
    <title>Panel de Administración - Gestión Institucional</title>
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

        .docs-sidebar, .docs-toc {
            background: rgba(44, 58, 30, 0.85);
            padding: 20px;
            border-radius: 12px;
            border: 1px solid var(--ecco-border);
            height: fit-content;
        }

        .docs-toc h4 {
            color: var(--ecco-celeste);
            margin-bottom: 15px;
            font-size: 1rem;
        }

        .docs-toc ul {
            list-style: none;
        }

        .docs-toc li {
            margin-bottom: 10px;
        }

        .docs-toc a {
            color: #C2D0B6;
            text-decoration: none;
            font-size: 0.88rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .docs-toc a:hover {
            color: var(--ecco-azul-cielo);
        }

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

    <header>
        <nav>
            <div class="header-brand">
                <img src="img/logo.png" alt="Logo" class="header-logo">
                <h1>Plataforma WEB de Aprendizaje, Tips y Normatividades para la IA Generativa y Agéntica</h1>
            </div>
            <a href="logout.jsp">Cerrar Sesión →</a>
        </nav>
    </header>

    <div class="docs-layout">
        
        <!-- Columna 1: Sidebar de navegación -->
        <aside class="docs-sidebar">
            <h3 style="color: var(--ecco-celeste); font-size: 1rem; margin-bottom: 15px;">Gestión de Módulos</h3>
            <a href="admin_panel.jsp" class="sidebar-link active"><i class="fa-solid fa-gauge"></i> Panel Admin (Guías)</a>
            <a href="tips.jsp" class="sidebar-link"><i class="fa-solid fa-lightbulb"></i> Tips y Prompts</a>
            <a href="consejos.jsp" class="sidebar-link"><i class="fa-solid fa-star"></i> Consejos</a>
            <a href="normatividad.jsp" class="sidebar-link"><i class="fa-solid fa-scale-balanced"></i> Normativas</a>
        </aside>

        <!-- Columna 2: Contenido Principal -->
        <main class="docs-main-content" style="background: rgba(44, 58, 30, 0.85); padding: 30px; border-radius: 12px; border: 1px solid var(--ecco-border);">
            <div class="header-bar" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h2 style="color: var(--ecco-celeste); font-size: 1.3rem;"><i class="fa-solid fa-screwdriver-wrench"></i> Panel Admin: Guías y Registros</h2>
            </div>

            <div style="background: rgba(108, 166, 205, 0.1); border: 1px solid var(--ecco-azul-cielo); padding: 15px; border-radius: 8px; margin-bottom: 20px; font-size: 0.9rem;">
                <p style="color: var(--ecco-celeste); margin-bottom: 5px;"><strong>Bienvenido, <%= session.getAttribute("nombreAdmin") %></strong></p>
                <p style="color: #C2D0B6;">Rol actual: <em><%= session.getAttribute("rolUsuario") %></em></p>
            </div>

            <div class="search-filter-bar" style="margin-bottom: 20px;">
                <input type="text" id="buscadorModulo" class="search-input" placeholder="Buscar registro por título..." style="width:100%; padding:10px; background:var(--ecco-negro); border:1px solid var(--ecco-border); color:var(--ecco-celeste); border-radius:6px;">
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
                            String claseBadge = (nivel != null && nivel.equalsIgnoreCase("basico")) ? "badge" : "badge badge-intermedio";
                            String textoNivel = (nivel != null) ? nivel.toUpperCase() : "GENERAL";
            %>
            <div class="card filtrable" data-categoria="<%= nivel != null ? nivel.toLowerCase() : "" %>" style="margin-bottom: 15px; background: rgba(11,15,18,0.5); padding: 15px; border-radius: 8px; border: 1px solid var(--ecco-border);">
                <span class="<%= claseBadge %>"><%= textoNivel %></span>
                <h3 style="color: var(--ecco-celeste); margin: 8px 0;"><%= (titulo != null) ? titulo : "" %></h3>
                <p style="color: #C2D0B6; font-size: 0.9rem;"><%= (leccionBreve != null) ? leccionBreve : "" %></p>
                
                <div class="clearfix" style="margin-top: 15px; display: flex; gap: 10px; align-items: center;">
                    <!-- Botón Editar -->
                    <a href="editar.jsp?modulo=guia&id=<%= idGuia %>" class="btn-leer" style="background: var(--ecco-azul-cielo); color: var(--ecco-negro); padding: 6px 15px; border-radius: 4px; text-decoration: none; font-weight: bold; font-size: 0.85rem;">
                        <i class="fa-solid fa-pen-to-square"></i> EDITAR
                    </a>

                    <!-- Formulario Eliminar -->
                    <form action="eliminar.jsp" method="POST" style="display:inline; margin:0;" onsubmit="return confirm('¿Estás seguro de que deseas eliminar esta guía?');">
                        <input type="hidden" name="modulo" value="guia">
                        <input type="hidden" name="id" value="<%= idGuia %>">
                        <button type="submit" style="background: #c83232; color: #fff; border: none; padding: 6px 15px; border-radius: 4px; font-weight: bold; font-size: 0.85rem; cursor: pointer;">
                            <i class="fa-solid fa-trash"></i> ELIMINAR
                        </button>
                    </form>
                </div>
            </div>
            <% 
                        }
                    }
                } catch (Exception e) {
                    out.println("<p style='color: #E57373;'>Error al cargar los registros: " + e.getMessage() + "</p>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (st != null) st.close(); } catch (Exception e) {}
                    try { if (conn != null) conn.close(); } catch (Exception e) {}
                }
            %>
            <div id="sinResultados" class="no-results" style="display:none; text-align:center; padding:15px; color:#C2D0B6;">No se encontraron registros que coincidan con tu búsqueda.</div>
        </main>

        <!-- Columna 3: Tabla de contenidos / Acciones -->
        <aside class="docs-toc">
            <h4>Acciones</h4>
            <ul>
                <li><a href="nuevaGuia.jsp"><i class="fa-solid fa-plus"></i> Nueva Guía</a></li>
                <li><a href="guias.jsp"><i class="fa-solid fa-eye"></i> Ver Vista Pública</a></li>
                <li><a href="logout.jsp"><i class="fa-solid fa-right-from-bracket"></i> Cerrar Sesión</a></li>
            </ul>
        </aside>

    </div>

    <button id="btnSubir" class="btn-subir" title="Ir arriba">↑</button>

    <footer style="margin-top: 80px; padding: 25px 20px; background-color: var(--ecco-verde-oscuro); border-top: 1px solid var(--ecco-border); text-align: center; color: var(--ecco-celeste);">
    <div style="max-width: 900px; margin: 0 auto; font-size: 0.85rem; line-height: 1.6;">
        <p style="font-size: 0.78rem; color: #8FA87B;">&copy; 2026 Todos los derechos reservados. Uso académico e institucional. 
           | <a href="faq_privacidad.jsp" style="color: var(--ecco-azul-cielo); text-decoration: underline;">Política de Privacidad y FAQ</a>
        </p>
    </div>
    </footer>

    <script src="js/main.js"></script>
</body>
</html>