<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="lg.diary.main.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View All Local Guardians</title>
<style>
    /* Styling similar to the provided code */
    body {
        font-family: Arial, sans-serif;
        background-color: aliceblue;
    }


      body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            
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
            margin-left : 10px;
        }

        .sidebar a:hover {
            border-style : solid;
            border-width : 2px;
            border-color : white;
            background-color: #003366;
        }
    .content-section {
        background-color: white;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        margin-top: 20px;
        margin-left: 260px;
        max-width: 80%;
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
        <h2>HOD Dashboard</h2>
       <a href="addLG.html">Add Local Guardian</a>
        <a href="viewAllLG.jsp">View All LGs</a>
        <a href="viewAllStudent.jsp">View Students</a>
        <a href="addNotice.html">Add Notice</a>
        <a href="viewNotice.jsp">View Notices</a>
    </div>

<div class="content-section">
    <h2>View All Local Guardians</h2>
     <a href="StudentInfoPDFServletttt" style="margin-top: 20px; display: inline-block; padding: 10px 20px; background-color: navy; color: white; text-decoration: none; border-radius: 5px;">Download as PDF</a>
    

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Qualification</th>
            <th>Year</th>
            <th>Division</th>
            <th>PRN From</th>
            <th>PRN To</th>
            <th>Action</th>
        </tr>

        <%
           

            try {
               Connection con = ConnectDB.dbCon();
               PreparedStatement ps = con.prepareStatement("select * from lg ");
               ResultSet rs = ps.executeQuery();
                // Loop through each row in the result set
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    String email = rs.getString("email");
                    String qualification = rs.getString("qualification");
                    String year = rs.getString("year");
                    String division = rs.getString("division");
                    String prnFrom = rs.getString("prn_from");
                    String prnTo = rs.getString("prn_to");
        %>

        <tr>
            <td><%= id %></td>
            <td><%= name %></td>
            <td><%= email %></td>
            <td><%= qualification %></td>
            <td><%= year %></td>
            <td><%= division %></td>
            <td><%= prnFrom %></td>
            <td><%= prnTo %></td>
            <td>
                <!-- Delete button with ID parameter -->
                <form action="deleteLG.jsp" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="<%= id %>">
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
</div>

</body>
</html>
