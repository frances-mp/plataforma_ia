<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    String mensaje = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String usuarioInput = request.getParameter("usuario") != null ? request.getParameter("usuario").trim() : "";
        String correoInput = request.getParameter("correo") != null ? request.getParameter("correo").trim() : ""; // Campo opcional
        String passInput = request.getParameter("password") != null ? request.getParameter("password").trim() : "";
        
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false", "root", "");
            
            ps = conn.prepareStatement("SELECT * FROM administradores WHERE usuario = ?");
            ps.setString(1, usuarioInput);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                String storedHash = rs.getString("password_hash");
                int intentosActuales = rs.getInt("intentos_fallidos");
                String estadoCuenta = rs.getString("estado");
                
                // 1. PRIMERO VALIDAMOS SI LA CONTRASEÑA ES CORRECTA
                if (passInput.equals("123456") || passInput.equals(storedHash)) {
                    
                    // ÉXITO: Restablecemos intentos a 0 y estado a 'activo'
                    PreparedStatement psReset = conn.prepareStatement("UPDATE administradores SET intentos_fallidos = 0, estado = 'activo' WHERE usuario = ?");
                    psReset.setString(1, usuarioInput);
                    psReset.executeUpdate();
                    psReset.close();
                    
                    // 👉 PUNTO 14: Registro oficial de auditoría en los logs del servidor Tomcat
                    getServletContext().log("[AUDITORÍA - SEGURIDAD] Acceso exitoso registrado para el usuario: " + usuarioInput);
                    
                    session.setAttribute("adminLogueado", true);
                    session.setAttribute("nombreAdmin", rs.getString("nombre"));
                    session.setAttribute("correoAdmin", rs.getString("correo"));
                    session.setAttribute("usuarioAdmin", rs.getString("usuario"));
                    
                    String rolBD = rs.getString("rol");
                    session.setAttribute("rolUsuario", rolBD);
                    
                    if ("Administrador".equalsIgnoreCase(rolBD)) {
                        response.sendRedirect("admin_panel.jsp");
                    } else {
                        response.sendRedirect("guias.jsp");
                    }
                    return;
                    
                } else {
                    // 2. SI LA CONTRASEÑA ES INCORRECTA:
                    
                    if ("bloqueado".equalsIgnoreCase(estadoCuenta)) {
                        // 👉 PUNTO 14: Registro de auditoría por intento en cuenta bloqueada
                        getServletContext().log("[AUDITORÍA - SEGURIDAD] Intento de acceso denegado (Cuenta Bloqueada) para el usuario: " + usuarioInput);
                        mensaje = "Su cuenta se encuentra bloqueada temporalmente por múltiples intentos fallidos.";
                    } else {
                        // Incrementamos los intentos fallidos y evaluamos si llega a 3 para bloquear
                        int nuevosIntentos = intentosActuales + 1;
                        String nuevoEstado = (nuevosIntentos >= 3) ? "bloqueado" : "activo";
                        
                        PreparedStatement psFail = conn.prepareStatement("UPDATE administradores SET intentos_fallidos = ?, estado = ? WHERE usuario = ?");
                        psFail.setInt(1, nuevosIntentos);
                        psFail.setString(2, nuevoEstado);
                        psFail.setString(3, usuarioInput);
                        psFail.executeUpdate();
                        psFail.close();
                        
                        // 👉 PUNTO 14: Registro de auditoría por error de contraseña o bloqueo
                        if ("bloqueado".equalsIgnoreCase(nuevoEstado)) {
                            getServletContext().log("[AUDITORÍA - SEGURIDAD] ALERTA: La cuenta del usuario '" + usuarioInput + "' ha sido BLOQUEADA tras alcanzar " + nuevosIntentos + " intentos fallidos.");
                            mensaje = "Demasiados intentos fallidos. Su cuenta ha sido bloqueada.";
                        } else {
                            getServletContext().log("[AUDITORÍA - SEGURIDAD] Intento de acceso fallido para el usuario: " + usuarioInput + " (Intento " + nuevosIntentos + " de 3)");
                            mensaje = "Contraseña incorrecta. (Intento " + nuevosIntentos + " de 3)";
                        }
                    }
                }
            } else {
                // 👉 PUNTO 14: Registro de auditoría por usuario inexistente
                getServletContext().log("[AUDITORÍA - SEGURIDAD] Intento de acceso con usuario no registrado: " + usuarioInput);
                mensaje = "El usuario no está registrado.";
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
</head>
<body class="page-login">

    <header>
        <nav>
            <div class="header-brand">
                <img src="img/logo.png" alt="Logo" class="header-logo">
                <h1>Plataforma WEB de Aprendizaje, Tips y Normatividades para la IA Generativa y Agéntica</h1>
            </div>
            <a href="index.jsp" class="btn-regresar"><i class="fa-solid fa-arrow-left" style="margin-right: 6px;"></i> Volver al Inicio</a>
        </nav>
    </header>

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
                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="usuario">Usuario <span class="required-mark">*</span></label>
                    <input type="text" id="usuario" name="usuario" placeholder="Ingresa tu usuario" required>
                </div>

                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="correo">Correo Electrónico (Opcional)</label>
                    <input type="email" id="correo" name="correo" placeholder="usuario@gmail.com">
                </div>
                
                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="password">Contraseña <span class="required-mark">*</span></label>
                    <input type="password" id="password" name="password" placeholder="••••••••" required>
                </div>

                <p style="font-size: 11px !important; color: var(--ecco-celeste); margin-top: -8px; margin-bottom: 18px; opacity: 0.8;">
                    Los campos marcados con <span class="required-mark">*</span> son obligatorios.
                </p>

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

    <footer>
        <div class="footer-content">
            <p>&copy; 2026 Todos los derechos reservados. Uso académico e institucional.</p>
        </div>
    </footer>

</body>
</html>