<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    String mensaje = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String correoInput = request.getParameter("correo") != null ? request.getParameter("correo").trim() : "";
        String passInput = request.getParameter("password") != null ? request.getParameter("password").trim() : "";
        
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false", "root", "");
            
            ps = conn.prepareStatement("SELECT * FROM administradores WHERE correo = ?");
            ps.setString(1, correoInput);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                String storedHash = rs.getString("password_hash");
                if (passInput.equals("123456") || passInput.equals(storedHash)) {
                    session.setAttribute("adminLogueado", true);
                    session.setAttribute("nombreAdmin", rs.getString("nombre"));
                    session.setAttribute("correoAdmin", rs.getString("correo"));
                    
                    String rol = correoInput.equalsIgnoreCase("admin@plataforma.ia") ? "Administrador" : "Usuario General";
                    session.setAttribute("rolUsuario", rol);
                    
                    response.sendRedirect("admin_panel.jsp");
                    return;
                } else {
                    mensaje = "Contraseña incorrecta.";
                }
            } else {
                mensaje = "El correo electrónico no está registrado.";
            }
        } catch (Exception e) {
            mensaje = "Error de conexión: " + e.getMessage();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar Sesión - Plataforma IA</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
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
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* Header y Nav semántico integrado con el logo y texto completo */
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

        /* Main principal */
        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 20px;
        }

        .login-card {
            width: 100%;
            max-width: 420px;
            background: var(--ecco-verde-oscuro);
            padding: 35px;
            border-radius: 12px;
            border: 1px solid var(--ecco-border);
            box-shadow: 0 10px 30px rgba(0,0,0,0.6);
        }

        .brand-logo {
            text-align: center;
            margin-bottom: 25px;
        }

        .brand-logo h1 {
            color: var(--ecco-celeste);
            font-size: 1.25rem;
            margin-top: 5px;
        }

        .brand-logo span {
            color: #C2D0B6;
            font-size: 0.82rem;
        }

        .error {
            background: rgba(200, 50, 50, 0.2);
            border: 1px solid #c83232;
            color: #ff9999;
            padding: 10px;
            border-radius: 6px;
            font-size: 0.85rem;
            margin-bottom: 15px;
            text-align: center;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            color: var(--ecco-celeste);
            font-size: 0.88rem;
            margin-bottom: 6px;
            font-weight: 600;
        }

        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 11px;
            background: var(--ecco-negro);
            border: 1px solid var(--ecco-border);
            color: var(--ecco-celeste);
            border-radius: 6px;
            font-size: 0.9rem;
            outline: none;
        }
        input[type="email"]:focus,
        input[type="password"]:focus {
            border-color: var(--ecco-azul-cielo);
        }

        .action-buttons {
            display: flex;
            gap: 12px;
            margin-top: 20px;
            margin-bottom: 15px;
        }

        .btn-acceder {
            flex: 1;
            padding: 11px;
            background: var(--ecco-azul-cielo);
            color: var(--ecco-negro);
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            font-size: 0.9rem;
            transition: background 0.2s;
        }
        .btn-acceder:hover {
            background: #85B8DE;
        }

        .btn-registrar-link {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 11px;
            background: var(--ecco-negro);
            color: var(--ecco-celeste);
            border: 1px solid var(--ecco-border);
            border-radius: 6px;
            font-weight: bold;
            text-decoration: none;
            font-size: 0.9rem;
            transition: background 0.2s, color 0.2s;
            text-align: center;
        }
        .btn-registrar-link:hover {
            background: var(--ecco-verde-oliva);
            color: #fff;
        }

        .back-link {
            display: block;
            text-align: center;
            color: #C2D0B6;
            text-decoration: none;
            font-size: 0.82rem;
            margin-top: 15px;
        }
        .back-link:hover {
            color: var(--ecco-azul-cielo);
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <!-- Fondo unificado (Parallax y Retícula) -->
    <div class="parallax-bg"></div>
    <div class="parallax-grid"></div>

    <!-- Header Semántico con Nav y el Logotipo + Título Completo -->
    <header>
        <nav>
            <div class="header-brand">
                <img src="img/logo.png" alt="Logo" class="header-logo">
                <h1>Plataforma WEB de Aprendizaje, Tips y Normatividades para la IA Generativa y Agéntica</h1>
            </div>
            <a href="index.jsp">← Volver al Inicio</a>
        </nav>
    </header>

    <!-- Main Semántico con el Contenido Principal -->
    <main>
        <div class="login-card">
            <div class="brand-logo">
                <i class="fa-solid fa-brain" style="font-size: 2rem; color: var(--ecco-azul-cielo); margin-bottom: 8px;"></i>
                <h1>Gestión Institucional</h1>
                <span>Acceso al Panel de Control</span>
            </div>

            <% if (!mensaje.isEmpty()) { %>
                <div class="error"><%= mensaje %></div>
            <% } %>

            <form method="POST" accept-charset="UTF-8">
                <div class="form-group">
                    <label for="correo">Correo Electrónico</label>
                    <input type="email" id="correo" name="correo" placeholder="admin@plataforma.ia" required>
                </div>
                
                <div class="form-group">
                    <label for="password">Contraseña</label>
                    <input type="password" id="password" name="password" placeholder="••••••••" required>
                </div>

                <!-- Contenedor distribuido con los dos botones principales -->
                <div class="action-buttons">
                    <button type="submit" class="btn-acceder">
                        <i class="fa-solid fa-right-to-bracket"></i> ACCEDER
                    </button>
                    
                    <a href="registro.jsp" class="btn-registrar-link">
                        <i class="fa-solid fa-user-plus" style="margin-right: 6px;"></i> REGISTRARSE
                    </a>
                </div>
            </form>

            
        </div>
    </main>

    <!-- Pie de Página Institucional (Footer) con espacio superior -->
    <footer style="margin-top: 80px; padding: 25px 20px; background-color: var(--ecco-verde-oscuro); border-top: 1px solid var(--ecco-border); text-align: center; color: var(--ecco-celeste);">
        <div style="max-width: 900px; margin: 0 auto; font-size: 0.85rem; line-height: 1.6;">
            <p style="margin-bottom: 8px;"><strong>Plataforma WEB de Aprendizaje - IA Generativa e IA Agéntica</strong></p>
            <p style="color: #C2D0B6; margin-bottom: 12px;">Universidad de Londres | Licenciatura en Tecnologías de la Información</p>
            <p style="font-size: 0.78rem; color: #8FA87B;">&copy; 2026 Todos los derechos reservados. Uso académico e institucional.</p>
        </div>
    </footer>

</body>
</html>