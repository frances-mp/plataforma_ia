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

        body {
            background-color: var(--ecco-negro);
            color: var(--ecco-celeste);
            overflow-x: hidden;
        }

        /* --- CAPAS DE FONDO PARALLAX --- */
        .parallax-bg {
            position: fixed;
            top: -10%;
            left: -10%;
            width: 120%;
            height: 120%;
            z-index: -2;
            background: 
                radial-gradient(circle at 20% 30%, rgba(122, 139, 58, 0.22) 0%, transparent 45%),
                radial-gradient(circle at 80% 70%, rgba(108, 166, 205, 0.18) 0%, transparent 50%),
                linear-gradient(135deg, #0B0F12 0%, #151E12 50%, #0B0F12 100%);
            transition: transform 0.1s ease-out;
        }

        .parallax-grid {
            position: fixed;
            top: -10%;
            left: -10%;
            width: 120%;
            height: 120%;
            z-index: -1;
            background-image: 
                linear-gradient(rgba(63, 79, 53, 0.15) 1px, transparent 1px),
                linear-gradient(90deg, rgba(63, 79, 53, 0.15) 1px, transparent 1px);
            background-size: 50px 50px;
            transition: transform 0.15s ease-out;
        }

        /* --- SECCIÓN HERO (PANTALLA COMPLETA CON PARALLAX) --- */
        .hero-section {
            min-height: 85vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 40px 20px;
            position: relative;
        }

        .hero-badge {
            display: inline-block;
            padding: 6px 16px;
            background: rgba(108, 166, 205, 0.15);
            border: 1px solid var(--ecco-azul-cielo);
            color: var(--ecco-azul-cielo);
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: bold;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            margin-bottom: 20px;
            animation: fadeInDown 0.8s ease forwards;
        }

        .hero-section h1 {
            max-width: 850px;
            font-size: 2.1rem;
            line-height: 1.3;
            color: var(--ecco-celeste);
            text-shadow: 0 4px 15px rgba(0, 0, 0, 0.8);
            margin-bottom: 20px;
            animation: fadeInUp 0.9s ease forwards;
        }

        .hero-section p {
            max-width: 680px;
            color: #C2D0B6;
            font-size: 1.05rem;
            line-height: 1.6;
            margin-bottom: 35px;
            animation: fadeInUp 1.1s ease forwards;
        }

        .scroll-indicator {
            color: var(--ecco-azul-cielo);
            font-size: 0.85rem;
            letter-spacing: 1px;
            animation: bounce 2s infinite;
            text-decoration: none;
        }

        /* --- CONTENEDOR PRINCIPAL DE MÓDULOS --- */
        .modules-wrapper {
            padding: 20px 20px 80px 20px;
            display: flex;
            justify-content: center;
        }

        .container {
            max-width: 960px;
            width: 100%;
            background: rgba(44, 58, 30, 0.82);
            backdrop-filter: blur(12px);
            padding: 45px;
            border-radius: 16px;
            border: 1px solid var(--ecco-border);
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.75);
            text-align: center;
        }

        .container h2 {
            font-size: 1.3rem;
            color: var(--ecco-celeste);
            margin-bottom: 30px;
        }

        /* Cuadrícula con perspectiva 3D */
        .nav-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 22px;
            margin-bottom: 35px;
            perspective: 1000px;
        }

        /* Tarjetas 3D */
        .nav-btn {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 28px 20px;
            background: rgba(11, 15, 18, 0.9);
            color: var(--ecco-celeste);
            text-decoration: none;
            border-radius: 12px;
            border: 1px solid var(--ecco-border);
            font-weight: bold;
            font-size: 1.05rem;
            transition: transform 0.35s cubic-bezier(0.16, 1, 0.3, 1), box-shadow 0.35s ease, background 0.3s ease, border-color 0.3s ease;
            box-shadow: 0 8px 20px rgba(0,0,0,0.45);
            transform-style: preserve-3d;
        }

        .nav-btn span {
            font-size: 0.82rem;
            font-weight: normal;
            color: #A8B89E;
            margin-top: 8px;
        }

        .nav-btn:hover {
            background: var(--ecco-verde-oliva);
            color: #ffffff;
            border-color: var(--ecco-azul-cielo);
            transform: translateY(-10px) rotateX(6deg) rotateY(-4deg) scale(1.03);
            box-shadow: 0 18px 35px rgba(108, 166, 205, 0.35);
        }

        .nav-btn:hover span {
            color: var(--ecco-celeste);
        }

        .session-bar {
            margin-top: 30px;
            border-top: 1px solid var(--ecco-border);
            padding-top: 25px;
        }

        .btn {
            display: inline-block;
            padding: 13px 28px;
            background: var(--ecco-azul-cielo);
            color: var(--ecco-negro);
            font-weight: bold;
            text-decoration: none;
            border-radius: 8px;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(108, 166, 205, 0.35);
        }

        .btn:hover {
            background: #85B8DE;
            transform: translateY(-3px) scale(1.02);
            box-shadow: 0 8px 25px rgba(108, 166, 205, 0.55);
        }

        /* Animaciones Keyframes */
        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(25px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% { transform: translateY(0); }
            40% { transform: translateY(-8px); }
            60% { transform: translateY(-4px); }
        }

        @media (max-width: 768px) {
            .hero-section h1 { font-size: 1.5rem; }
            .container { padding: 25px; }
            .nav-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

    <!-- Capas independientes para el efecto Parallax -->
    <div class="parallax-bg" id="layerBg"></div>
    <div class="parallax-grid" id="layerGrid"></div>

    <!-- Sección Hero Superior -->
    <section class="hero-section" id="heroContent">
        
        <h1>Plataforma WEB de Aprendizaje, Tips, Consejos y Normatividades para la IA Generativa – IA Agéntica</h1>
        <p>Explora guías estructuradas, bibliotecas de prompts listos para copiar, buenas prácticas y el marco regulatorio vigente para el uso responsable de la Inteligencia Artificial.</p>
        <a href="#modulos" class="scroll-indicator">↓ EXPLORAR MÓDULOS ↓</a>
    </section>

    <!-- Sección de Módulos con Efecto 3D -->
    <section class="modules-wrapper" id="modulos">
        <div class="container">
            <h2>Selecciona un Módulo del Sistema</h2>
            
            <div class="nav-grid">
                <a href="guias.jsp" class="nav-btn">
                    📚 Módulo 1: Aprendizaje (Guías)
                    <span>Lecciones de nivel básico e intermedio</span>
                </a>
                <a href="tips.jsp" class="nav-btn">
                    ⚡ Módulo 2: Tips (Prompts)
                    <span>Prompts optimizados copiables en 1 clic</span>
                </a>
                <a href="consejos.jsp" class="nav-btn">
                    💡 Módulo 3: Consejos
                    <span>Recomendaciones metodológicas y buenas prácticas</span>
                </a>
                <a href="normatividades.jsp" class="nav-btn">
                    ⚖️ Módulo 4: Normatividades
                    <span>Marco ético, legal y regulación AI Act</span>
                </a>
            </div>

            <div class="session-bar">
                <% if (!sesionActiva) { %>
                    <a href="login.jsp" class="btn">INICIAR SESIÓN / ADMINISTRACIÓN</a>
                <% } else { %>
                    <a href="admin_panel.jsp" class="btn" style="background: var(--ecco-verde-oliva); color: #fff;">IR AL PANEL (<%= rolUsuario.toUpperCase() %>)</a>
                <% } %>
            </div>
        </div>
    </section>

    <!-- Script de Parallax Multicapa (Scroll + Movimiento de Mouse) -->
    <script>
        const layerBg = document.getElementById('layerBg');
        const layerGrid = document.getElementById('layerGrid');
        const heroContent = document.getElementById('heroContent');

        // 1. Efecto Parallax al hacer Scroll vertical
        window.addEventListener('scroll', () => {
            const scrollY = window.scrollY;
            layerBg.style.transform = `translateY(${scrollY * 0.15}px)`;
            layerGrid.style.transform = `translateY(${scrollY * 0.35}px)`;
            heroContent.style.transform = `translateY(${scrollY * 0.25}px)`;
            heroContent.style.opacity = Math.max(1 - scrollY / 500, 0);
        });

        // 2. Efecto Parallax interactivo con el movimiento del ratón
        document.addEventListener('mousemove', (e) => {
            const x = (window.innerWidth / 2 - e.pageX) / 40;
            const y = (window.innerHeight / 2 - e.pageY) / 40;
            layerGrid.style.transform = `translate(${x}px, ${y + window.scrollY * 0.35}px)`;
        });
    </script>
</body>
</html>