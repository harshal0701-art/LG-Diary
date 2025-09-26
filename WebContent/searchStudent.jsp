<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="lg.diary.main.ConnectDB" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Student</title>
    <style>
        /* Global Styles */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: aliceblue;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* Content Section Styles */
        .content-section {
            max-width: 600px;
            width: 100%;
            background-color: white;
            padding: 20px;
            margin-top: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        h2 {
            color: navy;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            border-radius: 4px;
            border: 1px solid #ddd;
            font-size: 16px;
        }

        .search-button {
            color: white;
            background-color: navy;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 4px;
            margin-top: 10px;
        }

        .student-info {
            margin-top: 20px;
            text-align: left;
            font-size: 16px;
        }

        .student-info div {
            padding: 8px 0;
            border-bottom: 1px solid #ddd;
        }
    </style>
</head>
<body>

<div class="content-section">
    <h2>Search Student by PRN</h2>
    <form action="searchStudent.jsp" method="get">
        <div class="form-group">
            <label for="prn">Enter Student PRN:</label>
            <input type="text" id="prn" name="prn" placeholder="Enter PRN" required>
        </div>
        <button type="submit" class="search-button">Search</button>
    </form>

    <%
        // Retrieving the PRN parameter from the form
        String prn = request.getParameter("prn");

        if (prn != null && !prn.isEmpty()) {
            // Establish connection
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                con = ConnectDB.dbCon();
                String query = "SELECT * FROM student WHERE prn = ?";
                ps = con.prepareStatement(query);
                ps.setString(1, prn);
                rs = ps.executeQuery();

                if (rs.next()) {
                    // Display student information
    %>
                    <div id="studentInfo" class="student-info">
                        <div><strong>PRN:</strong> <%= rs.getString("prn") %></div>
                        <div><strong>Name:</strong> <%= rs.getString("name") %></div>
                        <div><strong>Email:</strong> <%= rs.getString("email") %></div>
                        <div><strong>Branch:</strong> <%= rs.getString("branch") %></div>
                        <div><strong>Year:</strong> <%= rs.getString("year") %></div>
                        <div><strong>Division:</strong> <%= rs.getString("division") %></div>
                        <div><strong>CGPA:</strong> <%= rs.getString("cgpa") %></div>
                        <div><strong>Local Guardian:</strong> <%= rs.getString("lg") %></div>
                        <div><strong>Contact:</strong> <%= rs.getString("contact") %></div>
                    </div>
    <%
                } else {
                    out.println("<p>No student found with PRN " + prn + "</p>");
                }
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<p>Error retrieving student information. Please try again.</p>");
            }
        }
    %>
</div>

</body>
</html>
