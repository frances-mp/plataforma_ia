<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plataforma WEB de Aprendizaje - IA Generativa y Agéntica</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>

    <!-- Sección 1: Tu fondo1.jpg con parallax -->
    <section class="hero-section">
        <img src="img/logo.png" alt="Logo Universidad" class="home-logo">
        <h1>Plataforma WEB de Aprendizaje, Tips y Normatividades para la IA Generativa y Agéntica</h1>
        <p>Espacio institucional de desarrollo académico enfocado en la ingeniería de prompts, buenas prácticas de desarrollo y el marco normativo actual.</p>
        <a href="#modulos" class="scroll-indicator">
            <span>Módulos</span> <i class="fa-solid fa-arrow-down"></i>
        </a>
    </section>

    <!-- Contenedor de Módulos -->
    <div class="modules-wrapper" id="modulos">
        <div class="container-home">
            <h2>Módulos</h2>
            
            <div class="nav-grid">
                <a href="guias.jsp" class="nav-btn">
                    <i class="fa-solid fa-book-open nav-icon"></i>
                    Guías de Aprendizaje
                    <span>Niveles Básico e Intermedio</span>
                </a>
                
                <a href="tips.jsp" class="nav-btn">
                    <i class="fa-solid fa-lightbulb nav-icon"></i>
                    Tips y Prompts
                    <span>Estrategias de interacción</span>
                </a>
                
                <a href="consejos.jsp" class="nav-btn">
                    <i class="fa-solid fa-graduation-cap nav-icon"></i>
                    Consejos Prácticos
                    <span>Buenas prácticas y validación</span>
                </a>
                
                <a href="normatividades.jsp" class="nav-btn">
                    <i class="fa-solid fa-scale-balanced nav-icon"></i>
                    Normatividades
                    <span>Marco legal y uso ético</span>
                </a>
            </div>

            <div class="session-bar">
                <div class="session-actions">
                    <a href="login.jsp" class="btn-admin">
                        <i class="fa-solid fa-lock"></i> Iniciar Sesión
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Sección 2: Tu capa2.png completa con el texto claro -->
    <section class="parallax-seccion-2">
        <div class="contenido-seccion" style="position: relative; z-index: 2;">
            <h2 style="color: var(--ecco-celeste); font-size: 1.5rem; margin-bottom: 8px;">Aprende y aplica la IA con criterio</h2>
            <p style="color: #C2D0B6; max-width: 650px; margin: 0 auto; font-size: 0.95rem; line-height: 1.4;">
                Consulta guías prácticas, mejora tus prompts y conoce las reglas básicas para usar estas herramientas en tus proyectos escolares y profesionales.
            </p>
        </div>
    </section>

    <!-- Footer -->
    <footer style="margin-top: 80px; padding: 25px 20px; background-color: var(--ecco-verde-oscuro); border-top: 1px solid var(--ecco-border); text-align: center; color: var(--ecco-celeste);">
    <div style="max-width: 900px; margin: 0 auto; font-size: 0.85rem; line-height: 1.6;">
        <p style="font-size: 0.78rem; color: #8FA87B;">&copy; 2026 Todos los derechos reservados. Uso académico e institucional. 
           | <a href="faq_privacidad.jsp" style="color: var(--ecco-azul-cielo); text-decoration: underline;">Política de Privacidad y FAQ</a>
        </p>
    </div>
</footer>
</html>