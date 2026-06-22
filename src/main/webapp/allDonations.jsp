<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.foodrescue.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Donation</title>

<style>

body{
    margin:0;
    padding:20px;
    font-family:Arial, sans-serif;
    background:#f4f6f9;
}

h2{
    text-align:center;
    color:#2e7d32;
    margin-bottom:25px;
}

table{
    width:90%;
    margin:auto;
    border-collapse:collapse;
    background:white;
    box-shadow:0px 0px 10px rgba(0,0,0,0.2);
}

th{
    background:#2e7d32;
    color:white;
    padding:15px;
    font-size:18px;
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
    text-align:center;
    margin:25px auto;
    text-decoration:none;
    background:#2e7d32;
    color:white;
    padding:12px;
    border-radius:5px;
    font-weight:bold;
}

.back-btn:hover{
    background:#1b5e20;
}

</style>
</head>
<body>

<h2>All Donations</h2>

<table border="1">

<tr>
<th>ID</th>
<th>Donor</th>
<th>Food</th>
<th>Quantity</th>
<th>Status</th>
</tr>

<%
try{

Connection con = DBConnection.getConnection();

Statement st = con.createStatement();

ResultSet rs =
st.executeQuery("SELECT * FROM donations");

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("donation_id")%></td>

<td><%=rs.getString("donor_name")%></td>

<td><%=rs.getString("food_name")%></td>

<td><%=rs.getString("quantity")%></td>

<td><%=rs.getString("status")%></td>

</tr>

<%
}

}catch(Exception e){
out.println(e);
}
%>

</table>
	<br>

	<a href="adminDashboard.jsp" class="back-btn">Back to Admin Dashboard</a>
</body>
</html>