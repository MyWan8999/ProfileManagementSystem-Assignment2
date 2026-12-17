<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h1>All Student Profiles</h1>

    <div class="table-container">
        <form method="GET" action="viewProfiles.jsp" class="search-form">
            <input type="text" name="search" placeholder="Search Name or Student ID..." 
                   value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
            <button type="submit">Search</button>
            <a href="viewProfiles.jsp">Reset</a>
        </form>

        <table>
            <tr>
                <th>Name</th>
                <th>Student ID</th>
                <th>Program</th>
                <th>Email</th>
                <th>Hobbies</th>
                <th>Introduction</th>
                <th>Action</th>
            </tr>
            <%
                String search = request.getParameter("search");
                String DB_URL = "jdbc:derby://localhost:1527/student_profiles";
                String DB_USER = "app";
                String DB_PASS = "app";

                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
                    PreparedStatement ps;

                    if (search != null && !search.trim().isEmpty()) {
                        String sql = "SELECT * FROM profiles WHERE LOWER(name) LIKE ? OR LOWER(student_id) LIKE ?";
                        ps = conn.prepareStatement(sql);
                        String q = "%" + search.toLowerCase() + "%";
                        ps.setString(1, q);
                        ps.setString(2, q);
                    } else {
                        ps = conn.prepareStatement("SELECT * FROM profiles");
                    }

                    ResultSet rs = ps.executeQuery();
                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("student_id") %></td>
                <td><%= rs.getString("program") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("hobbies") %></td>
                <td><%= rs.getString("introduction") %></td>
                <td>
                    <a href="ProfileServlet?action=delete&id=<%= rs.getInt("id") %>" 
                       onclick="return confirm('Delete this profile?');">Delete</a>
                </td>
            </tr>
            <%
                    }
                    rs.close();
                    ps.close();
                    conn.close();
                } catch (Exception e) {
                    out.println("<tr><td colspan='7'>Error: " + e.getMessage() + "</td></tr>");
                }
            %>
        </table>
        <br>
        <a href="index.html">Back to Form</a>
    </div>
</body>
</html>