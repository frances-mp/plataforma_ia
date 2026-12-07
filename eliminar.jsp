<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    String modulo = request.getParameter("modulo");
    String idStr = request.getParameter("id");
    
    if (modulo != null && idStr != null && !idStr.isEmpty()) {
        String tabla = "";
        String pk = "";
        
        if (modulo.equalsIgnoreCase("usuario")) {
            tabla = "administradores";
            pk = "id_admin";
        } else if (modulo.equalsIgnoreCase("guia")) {
            tabla = "guias";
            pk = "id_guia";
        } else if (modulo.equalsIgnoreCase("tip")) {
            tabla = "tips";
            pk = "id_tip";
        } else if (modulo.equalsIgnoreCase("consejo")) {
            tabla = "consejos";
            pk = "id_consejo";
        } else if (modulo.equalsIgnoreCase("normativa")) {
            tabla = "normatividades";
            pk = "id_normativa";
        }
        
        if (!tabla.isEmpty()) {
            Connection conn = null;
            PreparedStatement ps = null;
            try {
                Class.forName("com.mysql.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/plataforma_ia?useUnicode=true&characterEncoding=UTF-8&useSSL=false", "root", "");
                
                String sql = "DELETE FROM " + tabla + " WHERE " + pk + " = ?";
                ps = conn.prepareStatement(sql);
                ps.setInt(1, Integer.parseInt(idStr));
                ps.executeUpdate();
                
            } catch (Exception e) {
                System.out.println("Error al eliminar: " + e.getMessage());
            } finally {
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
    }
    
    if (modulo != null && modulo.equalsIgnoreCase("tip")) {
        response.sendRedirect("tips.jsp");
    } else if (modulo != null && modulo.equalsIgnoreCase("consejo")) {
        response.sendRedirect("consejos.jsp");
    } else if (modulo != null && modulo.equalsIgnoreCase("normativa")) {
        response.sendRedirect("normatividades.jsp");
    } else {
        response.sendRedirect("admin_panel.jsp");
    }
%>