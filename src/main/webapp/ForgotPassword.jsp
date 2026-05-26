<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(to right, #141e30, #243b55);
}

.forgot-card{
    width:420px;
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

<div class="card shadow-lg forgot-card">

    <div class="card-header-custom">

        <div class="icon">🔑</div>

        <h3 class="mt-2 mb-0">
            Forgot Password
        </h3>

        <small>
            Enter your username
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

        <form action="ForgotPassword" method="post">

            <div class="mb-4">

                <label class="form-label fw-semibold">
                    Username
                </label>

                <input type="text"
                       name="username"
                       class="form-control"
                       placeholder="Enter username"
                       required>

            </div>

            <button type="submit"
                    class="btn btn-custom w-100">

                Verify Username

            </button>

        </form>

        <p class="text-center mt-3 mb-0">

            <a href="Login.jsp">
                Back to Login
            </a>

        </p>

    </div>

</div>

</body>
</html>