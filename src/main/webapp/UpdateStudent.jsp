<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    min-height:100vh;
    background: linear-gradient(to right, #141e30, #243b55);
    display:flex;
    justify-content:center;
    align-items:center;
}

.update-card{
    width:460px;
    border-radius:22px;
    overflow:hidden;
}

.card-header-custom{
    background:#243b55;
    color:white;
    padding:25px;
    text-align:center;
}

.card-body{
    padding:35px;
}

.form-control{
    border-radius:12px;
    padding:12px;
}

.btn{
    border-radius:10px;
}

.btn-custom{
    background:#243b55;
    color:white;
}

.btn-custom:hover{
    background:#141e30;
    color:white;
}

.icon{
    font-size:55px;
}

.readonly-box{
    background:#e9ecef;
}
</style>
</head>

<body>


<div class="card shadow-lg update-card">

    <div class="card-header-custom">
        <div class="icon">✏️</div>
        <h3 class="mt-2 mb-0">Update Student</h3>
        <small>Edit student information</small>
    </div>

    <div class="card-body">

        <%
        String msg = (String) request.getAttribute("msg");

        if (msg != null) {
        %>

        <div class="alert alert-danger text-center">
            <%=msg%>
        </div>

        <%
        }
        %>

        <form action="UpdateStudent" method="post">

            <div class="mb-3">
                <label class="form-label fw-semibold">Roll Number</label>

                <input type="number"
                       name="rno"
                       value="<%=request.getAttribute("rno")%>"
                       class="form-control readonly-box"
                       readonly>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Name</label>

                <input type="text"
                       name="nm"
                       value="<%=request.getAttribute("nm")%>"
                       class="form-control"
                       placeholder="Enter student name"
                       required>
            </div>

            <div class="mb-4">
                <label class="form-label fw-semibold">Percentage</label>

                <input type="number"
                       step="0.01"
                       name="per"
                       value="<%=request.getAttribute("per")%>"
                       class="form-control"
                       placeholder="Enter percentage"
                       required>
            </div>

            <div class="d-flex justify-content-between gap-3">

                <a href="DisplayStudent" class="btn btn-secondary w-50">
                    Back
                </a>

                <button type="submit" class="btn btn-custom w-50">
                    Update Student
                </button>

            </div>

        </form>

    </div>

</div>

</body>

</html>