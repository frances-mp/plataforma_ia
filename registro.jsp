<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    String mensaje = "";
    String tipoMensaje = "error";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String nombre = request.getParameter("nombre") != null ? request.getParameter("nombre").trim() : "";
        String correo = request.getParameter("correo") != null ? request.getParameter("correo").trim() : "";
        String pass = request.getParameter("password") != null ? request.getParameter("password").trim() : "";

        Connection conn = null;
        PreparedStatement psCheck = null;
        PreparedStatement psInsert = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8", "root", "");

            psCheck = conn.prepareStatement("SELECT id_admin FROM administradores WHERE correo = ?");
            psCheck.setString(1, correo);
            rs = psCheck.executeQuery();

            if (rs.next()) {
                mensaje = "Este correo electrónico ya está registrado.";
            } else {
                psInsert = conn.prepareStatement("INSERT INTO administradores (nombre, correo, password_hash) VALUES (?, ?, ?)");
                psInsert.setString(1, nombre);
                psInsert.setString(2, correo);
                psInsert.setString(3, pass);
                psInsert.executeUpdate();

                tipoMensaje = "exito";
                mensaje = "¡Registro exitoso! Ya puedes iniciar sesión.";
            }
        } catch (Exception e) {
            mensaje = "Error al registrar: " + e.getMessage();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (psCheck != null) psCheck.close(); } catch (Exception e) {}
            try { if (psInsert != null) psInsert.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Crear Cuenta - Plataforma IA</title>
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
<body style="background-color: var(--ecco-negro); color: var(--ecco-celeste); min-height: 100vh; display: flex; flex-direction: column;">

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

    <!-- Main principal con un padding vertical cómodo para evitar cortes -->
    <main style="flex: 1; display: flex; justify-content: center; align-items: center; padding: 40px 20px;">
        <div class="login-card" style="width: 100%; max-width: 420px; background: var(--ecco-verde-oscuro); padding: 35px; border-radius: 12px; border: 1px solid var(--ecco-border); box-shadow: 0 10px 30px rgba(0,0,0,0.6);">
            <div class="brand-logo" style="text-align: center; margin-bottom: 25px;">
                <i class="fa-solid fa-user-plus" style="font-size: 2rem; color: var(--ecco-azul-cielo); margin-bottom: 8px;"></i>
                <h1 style="color: var(--ecco-celeste); font-size: 1.25rem; margin-top: 5px;">Crear Cuenta</h1>
                <span style="color: #C2D0B6; font-size: 0.82rem;">Acceso a Plataforma Agéntica</span>
            </div>

            <% if (!mensaje.isEmpty()) { %>
                <div class="<%= tipoMensaje.equals("exito") ? "exito" : "error" %>" style="padding: 10px; border-radius: 6px; font-size: 0.85rem; margin-bottom: 15px; text-align: center;"><%= mensaje %></div>
            <% } %>

            <form method="POST">
                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="nombre" style="display: block; color: var(--ecco-celeste); font-size: 0.88rem; margin-bottom: 6px; font-weight: 600;">Nombre Completo</label>
                    <input type="text" id="nombre" name="nombre" class="form-control" placeholder="Tu nombre" required style="width: 100%; padding: 11px; background: var(--ecco-negro); border: 1px solid var(--ecco-border); color: var(--ecco-celeste); border-radius: 6px; font-size: 0.9rem; outline: none;">
                </div>

                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="correo" style="display: block; color: var(--ecco-celeste); font-size: 0.88rem; margin-bottom: 6px; font-weight: 600;">Correo Electrónico</label>
                    <input type="email" id="correo" name="correo" class="form-control" placeholder="usuario@correo.com" required style="width: 100%; padding: 11px; background: var(--ecco-negro); border: 1px solid var(--ecco-border); color: var(--ecco-celeste); border-radius: 6px; font-size: 0.9rem; outline: none;">
                </div>
                
                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="password" style="display: block; color: var(--ecco-celeste); font-size: 0.88rem; margin-bottom: 6px; font-weight: 600;">Contraseña</label>
                    <input type="password" id="password" name="password" class="form-control" placeholder="••••••••" required style="width: 100%; padding: 11px; background: var(--ecco-negro); border: 1px solid var(--ecco-border); color: var(--ecco-celeste); border-radius: 6px; font-size: 0.9rem; outline: none;">
                </div>

                <button type="submit" class="btn btn-block" style="width: 100%; padding: 11px; background: var(--ecco-azul-cielo); color: var(--ecco-negro); border: none; border-radius: 6px; font-weight: bold; cursor: pointer; font-size: 0.9rem; margin-top: 10px;">
                    <i class="fa-solid fa-check"></i> COMPLETAR REGISTRO
                </button>
            </form>

            <a href="login.jsp" class="back-link" style="display: block; text-align: center; color: #C2D0B6; text-decoration: none; font-size: 0.82rem; margin-top: 20px;">¿Ya tienes cuenta? Inicia sesión aquí</a>
            <a href="index.jsp" class="back-link" style="display: block; text-align: center; color: #C2D0B6; text-decoration: none; font-size: 0.82rem; margin-top: 10px;">← Volver al sitio principal</a>
        </div>
    </main>

    <!-- Botón flotante para subir -->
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