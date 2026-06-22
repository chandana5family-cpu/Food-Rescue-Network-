<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us</title>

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
    width:500px;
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
input[type=email],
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

.info-box{
    width:500px;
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
    <h3>Contact Us</h3>
    <p>
        Have questions, suggestions, or partnership requests?
        Send us a message and we'll get back to you.
    </p>
</div>

<div class="form-container">

<h2>📞 Send a Message</h2>

<form action="ContactServlet" method="post">

<label>Name</label>
<input type="text" name="name" required>

<label>Email</label>
<input type="email" name="email" required>

<label>Subject</label>
<input type="text" name="subject" required>

<label>Message</label>
<textarea rows="5" name="message" required></textarea>

<input type="submit" value="Send Message">

</form>

</div>

</body>
</html>