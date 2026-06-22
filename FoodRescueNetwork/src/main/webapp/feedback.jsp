<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Feedback</title>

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
    display:block;
    margin-top:10px;
    font-weight:bold;
}

input[type=text],
select,
textarea{
    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
    border:1px solid #ccc;
    border-radius:5px;
}

textarea{
    resize:none;
}

input[type=submit]{
    width:100%;
    background:#2e7d32;
    color:white;
    border:none;
    padding:12px;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

input[type=submit]:hover{
    background:#1b5e20;
}

</style>

</head>
<body>

<div class="header">
    <h1>🍱 Food Rescue Network</h1>
</div>

<div class="form-container">

<h2>⭐ Feedback Form</h2>

<form action="FeedbackServlet" method="post">

<label>Name</label>
<input type="text" name="name" required>

<label>Rating</label>

<select name="rating">
    <option value="1">⭐ </option>
    <option value="2">⭐⭐ </option>
    <option value="3">⭐⭐⭐ </option>
    <option value="4">⭐⭐⭐⭐ </option>
    <option value="5">⭐⭐⭐⭐⭐ </option>
</select>

<label>Message</label>

<textarea rows="5" name="message" required></textarea>

<input type="submit" value="Submit Feedback">

</form>

</div>

</body>
</html>