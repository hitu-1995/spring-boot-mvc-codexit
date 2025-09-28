<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Welcome</title>
<style type="text/css">
    /* ---------- Base Styles ---------- */
    body {
        margin: 0;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74ABE2, #5563DE);
        color: #fff;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        height: 100vh;
        overflow: hidden;
        animation: bg-move 12s ease-in-out infinite alternate;
    }

    h1 {
        font-size: 2.8rem;
        margin-bottom: 10px;
        text-shadow: 1px 1px 4px rgba(0,0,0,0.3);
        opacity: 0;
        animation: fade-slide 1.5s forwards;
    }

    hr {
        width: 60%;
        border: 0;
        height: 2px;
        background: rgba(255,255,255,0.4);
        margin: 20px 0;
        opacity: 0;
        animation: fade-slide 1.5s 0.5s forwards;
    }

    a {
        text-decoration: none;
        padding: 12px 30px;
        margin: 0 15px;
        border-radius: 25px;
        background-color: rgba(255,255,255,0.15);
        color: #fff;
        font-weight: bold;
        letter-spacing: 0.5px;
        border: 2px solid rgba(255,255,255,0.4);
        opacity: 0;
        display: inline-block;
        transform: translateY(20px);
        animation: fade-up 1s ease forwards;
    }

    /* Delay animations for each link for a nice staggered effect */
    a:nth-of-type(1) { animation-delay: 1s; }
    a:nth-of-type(2) { animation-delay: 1.3s; }

    a:hover {
        background-color: #fff;
        color: #5563DE;
        border-color: #fff;
        box-shadow: 0 8px 18px rgba(0,0,0,0.2);
        transform: translateY(-4px) scale(1.05);
        transition: all 0.3s ease;
    }

    /* ---------- Animations ---------- */
    @keyframes fade-slide {
        from {opacity: 0; transform: translateY(-30px);}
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

    /* Responsive: stack links on small screens */
    @media (max-width: 500px) {
        a {
            display: block;
            margin: 12px auto;
            width: 70%;
            text-align: center;
        }
    }
</style>
</head>
<body>

<h1>Welcome to Codex-IT Pune</h1>
<hr>

<a href="log">Click here For Login</a><br>
<a href="regPage">Register Here</a><br>
<a href="contactPage">Contact Here</a><br>
</body>
</html>
