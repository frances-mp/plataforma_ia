<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    String mensaje = "";
    String tipoMensaje = "";
    
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String nombre = request.getParameter("nombre") != null ? request.getParameter("nombre").trim() : "";
        String usuario = request.getParameter("usuario") != null ? request.getParameter("usuario").trim() : "";
        String correo = request.getParameter("correo") != null ? request.getParameter("correo").trim() : ""; // Opcional
        String password = request.getParameter("password") != null ? request.getParameter("password").trim() : "";
        
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false", "root", "");
            
            // Insertamos el nuevo registro incluyendo el campo usuario
            ps = conn.prepareStatement("INSERT INTO administradores (nombre, usuario, correo, password_hash, rol) VALUES (?, ?, ?, ?, 'Estudiante')");
            ps.setString(1, nombre);
            ps.setString(2, usuario);
            ps.setString(3, correo);
            ps.setString(4, password);
            
            int filas = ps.executeUpdate();
            if (filas > 0) {
                mensaje = "¡Registro exitoso! Ya puedes iniciar sesión.";
                tipoMensaje = "exito";
            } else {
                mensaje = "No se pudo completar el registro.";
                tipoMensaje = "error";
            }
        } catch (Exception e) {
            mensaje = "Error (Es posible que el usuario ya exista): " + e.getMessage();
            tipoMensaje = "error";
        } finally {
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
    <title>Registro - Plataforma IA</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body class="page-form">

    <header>
        <nav>
            <div class="header-brand">
                <img src="img/logo.png" alt="Logo" class="header-logo">
                <h1>Plataforma WEB de Aprendizaje, Tips y Normatividades para la IA Generativa y Agéntica</h1>
            </div>
            <a href="login.jsp" class="btn-regresar"><i class="fa-solid fa-arrow-left" style="margin-right: 6px;"></i> Volver al Login</a>
        </nav>
    </header>

    <main>
        <div class="form-card">
            <div class="brand-logo">
                <i class="fa-solid fa-user-plus" style="font-size: 2rem; color: var(--ecco-azul-cielo); margin-bottom: 8px;"></i>
                <h1>Nuevo Registro</h1>
                <span>Crear cuenta institucional</span>
            </div>

            <% if (!mensaje.isEmpty()) { %>
                <div class="<%= tipoMensaje %>"><%= mensaje %></div>
            <% } %>

<form method="POST" accept-charset="UTF-8">
                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="nombre">Nombre Completo <span class="required-mark">*</span></label>
                    <input type="text" id="nombre" name="nombre" placeholder="Ingresa tu nombre" maxlength="50" oninput="if(this.value.length >= 50) { alert('Este campo está limitado a 50 caracteres'); }" required>
                </div>

                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="usuario">Usuario <span class="required-mark">*</span></label>
                    <input type="text" id="usuario" name="usuario" placeholder="Elige un nombre de usuario" maxlength="30" oninput="if(this.value.length >= 30) { alert('Este campo está limitado a 30 caracteres'); }" required>
                </div>

                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="correo">Correo Electrónico (Opcional)</label>
                    <input type="email" id="correo" name="correo" placeholder="correo@gmail.com" maxlength="100" oninput="if(this.value.length >= 100) { alert('Este campo está limitado a 100 caracteres'); }">
                </div>
                
                <div class="form-group" style="margin-bottom: 18px;">
                    <label for="password">Contraseña <span class="required-mark">*</span></label>
                    <input type="password" id="password" name="password" placeholder="••••••••" maxlength="50" oninput="if(this.value.length >= 50) { alert('Este campo está limitado a 50 caracteres'); }" required>
                </div>
                </form>

                <p style="font-size: 11px !important; color: var(--ecco-celeste); margin-top: -8px; margin-bottom: 18px; opacity: 0.8;">
                    Los campos marcados con <span class="required-mark">*</span> son obligatorios.
                </p>

                <div class="action-buttons">
                    <button type="submit" class="btn-guardar">
                        <i class="fa-solid fa-floppy-disk" style="margin-right: 6px;"></i> REGISTRARSE
                    </button>
                    
                    <a href="login.jsp" class="btn-registrar-link">
                        <i class="fa-solid fa-right-to-bracket" style="margin-right: 6px;"></i> IR AL LOGIN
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