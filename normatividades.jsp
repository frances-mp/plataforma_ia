<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String url = "jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8";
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
    <title>Módulo de Normatividades</title>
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

    <div class="container">
        <div class="header-bar">
            <h2><i class="fa-solid fa-scale-balanced"></i> Módulo de Normatividades y Uso Ético</h2>
        </div>

        <div class="search-filter-bar">
            <input type="text" id="buscadorModulo" class="search-input" placeholder="Buscar normativa, ley o artículo...">
                <select id="filtroModulo" class="filter-select">
            <option value="todos">Todas las normativas</option>
            <option value="reglamentación internacional">Reglamentación Internacional</option>
            <option value="política institucional">Política Institucional</option>
            <option value="ética y transparencia">Ética y Transparencia</option>
                </select>
        </div>

        <%
            try {
                if (conn != null) {
                    st = conn.createStatement();
                    rs = st.executeQuery("SELECT * FROM normatividades");
                    while(rs.next()) {
                        String tipoNorma = rs.getString("tipo_norma");
                        String titulo = rs.getString("titulo");
                        String documento = rs.getString("documento");
                        Date fecha = rs.getDate("fecha_actualizacion");
        %>
        <div class="card filtrable" data-categoria="<%= tipoNorma != null ? tipoNorma.toLowerCase() : "" %>">
            <span class="badge"><%= (tipoNorma != null) ? tipoNorma : "General" %></span>
            <h3><%= (titulo != null) ? titulo : "" %></h3>
            <p><%= (documento != null) ? documento : "" %></p>
            <span class="fecha">Actualización: <%= (fecha != null) ? fecha.toString() : "N/D" %></span>
        </div>
        <% 
                    }
                }
            } catch (Exception e) {
                out.println("<p style='color: red;'>Error al cargar las normatividades: " + e.getMessage() + "</p>");
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (st != null) st.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        %>
        <div id="sinResultados" class="no-results">No se encontraron normatividades que coincidan con tu búsqueda.</div>
    </div>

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