<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="lg.diary.main.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Student Action</title>
</head>
<body>
<%
    String prn = request.getParameter("prn");
    Connection con = null;
    PreparedStatement pstmt = null;
    try {
        con = ConnectDB.dbCon();
        String deleteQuery = "DELETE FROM student WHERE prn = ?";
        pstmt = con.prepareStatement(deleteQuery);
        pstmt.setString(1, prn);
        int rowsAffected = pstmt.executeUpdate();
        if (rowsAffected > 0) {
            out.println("<p>Student with PRN " + prn + " was successfully deleted.</p>");
        } else {
            out.println("<p>Failed to delete student. Student may not exist.</p>");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } 
%>

</body>
</html>
