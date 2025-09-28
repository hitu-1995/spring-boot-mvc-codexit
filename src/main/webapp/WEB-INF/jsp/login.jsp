<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login</title>
<style>
    /* ---------- Base Styles ---------- */
    body {
        margin: 0;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74ABE2, #5563DE);
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        animation: bg-move 12s ease-in-out infinite alternate;
        color: #fff;
    }

    h1 {
        font-size: 2.4rem;
        margin-bottom: 25px;
        text-shadow: 1px 1px 4px rgba(0,0,0,0.3);
        opacity: 0;
        animation: fade-slide 1.5s forwards;
    }

    form {
        background: rgba(255,255,255,0.1);
        padding: 30px 40px;
        border-radius: 16px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.25);
        backdrop-filter: blur(6px);
        opacity: 0;
        animation: fade-up 1s ease forwards;
        animation-delay: 0.5s;
        width: 300px;
    }

    label {
        display: block;
        margin: 15px 0 5px;
        font-weight: bold;
        text-align: left;
    }

    input[type="text"],
    input[type="password"] {
        width: 100%;
        padding: 10px;
        border-radius: 8px;
        border: none;
        outline: none;
        margin-bottom: 5px;
        box-sizing: border-box;
    }

    input[type="submit"] {
        margin-top: 20px;
        width: 100%;
        padding: 12px;
        border: none;
        border-radius: 25px;
        background-color: rgba(255,255,255,0.2);
        color: #fff;
        font-weight: bold;
        font-size: 1rem;
        cursor: pointer;
        transition: all 0.3s ease;
        border: 2px solid rgba(255,255,255,0.4);
    }

    input[type="submit"]:hover {
        background-color: #fff;
        color: #5563DE;
        border-color: #fff;
        box-shadow: 0 6px 15px rgba(0,0,0,0.2);
        transform: translateY(-3px);
    }

    /* ---------- Animations ---------- */
    @keyframes fade-slide {
        from {opacity: 0; transform: translateY(-20px);}
        to   {opacity: 1; transform: translateY(0);}
    }

    @keyframes fade-up {
        from {opacity: 0; transform: translateY(20px);}
        to   {opacity: 1; transform: translateY(0);}
    }

    @keyframes bg-move {
        0%   {background: linear-gradient(135deg, #74ABE2, #5563DE);}
        50%  {background: linear-gradient(135deg, #7ec9b1, #5563DE);}
        100% {background: linear-gradient(135deg, #9b74e2, #5563DE);}
    }

    /* Make form responsive */
    @media (max-width: 400px) {
        form {
            width: 85%;
            padding: 20px;
        }
    }
</style>
<script type="text/javascript">
   function checkCred() {
       var un = document.getElementById("un").value;
       var ps = document.getElementById("ps").value;
       alert("User Name Is : " + un);
       alert("Password Is : " + ps);
   }
</script>
</head>
<body>

    <h1>Login Page</h1>

    <form action="login">
        <label>User Name</label>
        <input type="text" name="uname" placeholder="Enter UserName" id="un">

        <label>Password</label>
        <input type="text" name="pass" placeholder="Enter Password" id="ps">

        <input type="submit" value="LOGIN" onclick="checkCred()">
    </form>

</body>
</html>
