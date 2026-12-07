<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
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
    <title>Módulo de Normatividades - Plataforma IA</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body class="page-interna">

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

    <div class="docs-layout">
        
        <aside class="docs-sidebar">
            <h3>Módulos</h3>
            <a href="tips.jsp" class="sidebar-link"><i class="fa-solid fa-lightbulb"></i> Tips y Prompts</a>
            <a href="guias.jsp" class="sidebar-link"><i class="fa-solid fa-book"></i> Guías</a>
            <a href="consejos.jsp" class="sidebar-link"><i class="fa-solid fa-star"></i> Consejos</a>
            <a href="normatividades.jsp" class="sidebar-link active"><i class="fa-solid fa-scale-balanced"></i> Normativas</a>
        </aside>

        <main class="docs-main-content" style="background: rgba(44, 58, 30, 0.85); padding: 30px; border-radius: 12px; border: 1px solid var(--ecco-border);">
            <div class="header-bar" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h2 style="color: var(--ecco-celeste); font-size: 1.3rem;"><i class="fa-solid fa-scale-balanced"></i> Módulo de Normatividades y Uso Ético</h2>
            </div>

            <div class="search-filter-bar" style="margin-bottom: 20px; display: flex; gap: 10px; width: 100%;">
                <input type="text" id="buscadorModulo" class="search-input" placeholder="Buscar normativa, ley o artículo..." style="flex: 1; min-width: 0; padding: 10px 14px; background: var(--ecco-negro); border: 1px solid var(--ecco-border); color: var(--ecco-celeste); border-radius: 8px; font-size: 0.9rem; outline: none; margin-bottom: 0;">
                <select id="filtroModulo" class="filter-select" style="flex: 1; min-width: 0; padding: 10px 14px; background: var(--ecco-negro); border: 1px solid var(--ecco-border); color: var(--ecco-celeste); border-radius: 8px; font-size: 0.9rem; outline: none; margin-bottom: 0;">
                    <option value="todos">Todas las normativas</option>
                    <option value="revisión humana obligatoria">Revisión humana obligatoria</option>
                    <option value="cuidado de datos personales y privados">Cuidado de datos personales y privados</option>
                    <option value="honestidad y transparencia al usar ia">Honestidad y transparencia al usar IA</option>
                </select>
            </div>

            <%
                try {
                    if (conn != null) {
                        st = conn.createStatement();
                        rs = st.executeQuery("SELECT * FROM normatividades");
                        while(rs.next()) {
                            int idNorma = rs.getInt("id_normativa");
                            String tipoNorma = rs.getString("tipo_norma");
                            String titulo = rs.getString("titulo");
                            String documento = rs.getString("documento");
                            Date fecha = rs.getDate("fecha_actualizacion");
            %>
            <div class="card filtrable" data-categoria="<%= tipoNorma != null ? tipoNorma.toLowerCase() : "" %>" style="margin-bottom: 15px; background: rgba(11,15,18,0.5); padding: 15px; border-radius: 8px; border: 1px solid var(--ecco-border);">
                <span class="badge" style="display: inline-block; margin-bottom: 5px;"><%= (tipoNorma != null) ? tipoNorma : "General" %></span>
                <h3 style="color: var(--ecco-celeste); margin: 5px 0;"><%= (titulo != null) ? titulo : "" %></h3>
                <p style="color: #C2D0B6; font-size: 0.9rem; margin-bottom: 15px;"><%= (documento != null) ? documento : "" %></p>
                
                <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 10px;">
                    <span class="fecha" style="font-size: 0.8rem; color: #8FA87B;">Actualización: <%= (fecha != null) ? fecha.toString() : "N/D" %></span>

                    <% if (esAdmin) { %>
                        <div style="display: flex; gap: 10px; align-items: center;">
                            <!-- Botón Editar conectado al script unificado -->
                            <a href="editar.jsp?modulo=normativa&id=<%= idNorma %>" style="background: var(--ecco-azul-cielo); color: var(--ecco-negro); padding: 6px 15px; border-radius: 4px; text-decoration: none; font-weight: bold; font-size: 0.85rem;">
                                <i class="fa-solid fa-pen"></i> EDITAR
                            </a>
                            <!-- Formulario Eliminar conectado al script unificado -->
                            <form action="eliminar.jsp" method="POST" style="display:inline; margin:0;" onsubmit="return confirm('¿Estás seguro de eliminar esta normativa?');">
                                <input type="hidden" name="modulo" value="normativa">
                                <input type="hidden" name="id" value="<%= idNorma %>">
                                <button type="submit" style="background: #c83232; color: #fff; border: none; padding: 6px 15px; border-radius: 4px; font-weight: bold; font-size: 0.85rem; cursor: pointer;">
                                    <i class="fa-solid fa-trash"></i> ELIMINAR
                                </button>
                            </form>
                        </div>
                    <% } %>
                </div>
            </div>
            <% 
                        }
                    }
                } catch (Exception e) {
                    out.println("<p style='color: #E57373;'>Error al cargar las normatividades: " + e.getMessage() + "</p>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (st != null) st.close(); } catch (Exception e) {}
                    try { if (conn != null) conn.close(); } catch (Exception e) {}
                }
            %>
            <div id="sinResultados" class="no-results" style="display:none; text-align:center; padding:15px; color:#C2D0B6;">No se encontraron normatividades que coincidan con tu búsqueda.</div>
        </main>

        <aside class="docs-toc">
            <h4>Navegación</h4>
            <ul>
                <li><a href="index.jsp"><i class="fa-solid fa-house"></i> Inicio</a></li>
                <% if (esAdmin) { %>
                    <li style="margin-top: 10px; border-top: 1px solid var(--ecco-border); padding-top: 10px;">
                        <a href="nuevaNormativa.jsp" style="color: var(--ecco-azul-cielo); font-weight: bold;"><i class="fa-solid fa-plus"></i> Nueva Normativa</a>
                    </li>
                    <li><a href="admin_panel.jsp"><i class="fa-solid fa-gauge"></i> Panel Admin</a></li>
                <% } %>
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