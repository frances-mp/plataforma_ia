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

    <div class="parallax-bg"></div>
    <div class="parallax-grid"></div>

    <section class="hero-section">
        <img src="img/logo.png" alt="Logo Universidad" class="home-logo">
        <h1>Plataforma WEB de Aprendizaje, Tips y Normatividades para la IA Generativa y Agéntica</h1>
        <p>Espacio institucional de desarrollo académico enfocado en la ingeniería de prompts, buenas prácticas de desarrollo y el marco normativo actual.</p>
        <a href="#modulos" class="scroll-indicator">
            <span>Explorar Módulos</span> <i class="fa-solid fa-arrow-down"></i>
        </a>
    </section>

    <div class="modules-wrapper" id="modulos">
        <div class="container-home">
            <h2>Módulos del Sistema</h2>
            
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
                    <a href="login.jsp" class="btn btn-admin">
                        <i class="fa-solid fa-lock"></i> Panel de Administración
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- ÚNICO AGREGADO: Footer Institucional -->
    <footer>
        <div class="footer-content">
            <p><strong>Plataforma WEB de Aprendizaje - IA Generativa e IA Agéntica</strong></p>
            <p>Universidad de Londres | Licenciatura en Tecnologías de la Información</p>
            <p>&copy; 2026 Todos los derechos reservados. Uso académico e institucional.</p>
        </div>
    </footer>

</body>
</html>