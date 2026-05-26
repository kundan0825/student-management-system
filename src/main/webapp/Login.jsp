<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(to right, #141e30, #243b55);
}

.login-card{
    width:400px;
    border-radius:20px;
    overflow:hidden;
}

.card-body{
    padding:40px;
}

.title{
    font-weight:bold;
    color:#243b55;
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
    font-size:60px;
}

</style>

</head>

<body>

<div class="card shadow-lg login-card">

    <div class="card-body">

        <!-- Icon -->
        <div class="text-center mb-3">
            <div class="icon">🎓</div>
        </div>

        <!-- Heading -->
        <h2 class="text-center mb-4 title">
            Student Management System
        </h2>

        <!-- Error Message -->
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

        <!-- Login Form -->
        <form action="Login" method="post">

            <div class="mb-3">

                <label class="form-label">
                    Username
                </label>

                <input type="text"
                       name="username"
                       class="form-control"
                       placeholder="Enter username"
                       required>

            </div>

            <div class="mb-4">

                <label class="form-label">
                    Password
                </label>

                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter password"
                       required>

            </div>

            <button type="submit"
                    class="btn btn-custom w-100">

                Login

            </button>
            <p class="text-center mt-2">
    <a href="ForgotPassword.jsp">Forgot Password?</a>
</p>
            
            <p class="text-center mt-3">
            Don't have an account?
            <a href="Register.jsp">Register</a>
           </p>

        </form>

    </div>

</div>
</body>
</html>