<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(to right, #141e30, #243b55);
}

.reset-card{
    width:430px;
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

</style>

</head>

<body>

<div class="card shadow-lg reset-card">

    <div class="card-header-custom">

        <div class="icon">🔒</div>

        <h3 class="mt-2 mb-0">
            Reset Password
        </h3>

        <small>
            Create new password
        </small>

    </div>

    <div class="card-body">

        <%
            String msg = (String) request.getAttribute("msg");

            if(msg != null){
        %>

            <div class="alert alert-danger text-center">
                <%= msg %>
            </div>

        <%
            }
        %>

        <form action="ResetPassword" method="post">

            <input type="hidden"
                   name="username"
                   value="<%= request.getAttribute("username") %>">

            <div class="mb-3">

                <label class="form-label fw-semibold">
                    New Password
                </label>

                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter new password"
                       required>

            </div>

            <div class="mb-4">

                <label class="form-label fw-semibold">
                    Confirm Password
                </label>

                <input type="password"
                       name="cpassword"
                       class="form-control"
                       placeholder="Confirm password"
                       required>

            </div>

            <button type="submit"
                    class="btn btn-custom w-100">

                Reset Password

            </button>

        </form>

    </div>

</div>

</body>
</html>