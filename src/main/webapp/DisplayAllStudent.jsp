<%@ page import="java.util.List" %>
<%@ page import="com.tca.entity.Student" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Display Students</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    min-height:100vh;
    background: linear-gradient(to right, #141e30, #243b55);
}

.header-box, .table-card{
    background:white;
    border-radius:22px;
    padding:25px;
    box-shadow:0 10px 30px rgba(0,0,0,0.18);
}

.stat-card{
    border:0;
    border-radius:20px;
    transition:0.3s;
}

.stat-card:hover{
    transform:translateY(-5px);
}

.form-control{
    border-radius:12px;
    padding:11px;
}

.btn{
    border-radius:10px;
}

.page-title{
    color:#243b55;
    font-weight:800;
}

.badge-soft{
    background:#eef3ff;
    color:#243b55;
    padding:8px 14px;
    border-radius:20px;
}

tbody tr:hover{
    background:#f1f5ff;
    transition:0.3s;
}

@media (max-width: 768px) {

    .container{
        padding: 15px;
    }

    .header-box{
        text-align: center;
        padding: 20px;
    }

    .header-box .d-flex{
        flex-direction: column;
    }

    .header-box .btn{
        width: 100%;
    }

    .stat-card{
        margin-bottom: 10px;
    }

    .table-card{
        padding: 15px;
    }

    .table{
        font-size: 14px;
    }

    .btn{
        margin-bottom: 5px;
    }

    .page-title{
        font-size: 24px;
    }
}
</style>
</head>

<body>

<div class="container py-5">

    <div class="header-box mb-4">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">

            <div>
                <h2 class="page-title mb-1">
                    &#127891; Student Management System
                </h2>
                <span class="badge-soft">Dashboard Overview</span>
            </div>

            <div class="d-flex gap-2">
               	

                <a href="Logout" class="btn btn-danger">
                    Logout
                </a>
            </div>

        </div>
    </div>

    <%
    String msg = (String) session.getAttribute("msg");
    if (msg != null) {
    %>
        <div class="alert alert-success text-center shadow">
            <%= msg %>
        </div>
    <%
        session.removeAttribute("msg");
    }
    %>

    <div class="row g-4 mb-4">

        <div class="col-md-4">
            <div class="card stat-card text-white shadow"
                 style="background: linear-gradient(135deg,#0d6efd,#0a58ca);">
                <div class="card-body text-center p-4">
                    <h6>Total Students</h6>
                    <h2 class="fw-bold mb-0">
                        <%= request.getAttribute("total") %>
                    </h2>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card stat-card text-white shadow"
                 style="background: linear-gradient(135deg,#198754,#146c43);">
                <div class="card-body text-center p-4">
                    <h6>Average Percentage</h6>
                    <h2 class="fw-bold mb-0">
                        <%= request.getAttribute("avg") %>
                    </h2>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card stat-card shadow"
                 style="background: linear-gradient(135deg,#ffc107,#ffcd39); color:#1b1b1b;">
                <div class="card-body text-center p-4">
                    <h6>&#127942; Topper</h6>
                    <h3 class="fw-bold mb-1">
                        <%= request.getAttribute("topperName") %>
                    </h3>
                    <small>
                        Percentage : <%= request.getAttribute("topperPer") %>
                    </small>
                </div>
            </div>
        </div>

    </div>

    <div class="table-card">

        <form action="DisplayStudent" method="get" class="row g-3 mb-4">

            <div class="col-md-5">
                <input type="number"
                       name="srno"
                       class="form-control"
                       placeholder="Search by Roll Number">
            </div>
            

            <div class="col-md-2">
                <button type="submit"
                        name="sbtn"
                        value="Search"
                        class="btn btn-primary w-100">
                    Search
                </button>
                
            </div>

            <div class="col-md-2">
                <button type="submit"
                        name="sbtn"
                        value="Refresh"
                        class="btn btn-secondary w-100">
                    Refresh
                </button>
            </div>

            <div class="col-md-3">
                <a href="AddStudent.jsp" class="btn btn-success w-100">
                    + Add Student
                </a>
            </div>

        </form>

        <div class="table-responsive">

            <table class="table table-hover table-bordered text-center align-middle mb-0">

                <thead class="table-dark">
                    <tr>
                        <th>Roll No</th>
                        <th>Name</th>
                        <th>Percentage</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                <%
                    List<Student> students = (List<Student>) request.getAttribute("students");

                    if (students != null && !students.isEmpty()) {
                        for (Student s : students) {
                %>

                    <tr>
                        <td class="fw-bold"><%= s.getRno() %></td>
                        <td><%= s.getName() %></td>
                        <td>
                            <span class="badge bg-info text-dark">
                                <%= s.getPer() %>%
                            </span>
                        </td>

                        <td>
                            <a href="UpdateStudent?rno=<%= s.getRno() %>"
                               class="btn btn-warning btn-sm">
                                Update
                            </a>

                            <form action="DeleteStudent" method="post" style="display:inline;">
                                <input type="hidden" name="rno" value="<%= s.getRno() %>">

                                <button type="submit"
                                        class="btn btn-danger btn-sm"
                                        onclick="return confirm('Are you sure?')">
                                    Delete
                                </button>
                            </form>
                        </td>
                    </tr>

                <%
                        }
                    } else {
                %>

                    <tr>
                        <td colspan="4" class="py-4 text-muted">
                            No Records Found
                        </td>
                    </tr>

                <%
                    }
                %>

                </tbody>

            </table>

        </div>
<div class="d-flex justify-content-center mt-4">

<%
Object cpObj = request.getAttribute("currentPage");
Object tpObj = request.getAttribute("totalPages");

if(cpObj != null && tpObj != null) {

    int currentPage = (Integer) cpObj;
    int totalPages = (Integer) tpObj;

    for(int i = 1; i <= totalPages; i++) {
%>

    <a href="DisplayStudent?page=<%=i%>"
       class="btn btn-sm me-2 <%= (i == currentPage) ? "btn-primary" : "btn-outline-primary" %>">
        <%= i %>
    </a>

<%
    }
}
%>

</div>
    </div>

</div>

<jsp:include page="footer.jsp"/>

</body>
</html>