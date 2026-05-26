<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(to right, #141e30, #243b55);
}
.register-card{
    width:420px;
    border-radius:20px;
}
.btn-custom{
    background:#243b55;
    color:white;
}
.btn-custom:hover{
    background:#141e30;
    color:white;
}
</style>
</head>

<body>

<div class="card shadow-lg register-card">
    <div class="card-body p-4">

        <h2 class="text-center mb-4">Create Account</h2>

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

        <form action="Register" method="post">

            <div class="mb-3">
                <label class="form-label">Username</label>
                <input type="text" name="username" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Confirm Password</label>
                <input type="password" name="cpassword" class="form-control" required>
            </div>

            <button type="submit" class="btn btn-custom w-100">
                Register
            </button>

        </form>

        <p class="text-center mt-3">
            Already have account?
            <a href="Login.jsp">Login</a>
        </p>

    </div>
</div>

</body>
</html>