<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>NGO Dashboard</title>
<link rel="stylesheet" href="css/style.css">
</head>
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

.dashboard{
    display:flex;
    justify-content:center;
    gap:30px;
    flex-wrap:wrap;
    margin-top:30px;
}

.card{
    width:250px;
    height:220px;
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
    text-align:center;

    display:flex;
    flex-direction:column;
    justify-content:space-between;
}

.card h3{
    color:#2e7d32;
}

.card p{
    color:#555;
    margin:15px 0;
}

.card a{
    text-decoration:none;
    background:#2e7d32;
    color:white;
    padding:10px 20px;
    border-radius:5px;
    display:inline-block;
}

.card a:hover{
    background:#1b5e20;
}

</style>
<body>

<div class="header">
    <h1>🏢 NGO Dashboard</h1>
</div>

<div class="dashboard">

    <div class="card">
        <h3>🍱 Available Donations</h3>
        <p>View food donations posted by donors.</p>
        <a href="viewDonations.jsp">View Donations</a>
    </div>

    <div class="card">
        <h3>📋 My Requests</h3>
        <p>Track all food requests submitted by your NGO.</p>
        <a href="myRequests.jsp">My Requests</a>
    </div>

    <div class="card">
        <h3>🚪 Logout</h3>
        <p>Securely logout from your account.</p>
        <a href="logout.jsp">Logout</a>
    </div>

</div>

</body>
</html>