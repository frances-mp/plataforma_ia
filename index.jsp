<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    boolean sesionActiva = session.getAttribute("adminLogueado") != null && (Boolean) session.getAttribute("adminLogueado");
    
    String url = "jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8";
    Class.forName("com.mysql.jdbc.Driver");
    Connection conn = DriverManager.getConnection(url, "root", "");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plataforma WEB - IA Generativa &amp; Agéntica (Paleta ECCO 5 Colores)</title>
    <style>
        /* Mapeo exacto de los 5 colores de la Paleta ECCO de la imagen */
        :root {
            --ecco-negro: #0B0F12;      /* Color 5: Fondo general */
            --ecco-verde-oscuro: #2C3A1E; /* Color 4: Tarjetas y contenedores */
            --ecco-verde-oliva: #7A8B3A;  /* Color 3: Acentos y detalles naturales */
            --ecco-azul-cielo: #6CA6CD;   /* Color 2: Botones y bordes interactivos */
            --ecco-celeste: #D2E8F3;     /* Color 1: Textos claros y hovers */
            --ecco-border: #3F4F35;      /* Borde sutil derivado */
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif; }
        body { background-color: var(--ecco-negro); color: var(--ecco-celeste); overflow-x: hidden; scroll-behavior: smooth; }

        .page-container { display: flex; min-height: 100vh; }

        /* Columna Izquierda */
        aside.left-sidebar {
            width: 260px; background: var(--ecco-verde-oscuro); padding: 25px 20px; position: fixed; height: 100vh; overflow-y: auto; border-right: 1px solid var(--ecco-border); z-index: 10;
        }
        aside.left-sidebar h3 { font-size: 0.95rem; color: var(--ecco-celeste); margin-bottom: 20px; border-bottom: 1px solid var(--ecco-border); padding-bottom: 10px; letter-spacing: 1px; }
        aside.left-sidebar ul { list-style: none; }
        aside.left-sidebar li { margin-bottom: 12px; }
        aside.left-sidebar a { color: #A8B89E; text-decoration: none; font-size: 0.9rem; transition: 0.2s; display: block; padding: 8px 10px; border-radius: 6px; }
        aside.left-sidebar a:hover { background: rgba(108, 166, 205, 0.15); color: var(--ecco-celeste); }

        /* Contenido Central */
        main.main-content {
            margin-left: 260px; margin-right: 280px; flex: 1; padding: 35px; max-width: 950px;
        }

        /* Columna Derecha */
        aside.right-sidebar {
            width: 280px; background: var(--ecco-verde-oscuro); padding: 25px 20px; position: fixed; right: 0; height: 100vh; overflow-y: auto; border-left: 1px solid var(--ecco-border); z-index: 10;
        }
        aside.right-sidebar h3 { font-size: 0.85rem; color: #A8B89E; text-transform: uppercase; margin-bottom: 12px; letter-spacing: 1px; }
        .search-box { width: 100%; padding: 10px 14px; background: var(--ecco-negro); border: 1px solid var(--ecco-border); border-radius: 8px; color: var(--ecco-celeste); margin-bottom: 20px; font-size: 0.9rem; }
        .search-box:focus { outline: none; border-color: var(--ecco-azul-cielo); }

        /* Barra superior */
        .top-nav {
            display: flex; flex-wrap: wrap; gap: 10px; background: var(--ecco-verde-oscuro); padding: 18px 22px; border-radius: 12px; margin-bottom: 30px; border: 1px solid var(--ecco-border); align-items: center; justify-content: space-between;
        }
        .top-nav a { color: var(--ecco-celeste); text-decoration: none; font-size: 0.85rem; font-weight: 600; padding: 8px 14px; background: var(--ecco-negro); border-radius: 6px; border: 1px solid var(--ecco-border); transition: 0.2s; }
        .top-nav a:hover { background: var(--ecco-azul-cielo); color: var(--ecco-negro); border-color: var(--ecco-azul-cielo); }

        /* Tarjetas */
        .card {
            background: var(--ecco-verde-oscuro); padding: 30px; border-radius: 12px; margin-bottom: 25px; border-left: 4px solid var(--ecco-verde-oliva); border-top: 1px solid var(--ecco-border); border-right: 1px solid var(--ecco-border); border-bottom: 1px solid var(--ecco-border); box-shadow: 0 8px 24px rgba(0,0,0,0.5);
        }
        .card h3 { color: var(--ecco-celeste); margin-bottom: 12px; font-size: 1.25rem; font-weight: 600; }
        .card p { color: #C2D0B6; font-size: 0.95rem; margin-bottom: 20px; line-height: 1.6; }

        .code-snippet {
            background: var(--ecco-negro); color: var(--ecco-azul-cielo); padding: 14px; border-radius: 8px; font-family: monospace; font-size: 0.9rem; margin-bottom: 20px; border: 1px solid var(--ecco-border); overflow-x: auto;
        }

        /* Botones de acción */
        .btn {
            display: inline-block; padding: 10px 20px; background: var(--ecco-azul-cielo); color: var(--ecco-negro); font-weight: 700; text-decoration: none; border-radius: 8px; border: none; cursor: pointer; transition: 0.2s; font-size: 0.9rem;
        }
        .btn:hover { background: #85B8DE; }
        .btn-secondary { background: var(--ecco-negro); color: var(--ecco-celeste); border: 1px solid var(--ecco-border); }
        .btn-secondary:hover { background: var(--ecco-verde-oliva); color: #fff; }

        footer { text-align: center; padding: 30px; border-top: 1px solid var(--ecco-border); margin-top: 50px; color: #8F9E85; font-size: 0.85rem; line-height: 1.5; }

        @media (max-width: 1150px) { aside.right-sidebar { display: none; } main.main-content { margin-right: 0; } }
        @media (max-width: 800px) { aside.left-sidebar { display: none; } main.main-content { margin-left: 0; padding: 20px; } }
    </style>
</head>
<body>

    <div class="page-container">
        <!-- ASIDE IZQUIERDO -->
        <aside class="left-sidebar">
            <h3>ÍNDICE DE MÓDULOS</h3>
            <ul>
                <li><a href="#inicio">Inicio / Resumen</a></li>
                <li><a href="#modulo1">1.1 Fundamentos IA Generativa</a></li>
                <li><a href="#modulo1">1.2 Introducción IA Agéntica</a></li>
                <li><a href="#modulo2">2.1 Redacción de Prompts (Tips)</a></li>
                <li><a href="#modulo3">3.1 Leyes y Regulaciones (Normas)</a></li>
                <li><a href="admin_panel.jsp">Panel de Control</a></li>
            </ul>
        </aside>

        <!-- CONTENIDO PRINCIPAL -->
        <main class="main-content" id="inicio">
            <nav class="top-nav">
                <a href="#inicio">INICIO</a>
                <a href="#modulo1">MÓDULO 1: APRENDIZAJE</a>
                <a href="#modulo2">MÓDULO 2: TIPS</a>
                <a href="#modulo3">MÓDULO 3: NORMATIVIDAD</a>
                <% if (!sesionActiva) { %>
                    <a href="login.jsp" style="background: var(--ecco-azul-cielo); color: var(--ecco-negro);">INICIAR SESIÓN</a>
                <% } else { %>
                    <a href="admin_panel.jsp" style="background: var(--ecco-verde-oliva); color: #fff;">IR AL PANEL (ADMIN)</a>
                <% } %>
            </nav>

            <section class="card" id="modulo1">
                <h3>NIVEL PRINCIPIANTE: Guía Rápida de IA Generativa</h3>
                <p>Aprende a identificar tu variante de IA Generativa, principios de parametrización en entorno y técnicas de estructuración de prompts básicos bajo estándares de diseño limpio.</p>
                <a href="#" class="btn" onclick="alert('Abriendo lección completa de Guías...')">LEER GUÍA COMPLETA</a>
            </section>

            <section class="card" id="modulo2">
                <h3>TIP DEL DÍA: Optimización de Prompts</h3>
                <p>Usa delimitadores avanzados para aislar la instrucción del texto a procesar de forma segura en tus agentes.</p>
                <div class="code-snippet">Resume: [Insert text here] usando delimitadores """..."""</div>
                <button class="btn btn-secondary" onclick="alert('¡Prompt copiado al portapapeles!')">COPIAR PROMPT</button>
            </section>

            <section class="card" id="modulo3">
                <h3>NORMATIVA CLAVE: Resumen del AI Act (UE)</h3>
                <p>Lineamientos normativos sobre transparencia, clasificación de riesgo y uso ético de modelos generativos y agénticos en entornos institucionales.</p>
                <a href="#" class="btn btn-secondary" onclick="alert('Consultando repositorio de leyes...')">CONSULTAR LEYES</a>
            </section>

            <footer>
                <p>Plataforma de carácter informativo. No emite certificaciones oficiales.<br>
                © 2026 Plataforma IA - Ingeniería de Software (Paleta ECCO 5 Colores Naturaleza/Cielo).</p>
            </footer>
        </main>

        <!-- ASIDE DERECHO -->
        <aside class="right-sidebar">
            <h3>ACCESO RÁPIDO</h3>
            <input type="search" class="search-box" placeholder="Buscar temas...">
            
            <h3 style="margin-top: 25px;">RECIENTES</h3>
            <ul style="list-style: none;">
                <li style="margin-bottom: 12px;"><a href="#modulo1" style="color: var(--ecco-celeste); text-decoration: none; font-size: 0.88rem;">Guía de Orquestación de Agentes</a></li>
                <li style="margin-bottom: 12px;"><a href="#modulo3" style="color: var(--ecco-celeste); text-decoration: none; font-size: 0.88rem;">Última Norma Agregada (AI Act)</a></li>
                <li style="margin-bottom: 12px;"><a href="#modulo2" style="color: var(--ecco-celeste); text-decoration: none; font-size: 0.88rem;">Tip de Escritura de Prompts</a></li>
            </ul>
        </aside>
    </div>
</body>
</html>
<% 
    if(conn != null && !conn.isClosed()) {
        conn.close();
    }
%>