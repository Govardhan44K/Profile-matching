<%-- 
    Document   : Match
    Created on : 18 Nov, 2024, 7:08:47 PM
    Author     : Govardhan
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        background-image: url('Bg1.jpg'); /* Replace 'your-image.jpg' with your image file path */
        background-size: cover; /* Ensures the image covers the entire background */
        background-repeat: no-repeat; /* Prevents the image from repeating */
        background-position: center; /* Centers the image in the viewport */
    }

    h1 {
        text-align: center;
        margin-top: 20px;
        color: #333;
            color: white;
    font-size: 24px;
    
    background-color: rgba(0, 0, 0, 0.6);
    padding: 10px 20px;
    border-radius: 4px;    
    width: 100%;
    bottom: 10px;
    }
  

    h3 {
        margin-bottom: 10px;
    }

    ul {
        list-style-type: none;
        padding: 0;
        margin: 0;
    }

    li {
        padding: 5px 0;
    }

    .profile-container {
        display: flex;
        justify-content: space-between;
        margin: 20px;
        
    }

    .profile {
        width: 45%;
        padding: 20px;
        border: 1px solid #ddd;
        border-radius: 5px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.5);
        background-color: rgba(255,255,255,0.5);
    }

    .profile.logged-in {
        align-self: flex-start;
       
    }

    .profile.current {
        align-self: flex-end;
       
    }

    .profile h3 {
        color: #007bff;
    }

    .result {
        text-align: center;
        margin-top: 40px;
        
        
    
    }

    .result p {
       
        text-align: center;
        font-size: 2.5rem;
        font-weight: bold;
        color:green;
   
    }

    .result p strong {
        font-size: 3rem;
        text-align: center;
        
    }
    
</style>

    </head>
    <body>
      <%  String Name=request.getParameter("name");
       String dbURL = "jdbc:mysql://localhost:3306/profile_matching";
        String dbUser = "root";
        String dbPassword = "root";
        String Technical="";
        String Sports="";
        String Movies="";
        String Travel="";
        String Reading="";
        String Photography="";
        String Drawing="";
        String Dance="";
        String Collecting="";
        String Foodie="";
        Connection conn = null;
        PreparedStatement otherStmt = null;
        try  {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);
            String otherUsersQuery = "SELECT * FROM Registration WHERE username = ?";
            otherStmt = conn.prepareStatement(otherUsersQuery);
            otherStmt.setString(1, Name);
            ResultSet otherRs = otherStmt.executeQuery();
            
            if (otherRs.next()) { // Ensures there's a result row
                Technical = otherRs.getString("technical_skills"); // Retrieve the specific field
                Sports=otherRs.getString("sports");
                Movies=otherRs.getString("movies");
                Travel=otherRs.getString("travel");
                Reading=otherRs.getString("reading");
                Photography=otherRs.getString("photography");
                Drawing=otherRs.getString("drawing");
                Dance=otherRs.getString("dance");
                Collecting=otherRs.getString("collecting");
                Foodie=otherRs.getString("foodie");
  
            } else {
                out.println("<p>No data found!</p>");
            }
     Map<String, String[]> currentProfile = new HashMap<>();
            currentProfile.put("technical", Technical != null ? Technical.split(" ") : new String[0]);
            currentProfile.put("sports", Sports != null ? Sports.split(" ") : new String[0]);
            currentProfile.put("movies", Movies != null ? Movies.split(" ") : new String[0]);
            currentProfile.put("travel",Travel != null ? Travel.split(" ") : new String[0]);
            currentProfile.put("reading", Reading != null ? Reading.split(" ") : new String[0]);
            currentProfile.put("photography", Photography != null ? Photography.split(" ") : new String[0]);
            currentProfile.put("drawing", Drawing!= null ? Drawing.split(" ") : new String[0]);
            currentProfile.put("dance", Dance != null ? Dance.split(" ") : new String[0]);
            currentProfile.put("collecting", Collecting != null ? Collecting.split(" ") : new String[0]);
            currentProfile.put("foodie",Foodie != null ? Foodie.split(" ") : new String[0]);

            // Session profile fields (stored previously)
           
            Map<String, String[]> sessionProfile = new HashMap<>();

            if (sessionProfile != null) {
                // Example session profile (if no profile is in the session)
                sessionProfile = new HashMap<>();
                sessionProfile.put("technical", session.getAttribute("technical") != null ? ((String)(session.getAttribute("technical"))).split(" ") : new String[0]);
                sessionProfile.put("sports", session.getAttribute("sports") != null ? ((String)(session.getAttribute("sports"))).split(" ") : new String[0]);
                sessionProfile.put("movies", session.getAttribute("movies") != null ? ((String)(session.getAttribute("movies"))).split(" ") : new String[0]);
                sessionProfile.put("travel", session.getAttribute("travel") != null ? ((String)(session.getAttribute("travel"))).split(" ") : new String[0]);
                sessionProfile.put("reading", session.getAttribute("reading") != null ? ((String)(session.getAttribute("reading"))).split(" ") : new String[0]);
                sessionProfile.put("photography", session.getAttribute("photography") != null ? ((String)(session.getAttribute("photography"))).split(" ") : new String[0]);                
                sessionProfile.put("drawing", session.getAttribute("drawing") != null ? ((String)(session.getAttribute("drawing"))).split(" ") : new String[0]);
                sessionProfile.put("dance",session.getAttribute("dance") != null ? ((String)(session.getAttribute("dance"))).split(" ") : new String[0]);
                sessionProfile.put("collecting", session.getAttribute("collecting") != null ? ((String)(session.getAttribute("collecting"))).split(" ") : new String[0]);                
                sessionProfile.put("foodie", session.getAttribute("foodie") != null ? ((String)(session.getAttribute("foodie"))).split(" ") : new String[0]);
                
                session.setAttribute("profile", sessionProfile);
            }
            %>
<%!
// Function to count common values between two arrays
// Function to count common values between two arrays
int countCommon(String[] array1, String[] array2) {
    Set<String> set1 = new HashSet<>();
    for (String s : array1) {
        if (s != null && !s.trim().isEmpty()) {
            set1.add(s.trim());
        }
    }

    Set<String> set2 = new HashSet<>();
    for (String s : array2) {
        if (s != null && !s.trim().isEmpty()) {
            set2.add(s.trim());
        }
    }

    set1.retainAll(set2); // Intersection of two sets
    return set1.size();
}

// Function to calculate the total possible matches (union of both sets)
int countTotalPossible(String[] array1, String[] array2) {
    Set<String> set1 = new HashSet<>();
    for (String s : array1) {
        if (s != null && !s.trim().isEmpty()) {
            set1.add(s.trim());
        }
    }

    Set<String> set2 = new HashSet<>();
    for (String s : array2) {
        if (s != null && !s.trim().isEmpty()) {
            set2.add(s.trim());
        }
    }

    set1.addAll(set2); // Union of two sets
    return set1.size();
}

%>
<%
int totalMatches = 0;
int totalPossibleMatches = 0;

for (String key : sessionProfile.keySet()) {
    String[] sessionValues = sessionProfile.get(key);
    String[] currentValues = currentProfile.get(key);

    // Calculate common matches
    totalMatches += countCommon(sessionValues, currentValues);
    // Calculate the union for possible matches
    totalPossibleMatches += countTotalPossible(sessionValues, currentValues);
}

double similarityPercentage = totalPossibleMatches  > 0 
        ? ((double) totalMatches / totalPossibleMatches) * 100 
        : 0;
%>

        <h1>INTEREST-BASED PROFILE MATCHER FOR SOCIAL NETWORKS USING THRESHOLD ANALYSIS</h1>
        <div class="profile-container">
    <div class="profile logged-in">
        <h3>Logged-In Profile:</h3>
        <ul>
            <% for (Map.Entry<String, String[]> entry : sessionProfile.entrySet()) { %>
                <li><strong><%= entry.getKey() %>:</strong> <%= String.join(" ", entry.getValue()) %></li>
            <% } %>
        </ul>
    </div>

<div class="profile current">
        <h3>Current Profile:</h3>
        <ul>
            <% for (Map.Entry<String, String[]> entry : currentProfile.entrySet()) { %>
                <li><strong><%= entry.getKey() %>:</strong> <%= String.join("  ", entry.getValue()) %></li>
            <% } %>
        </ul>
</div>
</div>
        <div class="result">
            <p><strong>Similarity Percentage:</strong> <%= String.format("%.2f", similarityPercentage) %></p>
        </div>

         <%
        } catch (Exception e) {
            e.printStackTrace();
            out.println(e.getMessage());

        }
    %>
    </body>
</html>
