<%-- 
    Document   : login.jsp
    Created on : 15 Nov, 2024, 8:59:26 PM
    Author     : HARSHITA
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    </head>
    <body>
    <%
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        Connection con = null;
        PreparedStatement pstmt = null;

        int f = 0;
        try{
                Class.forName("com.mysql.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/profile_matching","root","root");
                pstmt = con.prepareStatement("select * from registration where username=? and password=?");
                pstmt.setString(1, username);
                pstmt.setString(2, password);
                ResultSet res = pstmt.executeQuery();
                if(res.next()){
                        %>
                            <div class="message">
                                    <span>Login Sucessfully</span>

                            </div>
                        <%
                        response.sendRedirect("matching.html"); 

                }
                else{
                        %>
                            <div class="message fail">
                                    <span>Not Loggedin</span>
                            </div>
                        <%
                }
        }
        catch (Exception e) {
            out.println("An error occurred: " + e.getMessage());
            e.printStackTrace();
        } finally {
           if (pstmt != null) pstmt.close();
           if (con != null) con.close();
        }
%>
    </body>
</html>
