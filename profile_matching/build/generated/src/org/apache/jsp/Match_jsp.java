package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;
import java.util.*;

public final class Match_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {


            // Function to count common values between two arrays
            int countCommon(String[] array1, String[] array2) {
                Set<String> set1 = new HashSet<>(Arrays.asList(array1));
                Set<String> set2 = new HashSet<>(Arrays.asList(array2));
                set1.retainAll(set2); // Intersection of two sets
                return set1.size();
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
      response.setContentType("text/html;charset=UTF-8");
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
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n");
      out.write("        <title>JSP Page</title>\n");
      out.write("<style>\n");
      out.write("    body {\n");
      out.write("        font-family: Arial, sans-serif;\n");
      out.write("        margin: 0;\n");
      out.write("        padding: 0;\n");
      out.write("        background-image: url('Bg1.jpg'); /* Replace 'your-image.jpg' with your image file path */\n");
      out.write("        background-size: cover; /* Ensures the image covers the entire background */\n");
      out.write("        background-repeat: no-repeat; /* Prevents the image from repeating */\n");
      out.write("        background-position: center; /* Centers the image in the viewport */\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    h1 {\n");
      out.write("        text-align: center;\n");
      out.write("        margin-top: 20px;\n");
      out.write("        color: #333;\n");
      out.write("            color: white;\n");
      out.write("    font-size: 24px;\n");
      out.write("    \n");
      out.write("    background-color: rgba(0, 0, 0, 0.6);\n");
      out.write("    padding: 10px 20px;\n");
      out.write("    border-radius: 4px;    \n");
      out.write("    width: 100%;\n");
      out.write("    bottom: 10px;\n");
      out.write("    }\n");
      out.write("  \n");
      out.write("\n");
      out.write("    h3 {\n");
      out.write("        margin-bottom: 10px;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    ul {\n");
      out.write("        list-style-type: none;\n");
      out.write("        padding: 0;\n");
      out.write("        margin: 0;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    li {\n");
      out.write("        padding: 5px 0;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    .profile-container {\n");
      out.write("        display: flex;\n");
      out.write("        justify-content: space-between;\n");
      out.write("        margin: 20px;\n");
      out.write("        \n");
      out.write("    }\n");
      out.write("\n");
      out.write("    .profile {\n");
      out.write("        width: 45%;\n");
      out.write("        padding: 20px;\n");
      out.write("        border: 1px solid #ddd;\n");
      out.write("        border-radius: 5px;\n");
      out.write("        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.5);\n");
      out.write("        background-color: rgba(255,255,255,0.5);\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    .profile.logged-in {\n");
      out.write("        align-self: flex-start;\n");
      out.write("       \n");
      out.write("    }\n");
      out.write("\n");
      out.write("    .profile.current {\n");
      out.write("        align-self: flex-end;\n");
      out.write("       \n");
      out.write("    }\n");
      out.write("\n");
      out.write("    .profile h3 {\n");
      out.write("        color: #007bff;\n");
      out.write("    }\n");
      out.write("\n");
      out.write("    .result {\n");
      out.write("        text-align: center;\n");
      out.write("        margin-top: 40px;\n");
      out.write("        \n");
      out.write("        \n");
      out.write("    \n");
      out.write("    }\n");
      out.write("\n");
      out.write("    .result p {\n");
      out.write("       \n");
      out.write("        text-align: center;\n");
      out.write("        font-size: 2.5rem;\n");
      out.write("        font-weight: bold;\n");
      out.write("        color:green;\n");
      out.write("   \n");
      out.write("    }\n");
      out.write("\n");
      out.write("    .result p strong {\n");
      out.write("        font-size: 3rem;\n");
      out.write("        text-align: center;\n");
      out.write("        \n");
      out.write("    }\n");
      out.write("    \n");
      out.write("</style>\n");
      out.write("\n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("      ");
  String Name=request.getParameter("name");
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
            
      out.write('\n');
      out.write("\n");
      out.write("            ");


            // Calculate overall similarity
            int totalMatches = 0;
            //int totalAttributes = sessionProfile.size(); // Number of fields
            int totalPossibleMatches = 0;

            for (String key : sessionProfile.keySet()) {
                int fieldMatches = countCommon(sessionProfile.get(key), currentProfile.get(key));
                totalMatches += fieldMatches;

                // Calculate total possible matches for normalization
                totalPossibleMatches += sessionProfile.get(key).length;
            }

            double similarityPercentage = totalPossibleMatches > 0 
                    ? ((double) totalMatches / totalPossibleMatches) * 100 
                    : 0;
        
      out.write("\n");
      out.write("\n");
      out.write("        <h1>INTEREST-BASED PROFILE MATCHER FOR SOCIAL NETWORKS USING THRESHOLD ANALYSIS</h1>\n");
      out.write("        <div class=\"profile-container\">\n");
      out.write("    <div class=\"profile logged-in\">\n");
      out.write("        <h3>Logged-In Profile:</h3>\n");
      out.write("        <ul>\n");
      out.write("            ");
 for (Map.Entry<String, String[]> entry : sessionProfile.entrySet()) { 
      out.write("\n");
      out.write("                <li><strong>");
      out.print( entry.getKey() );
      out.write(":</strong> ");
      out.print( String.join(", ", entry.getValue()) );
      out.write("</li>\n");
      out.write("            ");
 } 
      out.write("\n");
      out.write("        </ul>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("<div class=\"profile current\">\n");
      out.write("        <h3>Current Profile:</h3>\n");
      out.write("        <ul>\n");
      out.write("            ");
 for (Map.Entry<String, String[]> entry : currentProfile.entrySet()) { 
      out.write("\n");
      out.write("                <li><strong>");
      out.print( entry.getKey() );
      out.write(":</strong> ");
      out.print( String.join(", ", entry.getValue()) );
      out.write("</li>\n");
      out.write("            ");
 } 
      out.write("\n");
      out.write("        </ul>\n");
      out.write("</div>\n");
      out.write("</div>\n");
      out.write("        <div class=\"result\">\n");
      out.write("            <p><strong>Similarity Percentage:</strong> ");
      out.print( String.format("%.2f", similarityPercentage) );
      out.write("</p>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("         ");

        } catch (Exception e) {
            e.printStackTrace();
            out.println(e.getMessage());

        }
    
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
