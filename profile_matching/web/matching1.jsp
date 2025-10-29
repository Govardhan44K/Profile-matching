<%-- 
    Document   : matching.jsp
    Created on : 17 Nov, 2024, 12:10:55 PM
    Author     : HARSHITA
--%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Comparison</title>
    <style>
        body {
            display: flex;
            font-family: Arial, sans-serif;
        }
        .user-container, .other-users-container {
            width: 50%;
            padding: 20px;
        }
        .user-container {
            border-right: 1px solid #ccc;
        }
        h2 {
            text-align: center;
        }
        .profile {
            margin: 10px 0;
        }
        .profile a {
            text-decoration: none;
            color: blue;
            cursor: pointer;
        }
        .profile a:hover {
            text-decoration: underline;
        }
    </style>
     <script>
         function calculateMatch(otherprofile) {
    // Define the categories (IDs of the select elements)
    const categories = [
        "technical",
        "sports",
        "movies",
        "travel",
        "reading",
        "photography",
        "drawing",
        "dance",
        "collections",
        "foodie"
    ];
        
                usertechnical = userRs.getString("technical_skills");
                usersports = userRs.getString("sports");
                usermovies = userRs.getString("movies");
                usertravel = userRs.getString("travel");
                userreading = userRs.getString("reading");
                userphotography = userRs.getString("photography");
                userdrawing = userRs.getString("drawing");
                userdance = userRs.getString("dance");
                usercollecting = userRs.getString("collecting");
                userfoodie = userRs.getString("foodie");
                
            String userQuery = "SELECT * FROM Registration WHERE username = ?";
            PreparedStatement otherStmt = conn.prepareStatement(userQuery);
            otherStmt.setString(1, otherprofile);
            ResultSet userRs = userStmt.executeQuery();

            if (userRs.next()) {
                otechnical = userRs.getString("technical_skills");
                osports = userRs.getString("sports");
                omovies = userRs.getString("movies");
                otravel = userRs.getString("travel");
                oreading = userRs.getString("reading");
                ophotography = userRs.getString("photography");
                odrawing = userRs.getString("drawing");
                odance = userRs.getString("dance");
                ocollecting = userRs.getString("collecting");
                ofoodie = userRs.getString("foodie");
            }
            const currentProfileSelections = {
        technical: ["c", "python", "java"],
        sports: ["cricket", "football"],
        movies: ["anime", "action", "horror"],
        travel: ["Beach", "Wildlife"],
        reading: ["novels", "blogs"],
        photography: ["wildlife", "portrait"],
        drawing: ["realistic"],
        dance: ["modern"],
        collections: ["coins", "arts"],
        foodie: ["Cooking", "Biryani"]
    };

    // Simulate the other profile data (replace this with server data fetch if needed)
    const otherProfileSelections = [
        {
            technical: ["c", "java", "web"],
            sports: ["cricket", "basketball"],
            movies: ["action", "drama", "horror"],
            travel: ["Beach"],
            reading: ["novels", "currentAffairs"],
            photography: ["fashion"],
            drawing: ["realistic", "lineArts"],
            dance: ["classical"],
            collections: ["coins"],
            foodie: ["Cooking", "vegetarian"]
        }
         
             let totalOptionsSelected = 0; // Total options selected by the current profile
    let totalMatchedCount = 0;   // Total matches across profiles

    // Iterate over categories
    categories.forEach((category) => {
        const currentSelections = currentProfileSelections[category] || [];
        totalOptionsSelected += currentSelections.length;

        // Compare with each other profile
        otherProfileSelections.forEach((otherProfile) => {
            const otherSelections = otherProfile[category] || [];
            currentSelections.forEach((option) => {
                if (otherSelections.includes(option)) {
                    totalMatchedCount++;
                }
            });
        });
    });

    console.log("Total Options Selected:", totalOptionsSelected);
    console.log("Total Matched Count:", totalMatchedCount);

    return { totalOptionsSelected, totalMatchedCount };
}
    document.addEventListener("DOMContentLoaded", function () {
            function calculateThreshold() {
                
                // Calculate the threshold value
                const thresholdValue = totalOptionsSelected > 0 
                    ? (totalMatchedCount / totalOptionsSelected) 
                    : 0;

                // Display the threshold value
                console.log(`Threshold Value: ${thresholdValue.toFixed(2)}`);
                const resultElement = document.getElementById("result");
                if (resultElement) {
resultElement.innerHTML = "Threshold Value: " + (thresholdValue * 100).toFixed(2) + "%";
                } else {
                    console.error("Result element not found!");
                }
            }

            // Attach the function to a button click
            document.getElementById("calculateButton").addEventListener("click", calculateThreshold);
        });
   

</script>
</head>
<body>
   <h1 class="welcome-message">Welcome, <%= session.getAttribute("userName") %>!</h1>
    <%
        // Database credentials
        String dbURL = "jdbc:mysql://localhost:3306/profile_matching";
        String dbUser = "root";
        String dbPassword = "root";
        // Fetch user details
        Connection conn = null;
        PreparedStatement otherStmt = null;
        try  {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);
            // Query to fetch other users
            List<Map<String, String>> otherProfiles = new ArrayList<>();
            String otherUsersQuery = "SELECT * FROM Registration WHERE username != ?";
            otherStmt = conn.prepareStatement(otherUsersQuery);
            otherStmt.setString(1, usersname);
            ResultSet otherRs = otherStmt.executeQuery();

            while (otherRs.next()) {
                Map<String, String> profile = new HashMap<>();
                profile.put("username", otherRs.getString("username"));
                otherProfiles.add(profile);
            }
    %>
    <div class="user-container">
        <h2>Your Profile</h2>
        <div class="profile">
            <p><strong>Name:</strong> <%= usersname %></p>
            <p><strong>Mail</strong> <%= useremail %></p>
            <p><strong>Mobile</strong> <%= usermobile %></p>
            <p><strong>Gender</strong> <%= usergender %></p>
            <p><strong>Dob</strong> <%= userdob %></p>
            <p><strong>Mail</strong> <%= useremail %></p>
            <p><strong>Mail</strong> <%= useremail %></p>
            <p><strong>Location:</strong> <%= userlocation %></p>
            <p><strong>Mail</strong> <%= useremail %></p>
            <p><strong>Mail</strong> <%= useremail %></p>
            <p><strong>Mail</strong> <%= useremail %></p>
            <p><strong>Mail</strong> <%= useremail %></p>
            <p><strong>Mail</strong> <%= useremail %></p>
            <p><strong>Mail</strong> <%= useremail %></p>
            <p><strong>Mail</strong> <%= useremail %></p>
        </div>
    </div>
    <div class="other-users-container">
        <h2>Other Profiles</h2>
        <ul>
            <% for (Map<String, String> profile : otherProfiles) { %>
                <li>
                    <a href="javascript:void(0)" onclick="compareProfiles('<%= profile.get("username") %>')">
                        <%= profile.get("username") %>
                    </a>
                </li>
            <% } %>
        </ul>
    </div>
  <div id="result" style="margin-top: 20px; font-size: 16px; font-weight: bold;">Result will appear here</div>
    <button id="calculateButton" style="margin-top: 20px;">Calculate Threshold</button>

    <%
        } catch (Exception e) {
            e.printStackTrace();
            out.println(e.getMessage());
        }
    %>
</body>
</html>