<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="lg.diary.main.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LG Dashboard</title>
    <style>
        /* Global Styles */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            background-color: aliceblue;
        }

        /* Sidebar */
        .sidebar {
            width: 250px;
            background-color: navy;
            color: white;
            height: 100vh;
            position: fixed;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding-top: 20px;
        }

        .sidebar h2 {
            font-size: 1.5em;
            margin-bottom: 20px;
        }

        .sidebar a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            padding: 15px;
            text-align: left;
            display: block;
            width: 100%;
            transition: background-color 0.3s;
            margin-left: 10px;
        }

        .sidebar a:hover {
            border-style: solid;
            border-width: 2px;
            border-color: white;
            background-color: #003366;
        }

        /* Main Content */
        .main-content {
            margin-left: 250px;
            padding: 20px;
            flex-grow: 1;
            background-color: aliceblue;
        }

        .main-content h1 {
            color: navy;
            text-align: center;
            font-size: 2em;
            margin-bottom: 20px;
        }

        /* Guardian Card */
        .guardian-card {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
            margin: 20px auto;
            max-width: 800px;
            color: navy;
            border-left: 6px solid navy;
            font-size: 1.1em;
            line-height: 1.6em;
        }

        .guardian-card h3 {
            margin: 0;
            font-size: 1.8em;
            color: #003366;
        }

        .guardian-card p {
            margin: 10px 0;
            color: #333;
            font-size: 1.1em;
        }

        /* Separator Line */
        .separator {
            width: 100%;
            height: 2px;
            background-color: #ddd;
            margin: 15px 0;
        }
    </style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h2>LG Dashboard</h2>
        <a href="HODDashboard.jsp">View My Information</a>
        <a href="addStudent.html">Add Student</a>
        <a href="viewAllStudentByLG.jsp">View All Students</a>
        <a href="searchStudent.jsp">View One Student</a>
        <a href="viewNoticebyLG.jsp">View Notices</a>
    </div>

    <!-- Main Content Area -->
    <div class="main-content">
        <h1> Welcome, Local Guardian</h1>

        <% 
            // Database connection and query
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;
            try {
                con = ConnectDB.dbCon();
                stmt = con.createStatement();
                String query = "SELECT id, name, email, qualification, year, division, prn_from, prn_to FROM LG";
                rs = stmt.executeQuery(query);

                while(rs.next()) {
                    String id = rs.getString("id");
                    String name = rs.getString("name");
                    String email = rs.getString("email");
                    String qualification = rs.getString("qualification");
                    String year = rs.getString("year");
                    String division = rs.getString("division");
                    String prnFrom = rs.getString("prn_from");
                    String prnTo = rs.getString("prn_to");
        %>
        <!-- Guardian Card -->
        <div class="guardian-card">
            <h3><%= name %></h3>
            <div class="separator"></div>
            <p><strong>Email:</strong> <%= email %></p>
            <p><strong>Qualification:</strong> <%= qualification %></p>
            <p><strong>Year:</strong> <%= year %></p>
            <p><strong>Division:</strong> <%= division %></p>
            <p><strong>PRN Range:</strong> <%= prnFrom %> to <%= prnTo %></p>
        </div>
        <% 
                }
            } catch(Exception e) {
                e.printStackTrace();
            } 
        %>
    </div>

</body>
</html>
