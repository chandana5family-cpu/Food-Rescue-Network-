<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.foodrescue.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Requests</title>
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

.container{
    width:95%;
    margin:30px auto;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
    box-shadow:0px 0px 10px rgba(0,0,0,0.2);
}

th{
    background:#2e7d32;
    color:white;
    padding:15px;
}

td{
    padding:12px;
    text-align:center;
    border:1px solid #ddd;
}

tr:nth-child(even){
    background:#f2f2f2;
}

tr:hover{
    background:#e8f5e9;
}

.back-btn{
     display:block;
    width:280px;
    margin:20px auto;
    text-align:center;
    padding:10px 20px;
    background:#2e7d32;
    color:white;
    text-decoration:none;
    border-radius:5px;
}

.back-btn:hover{
    background:#1b5e20;
}

.status-pending{
    color:orange;
    font-weight:bold;
}

.status-approved{
    color:green;
    font-weight:bold;
}

.status-rejected{
    color:red;
    font-weight:bold;
}

</style>
</head>
<body>

<div class="header">
    <h1>📋 My Food Requests</h1>
</div>

<div class="container">

<table>

<tr>
    <th>Request ID</th>
    <th>Donation ID</th>
    <th>NGO Name</th>
    <th>Status</th>
</tr>

<%
try{

Connection con = DBConnection.getConnection();

Statement st = con.createStatement();

ResultSet rs =
st.executeQuery("SELECT * FROM requests");

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("request_id")%></td>

<td><%=rs.getInt("donation_id")%></td>

<td><%=rs.getString("ngo_name")%></td>

<td>
<%
String status = rs.getString("status");

if(status.equalsIgnoreCase("Approved")){
%>
<span class="status-approved"><%=status%></span>
<%
}
else if(status.equalsIgnoreCase("Rejected")){
%>
<span class="status-rejected"><%=status%></span>
<%
}
else{
%>
<span class="status-pending"><%=status%></span>
<%
}
%>
</td>

</tr>

<%
}

}catch(Exception e){
out.println(e);
}
%>

</table>
 <br>

<a href="ngoDashboard.jsp" class="back-btn">← Back to NGO Dashboard</a>
</div>
</body>
</html>