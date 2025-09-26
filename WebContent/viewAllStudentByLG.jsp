<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="lg.diary.main.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Local Guardian Dashboard</title>
    <style>
        /* Global Styles */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            background-color: aliceblue;
        }

        /* Sidebar Styles */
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
            padding-left: 25px;
        }

        .sidebar a:hover {
            background-color: #003366;
             border-style : solid;
            border-width : 2px;
            border-color : white;
        }

        /* Main Content Styles */
        .main-content {
            margin-left: 250px; /* Offset by sidebar width */
            padding: 20px;
            flex-grow: 1;
            background-color: aliceblue;
        }

        .main-content h1 {
            color: navy;
        }

        /* Content Section Styles */
        .content-section {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
        }
        
        
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    th, td {
        padding: 10px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: navy;
        color: white;
    }

    .delete-btn {
        background-color: red;
        color: white;
        padding: 5px 10px;
        border: none;
        cursor: pointer;
        border-radius: 4px;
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
        <h1>Welcome, Local Guardian!</h1>

        <div id="view-all-students" class="content-section">
            <h2>View All Students</h2>
              <a href="StudentInfoPDFServlet" style="margin-top: 20px; display: inline-block; padding: 10px 20px; background-color: navy; color: white; text-decoration: none; border-radius: 5px;">Download as PDF</a>
         
          <table>
        <tr>
            <th>PRN</th>
            <th>Name</th>
            <th>Email</th>
            <th>Age</th>
            <th>Branch</th>
            <th>Year</th>
            <th>Division</th>
            <th>CGPA</th>
            <th>Gender</th>
            <th>LG</th>
            <th>Contact</th>
            
            <th>Action</th>
        </tr>

        <%
           

            try {
               Connection con = ConnectDB.dbCon();
               PreparedStatement ps = con.prepareStatement("select * from student ");
               ResultSet rs = ps.executeQuery();
                // Loop through each row in the result set
                while (rs.next()) {
                   
                    String prn = rs.getString(1);
                    String name = rs.getString(2);
                    String email = rs.getString(3);
                    int age = Integer.parseInt(rs.getString(4));
                    String branch = rs.getString(5);
                    String year = rs.getString(6);
                    String division = rs.getString(7);
                    Float cgpa  = Float.parseFloat(rs.getString(8));
                    String gender = rs.getString(9);
                    String lg = rs.getString(10);
                    String contact = rs.getString(11);
        %>

        <tr>
            <td><%= prn%></td>
            <td><%= name %></td>
            <td><%= email %></td>
            <td><%= age %></td>
            <td><%= branch %></td>
            <td><%= year %></td>
            <td><%= division %></td>
            <td><%= cgpa %></td>
             <td><%= gender %></td>
            <td><%= lg %></td>
            <td><%= contact %></td>
            <td>
                <!-- Delete button with ID parameter -->
                <form action="deleteLG.jsp" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="<%= prn %>">
                    <button type="submit" class="delete-btn">Delete</button>
                </form>
            </td>
        </tr>

        <%
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </table>
            <!-- Table or list goes here -->
        </div>

     


    
        </div>
    </div>

</body>
</html>
