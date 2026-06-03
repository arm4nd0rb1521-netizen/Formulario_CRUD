<%@page import="java.sql.Statement" %>
<%@page import="java.sql.SQLException" %>
<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.Connection" %>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="CSS/tablas.css"/>
        
        <title>JSP Page</title>
    <script>
        function mensaje() {
            alert("Registro dado de alta");
            return false;
        }
    </script>
    </head>
        <%
            Connection con = null;
            Statement comandito = null;
            
            try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://"
                        + "localhost/emps?autoReconnect=true&useSSL=false", "root", "ces160408");
                
            } catch(SQLException error) {
                out.println(error.toString());
                error.printStackTrace();
            }
            
            comandito = con.createStatement();
            
            if(request.getParameter("agregar") != null) {
                String nombree = request.getParameter("nombre");
                String apellidoo = request.getParameter("apellido");
                String carreraa = request.getParameter("carrera");
                String[] idiomaa = request.getParameterValues("Idiomas");
                String idioma = "";
                if (idiomaa != null) {
                    for(int i = 0; i < idiomaa.length; i++){
                        idioma += idiomaa[i] + " "; 
                    }
                }
            
                String turnoo = request.getParameter("op");
            
                String becaaS = request.getParameter("beca");
                double becaa = Double.parseDouble(becaaS);
                
                comandito.executeUpdate("INSERT INTO alumnos(nombre, apellido, carrera, idiomas, turno, beca) VALUES('"+nombree+"', '"+apellidoo+"', '"+carreraa+"', '"+idioma+"', '"+turnoo+"', '"+becaa+"');");

                out.println("<script>mensaje();</script>");
                con.close();
                comandito.close();
            }
            
            if(request.getParameter("consultar") != null) {
                String idd = request.getParameter("id");
                int id = Integer.parseInt(idd);
                
                ResultSet rs = comandito.executeQuery("SELECT * FROM alumnos WHERE id = '"+id+"';");
                 if(rs.next()) {
                    out.println("<h1'>Registro encontrado</h1>");
                    out.println("<table border='1' class='consulta'>");

                        out.println("<tr>");
                        out.println("<th>ID</th>");
                        out.println("<th>Nombre</th>");
                        out.println("<th>Apellido</th>");
                        out.println("<th>Carrera</th>");
                        out.println("<th>Idiomas</th>");
                        out.println("<th>Turno</th>");
                        out.println("<th>Beca</th>");
                        out.println("</tr>");

                        out.println("<tr>");

                        out.println("<td>" + rs.getInt("id") + "</td>");
                        out.println("<td>" + rs.getString("nombre") + "</td>");
                        out.println("<td>" + rs.getString("apellido") + "</td>");
                        out.println("<td>" + rs.getString("carrera") + "</td>");
                        out.println("<td>" + rs.getString("idiomas") + "</td>");
                        out.println("<td>" + rs.getString("turno") + "</td>");
                        out.println("<td>" + rs.getDouble("beca") + "</td>");

                        out.println("</tr>");
                        

                        out.println("</table>");
                }else{
                    out.println("<script>alert('No se encontró el registro')</script>");
                }
                out.println("<script>alert('Consultando');</script>");
                con.close();
                comandito.close();
            }
            
            if(request.getParameter("eliminar") != null) {
                String idd = request.getParameter("id");
                int id = Integer.parseInt(idd);
                
                comandito.executeUpdate("DELETE FROM alumnos WHERE id = '"+id+"';");
                
                out.println("<script>alert('Registro eliminado');</script>");
                con.close();
                comandito.close();
            }

            if(request.getParameter("todo") != null) {
                ResultSet rs = comandito.executeQuery("SELECT * FROM alumnos");
                out.print("<h1>Todos los registros</h1>");
                out.println("<table border='1' class='consulta'>");

                out.println("<tr>");
                out.println("<th>ID</th>");
                out.println("<th>Nombre</th>");
                out.println("<th>Apellido</th>");
                out.println("<th>Carrera</th>");
                out.println("<th>Idiomas</th>");
                out.println("<th>Turno</th>");
                out.println("<th>Beca</th>");
                out.println("</tr>");

                while(rs.next()){

                    out.println("<tr>");

                    out.println("<td>" + rs.getInt("id") + "</td>");
                    out.println("<td>" + rs.getString("nombre") + "</td>");
                    out.println("<td>" + rs.getString("apellido") + "</td>");
                    out.println("<td>" + rs.getString("carrera") + "</td>");
                    out.println("<td>" + rs.getString("idiomas") + "</td>");
                    out.println("<td>" + rs.getString("turno") + "</td>");
                    out.println("<td>" + rs.getDouble("beca") + "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }
            
            if(request.getParameter("actualizar") != null) {
                int id = Integer.parseInt(request.getParameter("id"));

                String nombree = request.getParameter("nombre");
                String apellidoo = request.getParameter("apellido");
                String carreraa = request.getParameter("carrera");
                String turnoo = request.getParameter("op");
                String becaaS = request.getParameter("beca");
                String[] idiomaa = request.getParameterValues("Idiomas");

                String sql = "UPDATE alumnos SET ";
                boolean hayCambios = false;

                if(nombree != null && !nombree.trim().isEmpty()){
                    sql += "nombre='" + nombree + "',";
                    hayCambios = true;
                }

                if(apellidoo != null && !apellidoo.trim().isEmpty()){
                    sql += "apellido='" + apellidoo + "',";
                    hayCambios = true;
                }

                if(carreraa != null && !carreraa.equals("nada")){
                    sql += "carrera='" + carreraa + "',";
                    hayCambios = true;
                }

                if(idiomaa != null){
                    String idioma = "";

                    for(int i = 0; i < idiomaa.length; i++){
                        idioma += idiomaa[i] + " ";
                    }

                    sql += "idiomas='" + idioma + "',";
                    hayCambios = true;
                }

                if(turnoo != null){
                    sql += "turno='" + turnoo + "',";
                    hayCambios = true;
                }

                if(becaaS != null && !becaaS.trim().isEmpty()){
                    sql += "beca=" + Double.parseDouble(becaaS) + ",";
                    hayCambios = true;
                }

                if(hayCambios){
                    sql = sql.substring(0, sql.length()-1);

                    sql += " WHERE id=" + id;

                    int filas = comandito.executeUpdate(sql);

                    if(filas > 0){
                        out.println("<script>alert('Registro actualizado');</script>");
                    }else{
                        out.println("<script>alert('No existe ese ID');</script>");
                    }

                }else{
                    out.println("<script>alert('No se indicó ningún cambio');</script>");
                }
            }
        %>
        <br><br>
        
        <div class="back">
            <a href="index.html">Regresar</a>
        </div>
        
        <body style="background: black;">
</html>
