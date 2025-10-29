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
                            session.setAttribute("userName", res.getString("username"));
                            session.setAttribute("email", res.getString("email_id"));
                            session.setAttribute("mobile", res.getString("mobile_no"));
                            session.setAttribute("gender", res.getString("gender"));
                            session.setAttribute("dob", res.getString("date_of_birth"));
                            session.setAttribute("occupation", res.getString("occupation"));
                            session.setAttribute("langs", res.getString("languages_known"));
                            session.setAttribute("location", res.getString("location"));
                            session.setAttribute("technical", res.getString("technical_skills"));
                            session.setAttribute("sports", res.getString("sports"));
                            session.setAttribute("movies", res.getString("movies"));
                            session.setAttribute("travel", res.getString("travel"));
                            session.setAttribute("reading", res.getString("reading"));
                            session.setAttribute("photography", res.getString("photography"));
                            session.setAttribute("drawing", res.getString("drawing"));
                            session.setAttribute("dance", res.getString("dance"));
                            session.setAttribute("collecting", res.getString("collecting"));
                            session.setAttribute("foodie", res.getString("foodie"));
                            
                        response.sendRedirect("matching.jsp"); 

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
