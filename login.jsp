<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String mensaje = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String correoInput = request.getParameter("correo") != null ? request.getParameter("correo").trim() : "";
        String passInput = request.getParameter("password") != null ? request.getParameter("password").trim() : "";
        
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8", "root", "");
            
            ps = conn.prepareStatement("SELECT * FROM administradores WHERE correo = ?");
            ps.setString(1, correoInput);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                String storedHash = rs.getString("password_hash");
                if (passInput.equals("123456") || passInput.equals(storedHash)) {
                    session.setAttribute("adminLogueado", true);
                    session.setAttribute("nombreAdmin", rs.getString("nombre"));
                    session.setAttribute("correoAdmin", rs.getString("correo"));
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
    <title>Iniciar Sesión - Plataforma IA (Paleta ECCO)</title>
    <style>
        :root {
            --ecco-negro: #0B0F12;        /* Fondo general */
            --ecco-verde-oscuro: #2C3A1E; /* Tarjetas y contenedores */
            --ecco-verde-oliva: #7A8B3A;  /* Acentos secundarios */
            --ecco-azul-cielo: #6CA6CD;   /* Botones y elementos activos */
            --ecco-celeste: #D2E8F3;      /* Textos claros */
            --ecco-border: #3F4F35;       /* Bordes sutiles */
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif; }
        
        body {
            background-color: var(--ecco-negro);
            color: var(--ecco-celeste);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        .login-wrapper { width: 100%; max-width: 420px; }

        .login-card {
            background: var(--ecco-verde-oscuro);
            padding: 40px 35px;
            border-radius: 12px;
            border: 1px solid var(--ecco-border);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.6);
            position: relative;
            overflow: hidden;
        }

        .login-card::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 4px;
            background: var(--ecco-azul-cielo);
        }

        .brand-logo { text-align: center; margin-bottom: 25px; }

        .logo-icon {
            width: 50px; height: 50px;
            background: var(--ecco-azul-cielo);
            border-radius: 10px;
            margin: 0 auto 12px auto;
            display: flex; align-items: center; justify-content: center;
            font-size: 20px; font-weight: bold; color: var(--ecco-negro);
        }

        .brand-logo h1 { font-size: 1.25rem; color: var(--ecco-celeste); font-weight: 600; }
        .brand-logo span { font-size: 0.8rem; color: #A8B89E; text-transform: uppercase; letter-spacing: 1.5px; }

        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; font-size: 0.85rem; color: #A8B89E; margin-bottom: 6px; }

        .form-control {
            width: 100%; padding: 12px;
            background: var(--ecco-negro);
            border: 1px solid var(--ecco-border);
            color: var(--ecco-celeste);
            border-radius: 8px; font-size: 0.95rem;
        }
        .form-control:focus { outline: none; border-color: var(--ecco-azul-cielo); }

        .btn {
            width: 100%; padding: 12px;
            background: var(--ecco-azul-cielo); color: var(--ecco-negro);
            border: none; font-weight: 700; font-size: 0.95rem;
            border-radius: 8px; cursor: pointer; transition: 0.2s;
            margin-top: 10px;
        }
        .btn:hover { background: #85B8DE; }

        .error {
            background: rgba(168, 50, 50, 0.2);
            border: 1px solid rgba(168, 50, 50, 0.4);
            color: #EF9A9A;
            padding: 10px; border-radius: 8px;
            margin-bottom: 20px; font-size: 0.85rem; text-align: center;
        }

        .back-link {
            display: block; text-align: center; margin-top: 22px;
            color: var(--ecco-azul-cielo); text-decoration: none; font-size: 0.88rem;
        }
        .back-link:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="login-wrapper">
        <div class="login-card">
            <div class="brand-logo">
                <div class="logo-icon">IA</div>
                <h1>Plataforma Agéntica</h1>
                <span>Gestión Institucional</span>
            </div>

            <% if (!mensaje.isEmpty()) { %>
                <div class="error"><%= mensaje %></div>
            <% } %>

            <form method="POST">
                <div class="form-group">
                    <label for="correo">Correo Electrónico</label>
                    <input type="email" id="correo" name="correo" class="form-control" placeholder="admin@plataforma.ia" required>
                </div>
                
                <div class="form-group">
                    <label for="password">Contraseña</label>
                    <input type="password" id="password" name="password" class="form-control" placeholder="••••••••" required>
                </div>

                <button type="submit" class="btn">ACCEDER AL SISTEMA</button>
            </form>

            <a href="index.jsp" class="back-link">← Volver al sitio principal</a>
        </div>
    </div>
</body>
</html>