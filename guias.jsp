<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String url = "jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8";
    Class.forName("com.mysql.jdbc.Driver");
    Connection conn = DriverManager.getConnection(url, "root", "");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Módulo de Aprendizaje - Guías</title>
    <style>
        :root { --ecco-negro: #0B0F12; --ecco-verde-oscuro: #2C3A1E; --ecco-verde-oliva: #7A8B3A; --ecco-azul-cielo: #6CA6CD; --ecco-celeste: #D2E8F3; --ecco-border: #3F4F35; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif; }
        body { background-color: var(--ecco-negro); color: var(--ecco-celeste); padding: 40px; }
        .container { max-width: 900px; margin: 0 auto; background: var(--ecco-verde-oscuro); padding: 35px; border-radius: 12px; border: 1px solid var(--ecco-border); box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
        .header-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; border-bottom: 1px solid var(--ecco-border); padding-bottom: 15px; }
        h2 { color: var(--ecco-celeste); font-size: 1.2rem; }
        .btn-regresar { padding: 8px 14px; background: var(--ecco-negro); color: var(--ecco-celeste); border: 1px solid var(--ecco-border); text-decoration: none; border-radius: 6px; font-size: 0.85rem; font-weight: bold; }
        .btn-regresar:hover { background: var(--ecco-verde-oliva); color: #fff; }
        .card { background: var(--ecco-negro); padding: 20px; border-radius: 8px; margin-bottom: 20px; border: 1px solid var(--ecco-border); border-left: 4px solid var(--ecco-verde-oliva); }
        .card h3 { color: var(--ecco-celeste); font-size: 1.05rem; margin-bottom: 8px; }
        .card p { color: #C2D0B6; font-size: 0.88rem; line-height: 1.5; margin-bottom: 12px; }
        .badge { display: inline-block; padding: 3px 8px; border-radius: 4px; font-size: 0.7rem; font-weight: bold; text-transform: uppercase; margin-bottom: 8px; }
        .badge-basico { background: rgba(108, 166, 205, 0.2); color: var(--ecco-azul-cielo); border: 1px solid var(--ecco-azul-cielo); }
        .badge-intermedio { background: rgba(122, 139, 58, 0.3); color: #C2D0B6; border: 1px solid var(--ecco-verde-oliva); }
        .btn-leer { display: inline-block; padding: 6px 14px; background: var(--ecco-azul-cielo); color: var(--ecco-negro); font-weight: bold; text-decoration: none; border-radius: 5px; font-size: 0.8rem; float: right; }
        .btn-leer:hover { background: #85B8DE; }
        .clearfix::after { content: ""; clear: both; display: table; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header-bar">
            <h2>📚 Módulo de Aprendizaje: Guías (Básico e Intermedio)</h2>
            <a href="index.jsp" class="btn-regresar">← Volver al Inicio</a>
        </div>

        <%
            Statement st = conn.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM guias");
            while(rs.next()) {
                String nivel = rs.getString("nivel");
        %>
        <div class="card">
            <span class="badge <%= nivel.equals("basico") ? "badge-basico" : "badge-intermedio" %>">Nivel: <%= nivel.toUpperCase() %></span>
            <h3><%= rs.getString("titulo") %></h3>
            <p><%= rs.getString("leccion") %></p>
            <div class="clearfix">
                <a href="#" class="btn-leer" onclick="alert('Abriendo lección completa...')">LEER LECCIÓN</a>
            </div>
        </div>
        <% } conn.close(); %>
    </div>

    <!-- Botón Flotante para Subir -->
    <button id="btnSubir" onclick="window.scrollTo({top: 0, behavior: 'smooth'});" title="Ir arriba" style="position: fixed; bottom: 25px; right: 25px; width: 45px; height: 45px; background-color: var(--ecco-azul-cielo); color: var(--ecco-negro); border: 1px solid var(--ecco-border); border-radius: 50%; font-size: 20px; font-weight: bold; cursor: pointer; display: none; align-items: center; justify-content: center; box-shadow: 0 4px 12px rgba(0,0,0,0.5); z-index: 9999;">↑</button>
    <script>
        window.onscroll = function() {
            let boton = document.getElementById("btnSubir");
            if (document.body.scrollTop > 200 || document.documentElement.scrollTop > 200) { boton.style.display = "flex"; } else { boton.style.display = "none"; }
        };
    </script>
</body>
</html>