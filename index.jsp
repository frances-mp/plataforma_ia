<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    boolean sesionActiva = session.getAttribute("adminLogueado") != null && (Boolean) session.getAttribute("adminLogueado");
    String rolUsuario = (String) session.getAttribute("rolUsuario");
    if (rolUsuario == null) rolUsuario = "Invitado";
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plataforma WEB de Aprendizaje, Tips, Consejos y Normatividades para la IA Generativa – IA Agéntica</title>
    <style>
        :root {
            --ecco-negro: #0B0F12;        
            --ecco-verde-oscuro: #2C3A1E; 
            --ecco-verde-oliva: #7A8B3A;  
            --ecco-azul-cielo: #6CA6CD;   
            --ecco-celeste: #D2E8F3;      
            --ecco-border: #3F4F35;       
        }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif; }
        body { background-color: var(--ecco-negro); color: var(--ecco-celeste); padding: 40px; }
        .container { max-width: 900px; width: 100%; margin: 0 auto; background: var(--ecco-verde-oscuro); padding: 40px; border-radius: 12px; border: 1px solid var(--ecco-border); box-shadow: 0 10px 30px rgba(0,0,0,0.5); text-align: center; }
        h1 { font-size: 1.5rem; margin-bottom: 25px; line-height: 1.4; color: var(--ecco-celeste); }
        p { color: #C2D0B6; font-size: 0.95rem; margin-bottom: 30px; line-height: 1.6; }
        .nav-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px; margin-bottom: 30px; }
        .nav-btn { display: block; padding: 18px; background: var(--ecco-negro); color: var(--ecco-celeste); text-decoration: none; border-radius: 8px; border: 1px solid var(--ecco-border); font-weight: bold; transition: 0.2s; font-size: 0.95rem; }
        .nav-btn:hover { background: var(--ecco-azul-cielo); color: var(--ecco-negro); border-color: var(--ecco-azul-cielo); }
        .session-bar { margin-top: 25px; border-top: 1px solid var(--ecco-border); padding-top: 20px; }
        .btn { display: inline-block; padding: 10px 20px; background: var(--ecco-azul-cielo); color: var(--ecco-negro); font-weight: bold; text-decoration: none; border-radius: 6px; font-size: 0.9rem; }
        .btn:hover { background: #85B8DE; }

        /* Adaptabilidad para pantallas móviles pequeñas */
        @media (max-width: 600px) {
            body { padding: 15px; }
            .container { padding: 20px; }
            .nav-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Plataforma WEB de Aprendizaje, Tips, Consejos y Normatividades para la IA Generativa – IA Agéntica</h1>
        <p>Selecciona el módulo institucional al que deseas acceder para consultar guías estructuradas, herramientas rápidas de prompts, buenas prácticas o marcos normativos.</p>
        
        <div class="nav-grid">
            <a href="guias.jsp" class="nav-btn">📚 Módulo 1: Aprendizaje (Guías)</a>
            <a href="tips.jsp" class="nav-btn">⚡ Módulo 2: Tips (Prompts)</a>
            <a href="consejos.jsp" class="nav-btn">💡 Módulo 3: Consejos</a>
            <a href="normatividades.jsp" class="nav-btn">⚖️ Módulo 4: Normatividades</a>
        </div>

        <div class="session-bar">
            <% if (!sesionActiva) { %>
                <a href="login.jsp" class="btn">INICIAR SESIÓN / ADMINISTRACIÓN</a>
            <% } else { %>
                <a href="admin_panel.jsp" class="btn" style="background: var(--ecco-verde-oliva); color: #fff;">IR AL PANEL (<%= rolUsuario.toUpperCase() %>)</a>
            <% } %>
        </div>
    </div>
</body>
</html>