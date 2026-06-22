<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.foodrescue.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Requests</title>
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

.approve-btn{
    background:#2e7d32;
    color:white;
    text-decoration:none;
    padding:8px 15px;
    border-radius:5px;
    font-weight:bold;
}

.approve-btn:hover{
    background:#1b5e20;
}

.back-btn{
    display:block;
    width:300px;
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

</style>

</head>
<body>

<div class="header">
    <h1>📋 Food Requests Management</h1>
</div>

<div class="container">

<table>

<tr>
<th>Request ID</th>
<th>Donation ID</th>
<th>NGO Name</th>
<th>Status</th>
<th>Action</th>
</tr>
<%
try{

Connection con = DBConnection.getConnection();

Statement st = con.createStatement();

ResultSet rs = st.executeQuery("SELECT * FROM requests");

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("request_id")%></td>

<td><%=rs.getInt("donation_id")%></td>

<td><%=rs.getString("ngo_name")%></td>

<td><%=rs.getString("status")%></td>

<td>

<a class="approve-btn"
href="ApproveServlet?id=<%=rs.getInt("request_id")%>">
Approve
</a>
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

<a href="adminDashboard.jsp" class="back-btn">
← Back to Admin Dashboard</a>
</div>


</body>
</html>