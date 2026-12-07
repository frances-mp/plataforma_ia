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
    <title>Módulo de Tips y Prompts - Plataforma IA</title>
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
            <a href="tips.jsp" class="sidebar-link active"><i class="fa-solid fa-lightbulb"></i> Tips y Prompts</a>
            <a href="guias.jsp" class="sidebar-link"><i class="fa-solid fa-book"></i> Guías</a>
            <a href="consejos.jsp" class="sidebar-link"><i class="fa-solid fa-star"></i> Consejos</a>
            <a href="normatividades.jsp" class="sidebar-link"><i class="fa-solid fa-scale-balanced"></i> Normativas</a>
        </aside>

        <main class="docs-main-content" style="background: rgba(44, 58, 30, 0.85); padding: 30px; border-radius: 12px; border: 1px solid var(--ecco-border);">
            <div class="header-bar" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h2 style="color: var(--ecco-celeste); font-size: 1.3rem;"><i class="fa-solid fa-bolt"></i> Módulo de Tips y Prompts (1 Clic)</h2>
            </div>

            <div class="search-filter-bar" style="margin-bottom: 20px;">
                <input type="text" id="buscadorModulo" class="search-input" placeholder="Buscar prompt por tema, rol o palabra clave..." style="width:100%; padding:10px; background:var(--ecco-negro); border:1px solid var(--ecco-border); color:var(--ecco-celeste); border-radius:6px;">
            </div>

            <%
                try {
                    if (conn != null) {
                        st = conn.createStatement();
                        rs = st.executeQuery("SELECT * FROM tips");
                        while(rs.next()) {
                            int idTip = rs.getInt("id_tip");
                            String titulo = rs.getString("titulo");
                            String descripcion = rs.getString("descripcion_tip");
                            String prompt = rs.getString("ejemplo_prompt");
                            String promptHtml = (prompt != null) ? prompt.replace("\"", "&quot;") : "";
            %>
            <div class="card filtrable" style="margin-bottom: 15px; background: rgba(11,15,18,0.5); padding: 15px; border-radius: 8px; border: 1px solid var(--ecco-border);">
                <h3 style="color: var(--ecco-celeste); margin: 0 0 8px 0;"><%= (titulo != null) ? titulo : "" %></h3>
                <p style="color: #C2D0B6; font-size: 0.9rem; margin-bottom: 10px;"><%= (descripcion != null) ? descripcion : "" %></p>
                <div class="code-snippet" style="background: var(--ecco-negro); padding: 10px; border-radius: 6px; border: 1px solid var(--ecco-border); font-family: monospace; font-size: 0.85rem; color: #E0E0E0; margin-bottom: 15px;"><%= (prompt != null) ? prompt : "" %></div>
                
                <div class="clearfix" style="display: flex; justify-content: space-between; align-items: center; margin-top: 10px;">
                    <button class="btn-copiar" data-prompt="<%= promptHtml %>" onclick="copiarPromptSeguro(this)" style="background: var(--ecco-azul-cielo); color: var(--ecco-negro); padding: 6px 15px; border-radius: 4px; font-weight: bold; font-size: 0.85rem; cursor: pointer; border: none;">COPIAR PROMPT</button>

                    <% if (esAdmin) { %>
                        <div style="display: flex; gap: 10px; align-items: center;">
                            <!-- Botón Editar conectado al script unificado -->
                            <a href="editar.jsp?modulo=tip&id=<%= idTip %>" style="background: var(--ecco-azul-cielo); color: var(--ecco-negro); padding: 6px 15px; border-radius: 4px; text-decoration: none; font-weight: bold; font-size: 0.85rem;">
                                <i class="fa-solid fa-pen"></i> EDITAR
                            </a>
                            <!-- Formulario Eliminar conectado al script unificado -->
                            <form action="eliminar.jsp" method="POST" style="display:inline; margin:0;" onsubmit="return confirm('¿Estás seguro de eliminar este tip?');">
                                <input type="hidden" name="modulo" value="tip">
                                <input type="hidden" name="id" value="<%= idTip %>">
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
                    out.println("<p style='color: #E57373;'>Error al cargar los tips: " + e.getMessage() + "</p>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (st != null) st.close(); } catch (Exception e) {}
                    try { if (conn != null) conn.close(); } catch (Exception e) {}
                }
            %>
            <div id="sinResultados" class="no-results" style="display:none; text-align:center; padding:15px; color:#C2D0B6;">No se encontraron prompts que coincidan con tu búsqueda.</div>
        </main>

        <aside class="docs-toc">
            <h4>Navegación</h4>
            <ul>
                <li><a href="index.jsp"><i class="fa-solid fa-house"></i> Inicio</a></li>
                <% if (esAdmin) { %>
                    <li style="margin-top: 10px; border-top: 1px solid var(--ecco-border); padding-top: 10px;">
                        <a href="nuevoTip.jsp" style="color: var(--ecco-azul-cielo); font-weight: bold;"><i class="fa-solid fa-plus"></i> Agregar Tip</a>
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