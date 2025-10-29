package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.ArrayList;
import java.util.Arrays;

public final class matching1_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

 
    private List<String> splitOrDefault(String value) {
        if (value == null || value.trim().isEmpty()) {
            return Arrays.asList(); // Return an empty list if the value is null or empty
        }
        return Arrays.asList(value.split(","));
    }

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <script>\n");
      out.write("            function calculateThreshold() {\n");
      out.write("  // Get user profile data from the server-side script (assuming it's accessible)\n");
      out.write("  const userProfile = {\n");
      out.write("  username: \"");
      out.print( usersname );
      out.write("\",\n");
      out.write("  selections: {\n");
      out.write("    technical: ");
      out.print( usertechnical != null ? "[" + usertechnical.split(" ").map(s => '"' + s + '"').join(",") + "]" : "[]" );
      out.write(",\n");
      out.write("    sports: ");
      out.print( usersports != null ? "[" + usersports.split(" ").map(s => '"' + s + '"').join(",") + "]" : "[]" );
      out.write(",\n");
      out.write("    movies: ");
      out.print( usermovies != null ? "[" + usermovies.split(" ").map(s => '"' + s + '"').join(",") + "]" : "[]" );
      out.write(",\n");
      out.write("    travel: ");
      out.print( usertravel != null ? "[" + usertravel.split(" ").map(s => '"' + s + '"').join(",") + "]" : "[]" );
      out.write(",\n");
      out.write("    reading: ");
      out.print( userreading != null ? "[" + userreading.split(" ").map(s => '"' + s + '"').join(",") + "]" : "[]" );
      out.write(",\n");
      out.write("    photography: ");
      out.print( userphotography != null ? "[" + userphotography.split(" ").map(s => '"' + s + '"').join(",") + "]" : "[]" );
      out.write(",\n");
      out.write("    drawing: ");
      out.print( userdrawing != null ? "[" + userdrawing.split(" ").map(s => '"' + s + '"').join(",") + "]" : "[]" );
      out.write(",\n");
      out.write("    dance: ");
      out.print( userdance != null ? "[" + userdance.split(" ").map(s => '"' + s + '"').join(",") + "]" : "[]" );
      out.write(",\n");
      out.write("    collecting: ");
      out.print( usercollecting != null ? "[" + usercollecting.split(" ").map(s => '"' + s + '"').join(",") + "]" : "[]" );
      out.write(",\n");
      out.write("    foodie: ");
      out.print( userfoodie != null ? "[" + userfoodie.split(" ").map(s => '"' + s + '"').join(",") + "]" : "[]" );
      out.write("\n");
      out.write("  }\n");
      out.write("  };\n");
      out.write("\n");
      out.write("  // Get other profiles data from the server-side script (assuming it's accessible)\n");
      out.write("  const otherProfiles = ");
      out.print( otherProfiles );
      out.write(";\n");
      out.write("\n");
      out.write("  // Validate data integrity (optional, but recommended for security)\n");
      out.write("  if (!userProfile || !otherProfiles || !Array.isArray(otherProfiles)) {\n");
      out.write("    console.error(\"Invalid data received from server-side script.\");\n");
      out.write("    return;\n");
      out.write("  }\n");
      out.write("\n");
      out.write("  let totalMatchedOptions = 0;\n");
      out.write("  let totalIdsMatchedCount = 0;\n");
      out.write("\n");
      out.write("  for (const otherProfile of otherProfiles) {\n");
      out.write("    let matchedOptionsCount = 0;\n");
      out.write("\n");
      out.write("    for (const userSelectionKey in userProfile.selections) {\n");
      out.write("      const userSelections = userProfile.selections[userSelectionKey];\n");
      out.write("      const otherSelections = otherProfile.selections[userSelectionKey] || [];\n");
      out.write("\n");
      out.write("      const intersection = userSelections.filter(selection => otherSelections.includes(selection));\n");
      out.write("      matchedOptionsCount += intersection.length;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    totalMatchedOptions += matchedOptionsCount;\n");
      out.write("    if (matchedOptionsCount > 0) {\n");
      out.write("      totalIdsMatchedCount++;\n");
      out.write("    }\n");
      out.write("  }\n");
      out.write("\n");
      out.write("  // Calculate and display threshold if data is valid\n");
      out.write("  if (totalIdsMatchedCount > 0) {\n");
      out.write("    const threshold = totalMatchedOptions / totalIdsMatchedCount;\n");
      out.write("    document.getElementById(\"result\").textContent = `Threshold: ");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${threshold.toFixed(2)}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("`;\n");
      out.write("  } else {\n");
      out.write("    document.getElementById(\"result\").textContent = \"No matches found.\";\n");
      out.write("  }\n");
      out.write("}\n");
      out.write("\n");
      out.write("// Call the function when the button is clicked\n");
      out.write("document.getElementById(\"calculateButton\").addEventListener(\"click\", calculateThreshold);\n");
      out.write("        </script>\n");
      out.write("    </head>\n");
      out.write("    <body>\n");

    // Database credentials
    String dbURL = "jdbc:mysql://localhost:3306/profile_matching";
    String dbUser = "root";
    String dbPassword = "root";

    // Get username from the request
    String usersname = "fd111";
    String useremail = "";
    String usermobile = "";
    String usergender = "";
    String userdob = "";
    String useroccupation = "";
    String userlangs = "";
    String userlocation = "";
    String usertechnical = "";
    String usersports = "";
    String usermovies = "";
    String usertravel = "";
    String userreading = "";
    String userphotography = "";
    String userdrawing = "";
    String userdance = "";
    String usercollecting = "";
    String userfoodie = "";

    // Fetch user details
    Connection conn = null;
    PreparedStatement userStmt = null;
    PreparedStatement otherStmt = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Query to fetch logged-in user details
        String userQuery = "SELECT * FROM Registration WHERE username = ?";
        userStmt = conn.prepareStatement(userQuery);
        userStmt.setString(1, usersname);
        ResultSet userRs = userStmt.executeQuery();

        if (userRs.next()) {
            useremail = userRs.getString("email_id");
            usermobile = userRs.getString("mobile_no");
            usergender = userRs.getString("gender");
            userdob = userRs.getString("date_of_birth");
            useroccupation = userRs.getString("occupation");
            userlangs = userRs.getString("languages_known");
            userlocation = userRs.getString("location");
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
        } else {
            out.println("<h3>User not found!</h3>");
            return;
        }

        // Query to fetch other users
        List<Map<String, Object>> otherProfiles = new ArrayList<>();
        String otherUsersQuery = "SELECT * FROM Registration WHERE username != ?";
        otherStmt = conn.prepareStatement(otherUsersQuery);
        otherStmt.setString(1, usersname);
        ResultSet otherRs = otherStmt.executeQuery();

        while (otherRs.next()) {
            Map<String, Object> profile = new HashMap<>();
            profile.put("username", otherRs.getString("username"));

            // Store the selections in a separate list, checking for null values
            Map<String, List<String>> selections = new HashMap<>();
            selections.put("technical", splitOrDefault(otherRs.getString("technical_skills")));
            selections.put("sports", splitOrDefault(otherRs.getString("sports")));
            selections.put("movies", splitOrDefault(otherRs.getString("movies")));
            selections.put("travel", splitOrDefault(otherRs.getString("travel")));
            selections.put("reading", splitOrDefault(otherRs.getString("reading")));
            selections.put("photography", splitOrDefault(otherRs.getString("photography")));
            selections.put("drawing", splitOrDefault(otherRs.getString("drawing")));
            selections.put("dance", splitOrDefault(otherRs.getString("dance")));
            selections.put("collecting", splitOrDefault(otherRs.getString("collecting")));
            selections.put("foodie", splitOrDefault(otherRs.getString("foodie")));

            profile.put("selections", selections);

            otherProfiles.add(profile);
            }
        

      out.write("\n");
      out.write("\n");
      out.write("<!-- HTML content for displaying the profiles -->\n");
      out.write("<div class=\"user-container\">\n");
      out.write("    <h2>Your Profile</h2>\n");
      out.write("    <div class=\"profile\">\n");
      out.write("        <p><strong>Name:</strong> ");
      out.print( usersname );
      out.write("</p>\n");
      out.write("        <p><strong>Email:</strong> ");
      out.print( useremail );
      out.write("</p>\n");
      out.write("        <p><strong>Mobile:</strong> ");
      out.print( usermobile );
      out.write("</p>\n");
      out.write("        <p><strong>Gender:</strong> ");
      out.print( usergender );
      out.write("</p>\n");
      out.write("        <p><strong>Date of Birth:</strong> ");
      out.print( userdob );
      out.write("</p>\n");
      out.write("        <p><strong>Location:</strong> ");
      out.print( userlocation );
      out.write("</p>\n");
      out.write("        <p><strong>Occupation:</strong> ");
      out.print( useroccupation );
      out.write("</p>\n");
      out.write("        <p><strong>Languages:</strong> ");
      out.print( userlangs );
      out.write("</p>\n");
      out.write("    </div>\n");
      out.write("</div>\n");
      out.write("\n");
      out.write("<div class=\"other-users-container\">\n");
      out.write("    <h2>Other Profiles</h2>\n");
      out.write("    <ul>\n");
      out.write("        ");
 for (Map<String, Object> profile : otherProfiles) { 
      out.write("\n");
      out.write("            <li>\n");
      out.write("                <a href=\"javascript:void(0)\" onclick=\"compareProfiles('");
      out.print( profile.get("username") );
      out.write("')\">\n");
      out.write("                    ");
      out.print( profile.get("username") );
      out.write("\n");
      out.write("                </a>\n");
      out.write("            </li>\n");
      out.write("        ");
 } 
      out.write("\n");
      out.write("    </ul>\n");
      out.write("</div>\n");
      out.write("<div id=\"result\" style=\"margin-top: 20px; font-size: 16px; font-weight: bold;\">Result will appear here</div>\n");
      out.write("<button id=\"calculateButton\" style=\"margin-top: 20px;\">Calculate Threshold</button>\n");
      out.write("\n");

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
        e.printStackTrace();
    }

      out.write('\n');
      out.write('\n');
      out.write('\n');
      out.write("\n");
      out.write("    </body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
