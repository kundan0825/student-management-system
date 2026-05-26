<%@ page import="java.util.*" %>
<%@ page import="com.tca.entity.Student" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Management</title>

    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          rel="stylesheet">
          
</head>

<body>

<div class="container mt-4">

    <h2 class="text-center mb-4">Student Management System</h2>
<%
String msg = (String) session.getAttribute("msg");
if(msg != null){
%>
    <div class="alert alert-success text-center">
        <%= msg %>
    </div>
<%
    session.removeAttribute("msg");
}
%>

    <!-- 🔹 Table -->
    <table class="table table-bordered table-striped text-center">

        <thead class="table-dark">
            <tr>
                <th>RollNumber</th>
                <th>Name</th>
                <th>Per</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <%
            List<Student> students = (List<Student>) request.getAttribute("students");

            if(students != null){
                for(Student s : students) {
        %>
            <tr>
                <td><%= s.getRno() %></td>
                <td><%= s.getName() %></td>
                <td><%= s.getPer() %></td>
                <td>
                   <form action="DeleteStudent" method="post" style="display:inline;">
                   <input type="hidden" name="rno" value="<%= s.getRno() %>">

                   <button type="submit" class="btn btn-danger btn-sm"
                   onclick="return confirm('Are you sure?')">
                   Delete
                   </button>
                   </form>
                </td>
            </tr>
        <%
                }
            }
        %>
        </tbody>

    </table>

</div>

</body>
</html>