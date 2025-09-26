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
         <h2>Student Dashboard</h2>
        <a href="#update-info">Update My Information</a>
        <a href="#add-parents">Add Parents' Details</a>
        <a href="viewMyInfobyStudent.jsp">View My Information</a>
       
     <a href="viewNotice.jsp">View Notices</a>
    </div>

<div class="content-section">
    <h2>View All Notices</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Description</th>
            <th>Action</th>
        </tr>

        <%
           

            try {
               Connection con = ConnectDB.dbCon();
               PreparedStatement ps = con.prepareStatement("select * from notice ");
               ResultSet rs = ps.executeQuery();
                // Loop through each row in the result set
                while (rs.next()) {
                    int id = rs.getInt(1);
                    String title = rs.getString(2);
                    String description = rs.getString(3);
                  
        %>

        <tr>
            <td><%= id %></td>
            <td><%= title %></td>
            <td><%= description %></td>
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
