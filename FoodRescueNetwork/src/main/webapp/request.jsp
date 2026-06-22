<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Request Food</title>
<style>

body{
    margin:0;
    font-family:Arial, sans-serif;
    background:#f4f6f9;
}

.header{
    background:#2e7d32;
    color:white;
    text-align:center;
    padding:20px;
}

.form-container{
    width:450px;
    margin:50px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 10px rgba(0,0,0,0.2);
}

.form-container h2{
    text-align:center;
    color:#2e7d32;
    margin-bottom:20px;
}

label{
    font-weight:bold;
    display:block;
    margin-top:10px;
}

input[type=text]{
    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
    border:1px solid #ccc;
    border-radius:5px;
}

input[type=submit]{
    width:100%;
    background:#2e7d32;
    color:white;
    padding:12px;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

input[type=submit]:hover{
    background:#1b5e20;
}

.info-box{
    width:450px;
    margin:20px auto;
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0px 0px 10px rgba(0,0,0,0.2);
}

.info-box h3{
    color:#2e7d32;
}

</style>
</head>
<body>

<div class="header">
    <h1>🍱 Food Rescue Network</h1>
</div>

<div class="info-box">
    <h3>Food Request</h3>
    <p>NGOs can request available food donations from donors. After approval, volunteers will help deliver the food.</p>
</div>

<div class="form-container">

<h2>Request Food Donation</h2>

<form action="RequestServlet" method="post">

<label>Donation ID</label>

<input type="text"
name="donationId"
value="<%= request.getParameter("id") %>"
readonly>

<label>NGO Name</label>

<input type="text"
name="ngoName"
required>

<input type="submit" value="Request Food">

</form>

</div>

</body>
</html>