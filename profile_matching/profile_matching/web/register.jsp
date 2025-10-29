<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Retrieve form data, with default values for checkboxes
    String user = request.getParameter("username");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String mobile = request.getParameter("mobile");
    String gender = request.getParameter("gender");
    String dob = request.getParameter("dob");
    String occupation = request.getParameter("occupation");
 String[] languageOptions = request.getParameterValues("languageOptions");
    String language="";
        if (languageOptions != null && languageOptions.length > 0) {
            for (String option : languageOptions) {
                language +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        } 
        
    String location = request.getParameter("location");

 String[] technicalOptions = request.getParameterValues("technicalOptions");
    String technical="";
        if (technicalOptions != null && technicalOptions.length > 0) {
            for (String option : technicalOptions) {
                technical +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        } 
        String[] sportsOptions = request.getParameterValues("sportsOptions");
    String sports="";
        if (sportsOptions != null && sportsOptions.length > 0) {
            for (String option : sportsOptions) {
                sports +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        }

    String[] movieOptions = request.getParameterValues("movieOptions");
    String movie="";
        if (movieOptions != null && movieOptions.length > 0) {
            for (String option : movieOptions) {
                movie +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        }
     String[] travelOptions = request.getParameterValues("travelOptions");
    String travel="";
        if (travelOptions != null && travelOptions.length > 0) {
            for (String option : travelOptions) {
                travel +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        }
   String[] readingOptions = request.getParameterValues("readingOptions");
    String reading="";
        if (readingOptions != null && readingOptions.length > 0) {
            for (String option : readingOptions) {
                reading +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        }
  String[] photographyOptions = request.getParameterValues("photographyOptions");
    String photography="";
        if (photographyOptions != null && photographyOptions.length > 0) {
            for (String option : photographyOptions) {
                photography +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        }
 String[] drawingOptions = request.getParameterValues("drawingOptions");
    String drawing="";
        if (drawingOptions != null && drawingOptions.length > 0) {
            for (String option : drawingOptions) {
                drawing +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        }
 String[] danceOptions = request.getParameterValues("danceOptions");
    String dance="";
        if (danceOptions != null && danceOptions.length > 0) {
            for (String option : danceOptions) {
                dance +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        }
String[] collectionsOptions = request.getParameterValues("collectionsOptions");
    String collections="";
        if (collectionsOptions != null && collectionsOptions.length > 0) {
            for (String option : collectionsOptions) {
                collections +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        }
String[] foodieOptions = request.getParameterValues("foodieOptions");
    String foodie="";
        if (foodieOptions != null && foodieOptions.length > 0) {
            for (String option : foodieOptions) {
                foodie +=option+"  ";
            }
        } else {
            out.println("No options selected.");
        }
    
    // Database connection details
    String jdbcURL = "jdbc:mysql://localhost:3306/profile_matching";
    String dbUser = "root";
    String dbPassword = "root";

    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        // Load the MySQL driver
        Class.forName("com.mysql.jdbc.Driver");

        // Establish the connection
        conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

        // SQL query to insert user data
        String sql = "INSERT INTO Registration (username,email_id,password,mobile_no,gender,date_of_birth,occupation,languages_known,location,technical_skills,sports,movies,travel,reading,photography,drawing,dance,collecting,foodie) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, user);
        pstmt.setString(2, email);
        pstmt.setString(3, password);
        pstmt.setString(4, mobile);
        pstmt.setString(5, gender);
        pstmt.setString(6, dob);
        pstmt.setString(7, occupation);
        pstmt.setString(8, language);
        pstmt.setString(9, location);
        pstmt.setString(10, technical);
        pstmt.setString(11, sports);
        pstmt.setString(12, movie);
        pstmt.setString(13, travel);
        pstmt.setString(14, reading);
        pstmt.setString(15, photography);
        pstmt.setString(16, drawing);
        pstmt.setString(17, dance);
        pstmt.setString(18, collections);
        pstmt.setString(19, foodie);
        
        int rowsInserted = pstmt.executeUpdate();
        
        if (rowsInserted > 0) {
            out.println("<script>alert('Registration successful!'); window.location.href='user_login.html';</script>");
        } else {
            out.println("<script>alert('Registration failed. Please try again.'); history.back();</script>");
        }
        
    } catch (Exception e) {
        out.println(e);
    } finally {
        // Close resources
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    }
    
 


%>
