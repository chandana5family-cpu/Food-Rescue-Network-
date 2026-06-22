<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<style>

body{
    margin:0;
    font-family:Arial, sans-serif;
    background:#f4f6f9;
}

/* Header */

.header{
    background:#2e7d32;
    color:white;
    text-align:center;
    padding:20px;
}

/* Dashboard Container */

.dashboard{
    display:flex;
   justify-content:center;
    gap:20px;
    flex-wrap:wrap;
    margin-top:30px;

}

/* Cards */

.card{
    width:250px;
    height:220px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
    text-align:center;

    display:flex;
    flex-direction:column;
    justify-content:space-around;
}

.card h3{
    color:#2e7d32;
}

.card a{
    text-decoration:none;
    background:#2e7d32;
    color:white;
    padding:10px 20px;
    border-radius:5px;
    display:inline-block;
    margin-top:15px;
}

.card a:hover{
    background:#1b5e20;
}

</style>

</head>
<body>

<div class="header">
    <h1>Food Rescue Network - Admin Panel</h1>
</div>

<div class="dashboard">

    <div class="card">
        <h3>All Donations</h3>
        <p>View all food donations posted by donors.</p>
        <a href="allDonations.jsp">View Donations</a>
    </div>

    <div class="card">
        <h3>Food Requests</h3>
        <p>Manage NGO food requests and approvals.</p>
        <a href="allRequests.jsp">View Requests</a>
    </div>
    
    <div class="card">
    <h3>Project Statistics</h3>
    <p>View total donations, requests and project reports.</p>
    <a href="statistics.jsp">View Statistics</a>
	</div>

</div>

</body>
</html>