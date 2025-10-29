<html>
<h1 class="welcome-message">Welcome, <%= session.getAttribute("userName") %>!</h1>
</html>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%      String dbURL = "jdbc:mysql://localhost:3306/profile_matching";
        String dbUser = "root";
        String dbPassword = "root";
        
        Connection conn = null;
        PreparedStatement otherStmt = null;
        try  {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);
            // Query to fetch other users
            List<Map<String, String>> otherProfiles = new ArrayList<>();
            String otherUsersQuery = "SELECT * FROM Registration WHERE username != ?";
            otherStmt = conn.prepareStatement(otherUsersQuery);
            otherStmt.setString(1,(String)(session.getAttribute("userName")));
            ResultSet otherRs = otherStmt.executeQuery();

            while (otherRs.next()) {
                Map<String, String> profile = new HashMap<>();
                profile.put("username", otherRs.getString("username"));
                otherProfiles.add(profile);
            }
    %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Match</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            background-image: url('Bg1.jpg'); /* Replace 'your-image.jpg' with your image file path */
        background-size: cover; /* Ensures the image covers the entire background */
        background-repeat: no-repeat; /* Prevents the image from repeating */
        background-position: center; /* Centers the image in the viewport */
    }
        

        .container {
            display: flex;
            justify-content: space-between;
            width: 80%;
            margin-top: 20px;
        }

        .box {
            flex: 1;
            margin: 10px;
            padding: 20px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        .center {
            display: flex;
            justify-content: center;
            align-items: center;
        }

        button {
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-top: 20px;
        }

        button:hover {
            background-color: #0056b3;
        }

        .result {
            margin-top: 20px;
            padding: 10px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        
        .other-users-container{
            text-align: left;
        margin-top: 20px;
        color: #333;
            color: black;
    font-size: 18px;   
    background-color: rgba(192,192,192,0.6);
    padding: 10px 20px;
    border-radius: 4px;
    width: 15%;
    bottom: 10px;
        }
        .other-users-container h2{
            text-align: center;
        }
         .other-users-container a{
            color: black;
        }
    </style>
</head>
<body>
    <div class="other-users-container">
        <h2>Other Profiles</h2>
        <ul>
            <% for (Map<String, String> profile : otherProfiles) { %>
                <li>
                    <a href="Match.jsp?name=<%=profile.get("username")%>">   
                      <%= profile.get("username") %>
                    </a>     
                </li>
            <% } %>
        </ul>
    </div>
    <%
        } catch (Exception e) {
            e.printStackTrace();
            out.println(e.getMessage());
        }
    %>
</body>
</html>

