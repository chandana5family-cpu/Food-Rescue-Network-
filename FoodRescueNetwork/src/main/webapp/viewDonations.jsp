<%@ page import="java.sql.*" %>
<%@ page import="com.foodrescue.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Donations</title>

<style>
body{
    font-family: Arial, sans-serif;
    background-color:#f4f4f4;
    margin:20px;
}

h2{
    text-align:center;
    color:green;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
}

th{
    background-color:green;
    color:white;
    padding:10px;
}

td{
    padding:10px;
    text-align:center;
}

tr:nth-child(even){
    background-color:#f2f2f2;
}

.center-btn{
    text-align:center;
    margin-top:20px;
}

.back-btn{
    display:inline-block;
    padding:10px 20px;
    background:#2e7d32;
    color:white;
    text-decoration:none;
    border-radius:5px;
    font-weight:bold;
}

.back-btn:hover{
    background:#1b5e20;
}
</style>

</head>

<body>

<h2>Available Food Donations</h2>

<table border="1">

<tr>
	<th>Donation_id</th>
    <th>Donor Name</th>
  	<th>Food Name</th>
    <th>Quantity</th>
    <th>Expiry Time</th>
    <th>Location</th>
    <th>Status</th>
    <th>Phone Number</th>
    <th>Action</th>
 
</tr>

<%
try{

    Connection con = DBConnection.getConnection();

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("SELECT * FROM donations");

    while(rs.next()){
%>

<tr>

<td><%= rs.getInt("donation_id") %></td>

<td><%= rs.getString("donor_name") %></td>

<td><%= rs.getString("food_name") %></td>

<td><%= rs.getString("quantity") %></td>

<td><%= rs.getString("expiry_time") %></td>

<td><%= rs.getString("location") %></td>

<td><%= rs.getString("status") %></td>

<td><%= rs.getLong("phoneno") %></td>

<td><a href="request.jsp?id=<%= rs.getInt("donation_id") %>">Request Food</a></td>
</tr>

<%
    }

}catch(Exception e){
    out.println("Error : " + e.getMessage());
}
%>

</table>

<br><br>
<div class="center-btn">
    <a href="myRequests.jsp" class="back-btn">Back To DashBoard</a>
</div>
	

</body>
</html>