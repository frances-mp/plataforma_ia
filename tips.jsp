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
    } catch (Exception e) {
        // Manejo de conexión
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Módulo de Tips y Prompts</title>
    <style>
        :root { --ecco-negro: #0B0F12; --ecco-verde-oscuro: #2C3A1E; --ecco-verde-oliva: #7A8B3A; --ecco-azul-cielo: #6CA6CD; --ecco-celeste: #D2E8F3; --ecco-border: #3F4F35; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif; }
        body { background-color: var(--ecco-negro); color: var(--ecco-celeste); padding: 40px; }
        .container { max-width: 900px; width: 100%; margin: 0 auto; background: var(--ecco-verde-oscuro); padding: 35px; border-radius: 12px; border: 1px solid var(--ecco-border); box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
        .header-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; border-bottom: 1px solid var(--ecco-border); padding-bottom: 15px; }
        h2 { color: var(--ecco-celeste); font-size: 1.2rem; }
        .btn-regresar { padding: 8px 14px; background: var(--ecco-negro); color: var(--ecco-celeste); border: 1px solid var(--ecco-border); text-decoration: none; border-radius: 6px; font-size: 0.85rem; font-weight: bold; }
        .btn-regresar:hover { background: var(--ecco-verde-oliva); color: #fff; }
        .card { background: var(--ecco-negro); padding: 20px; border-radius: 8px; margin-bottom: 20px; border: 1px solid var(--ecco-border); border-left: 4px solid var(--ecco-verde-oliva); }
        .card h3 { color: var(--ecco-celeste); font-size: 1.05rem; margin-bottom: 8px; }
        .card p { color: #C2D0B6; font-size: 0.88rem; line-height: 1.5; margin-bottom: 10px; }
        .code-snippet { background: #151C22; color: var(--eico-azul-cielo, #6CA6CD); padding: 10px 14px; border-radius: 6px; font-family: monospace; font-size: 0.85rem; margin-bottom: 12px; border: 1px solid var(--ecco-border); overflow-x: auto; white-space: pre-wrap; }
        .btn-copiar { display: inline-block; padding: 6px 14px; background: var(--ecco-azul-cielo); color: var(--ecco-negro); font-weight: bold; text-decoration: none; border-radius: 5px; font-size: 0.8rem; border: none; cursor: pointer; float: right; }
        .btn-copiar:hover { background: #85B8DE; }
        .clearfix::after { content: ""; clear: both; display: table; }
    </style>
    <script>
        function copiarPromptSeguro(button) {
            // Lee el texto directamente desde el atributo data-prompt de forma limpia
            var texto = button.getAttribute("data-prompt");
            
            navigator.clipboard.writeText(texto).then(function() {
                alert("¡Prompt copiado al portapapeles con éxito!");
            }).catch(function(err) {
                alert("Error al copiar el prompt: " + err);
            });
        }
    </script>
</head>
<body>
    <div class="container">
        <div class="header-bar">
            <h2>⚡ Módulo de Tips y Prompts (Copiables con 1 Clic)</h2>
            <a href="index.jsp" class="btn-regresar">← Volver al Inicio</a>
        </div>

        <%
            try {
                if (conn != null) {
                    st = conn.createStatement();
                    rs = st.executeQuery("SELECT * FROM tips");
                    while(rs.next()) {
                        String titulo = rs.getString("titulo");
                        String descripcion = rs.getString("descripcion_tip");
                        String prompt = rs.getString("ejemplo_prompt");
                        
                        // Protegemos las comillas dobles para que no rompan el atributo HTML
                        String promptHtml = (prompt != null) ? prompt.replace("\"", "&quot;") : "";
        %>
        <div class="card">
            <h3><%= (titulo != null) ? titulo : "" %></h3>
            <p><%= (descripcion != null) ? descripcion : "" %></p>
            <div class="code-snippet"><%= (prompt != null) ? prompt : "" %></div>
            <div class="clearfix">
                <!-- Se pasa el texto mediante el atributo data-prompt -->
                <button class="btn-copiar" data-prompt="<%= promptHtml %>" onclick="copiarPromptSeguro(this)">COPIAR PROMPT</button>
            </div>
        </div>
        <% 
                    }
                }
            } catch (Exception e) {
                out.println("<p style='color: red;'>Error al cargar los tips: " + e.getMessage() + "</p>");
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (st != null) st.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        %>
    </div>

    <!-- Botón Flotante para Subir -->
    <button id="btnSubir" title="Ir arriba" style="position: fixed; bottom: 25px; right: 25px; width: 45px; height: 45px; background-color: var(--ecco-azul-cielo); color: var(--ecco-negro); border: 1px solid var(--ecco-border); border-radius: 50%; font-size: 20px; font-weight: bold; cursor: pointer; display: none; align-items: center; justify-content: center; box-shadow: 0 4px 12px rgba(0,0,0,0.5); z-index: 9999;">↑</button>

    <script>
        var btnSubir = document.getElementById("btnSubir");

        window.addEventListener("scroll", function() {
            if (document.body.scrollTop > 200 || document.documentElement.scrollTop > 200) {
                btnSubir.style.display = "flex";
            } else {
                btnSubir.style.display = "none";
            }
        });

        btnSubir.addEventListener("click", function() {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        });
    </script>
</body>
</html>