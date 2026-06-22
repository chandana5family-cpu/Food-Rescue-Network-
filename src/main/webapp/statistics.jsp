<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.foodrescue.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Statistics</title>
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
    width:90%;
    margin:40px auto;
    text-align:center;
}

.card{
    width:280px;
    display:inline-block;
    margin:20px;
    padding:30px;
    background:white;
    border-radius:12px;
    box-shadow:0px 0px 12px rgba(0,0,0,0.2);
}

.card h3{
    color:#2e7d32;
    margin-bottom:15px;
}

.card p{
    font-size:35px;
    font-weight:bold;
    color:#333;
}

.back-btn{
    display:inline-block;
    margin-top:30px;
    padding:12px 25px;
    background:#2e7d32;
    color:white;
    text-decoration:none;
    border-radius:5px;
}

.back-btn:hover{
    background:#1b5e20;
}

</style>
</head>
<body>

<div class="header">
    <h1>📊 Food Rescue Network Statistics</h1>
</div>

<%
try{

Connection con = DBConnection.getConnection();

Statement st = con.createStatement();

ResultSet rs1 =
st.executeQuery("SELECT COUNT(*) FROM donations");

rs1.next();

int donations = rs1.getInt(1);

ResultSet rs2 =
st.executeQuery("SELECT COUNT(*) FROM requests");

rs2.next();

int requests = rs2.getInt(1);

%>

<div class="dashboard">

    <div class="card">
        <h3>Total Donations</h3>
        <p><%= donations %></p>
    </div>

    <div class="card">
        <h3>Total Requests</h3>
        <p><%= requests %></p>
    </div>

    <br>

    <a href="adminDashboard.jsp" class="back-btn">
        Back to Admin Dashboard
    </a>

</div>

<%
}
catch(Exception e){
    out.println(e);
}
%>

</body>
</html>