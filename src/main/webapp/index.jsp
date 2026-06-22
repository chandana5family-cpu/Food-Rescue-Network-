<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Food Rescue Network</title>

<style>

body{
    margin:0;
    font-family:Arial, sans-serif;
    background:#f4f6f9;
}

/* Navbar */

.navbar{
    background:#2e7d32;
    padding:18px;
    text-align:center;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin:20px;
    font-size:18px;
    font-weight:bold;
}

.navbar a:hover{
    color:yellow;
}

/* Hero Section */

.hero{
    text-align:center;
    padding:80px 20px;
    background:white;
}

.hero h1{
    color:#2e7d32;
    font-size:50px;
}

.hero h2{
    color:#1b5e20;
    margin-top:20px;
}

.hero p{
    width:70%;
    margin:auto;
    font-size:20px;
    line-height:1.8;
    color:#555;
}

/* Features */

.features{
   display:flex;
    justify-content:center;
    gap:30px;
    flex-wrap:wrap;
    margin-top:30px;
}

.card{
	display:
    width:250px;
    display:inline-block;
    margin:20px;
    padding:20px;
    background:white;
    border-radius:10px;
    box-shadow:0px 0px 10px rgba(0,0,0,0.2);
}

.card h3{
    color:#2e7d32;
}

/* Footer */

.footer{
    background:#2e7d32;
    color:white;
    text-align:center;
    padding:15px;
    margin-top:50px;
}

</style>

</head>
<body>



<div class="navbar">

<a href="register.html">Register</a>

<a href="login.html">Login</a>

<a href="about.jsp">About</a>

<a href="contact.jsp">Contact</a>

<a href="feedback.jsp">Feedback</a>

</div>

<div class="hero">

<h1>🍱 Food Rescue Network</h1>

<h2>Save Food, Feed People</h2>

<p>
Food Rescue Network helps restaurants,
hotels, bakeries and event organizers
donate surplus food to NGOs and people
in need. Together we can reduce food
waste and fight hunger.
</p>

</div>

<div class="features">

<div class="card">
<h3>🍽 Donate Food</h3>
<p>Restaurants can donate surplus food.</p>
</div>

<div class="card">
<h3>🏢 NGOs</h3>
<p>NGOs can request and collect food.</p>
</div>

<div class="card">
<h3>🚚 Volunteers</h3>
<p>Volunteers help deliver food safely.</p>
</div>

</div>

<div class="footer">

Food Rescue Network © 2026

</div>

</body>
</html>