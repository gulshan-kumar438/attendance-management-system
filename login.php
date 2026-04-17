<?php
session_start();
include 'db.php';

if(isset($_POST['login']))
{
$username=$_POST['username'];
$password=$_POST['password'];

$query=mysqli_query($conn,"SELECT * FROM users WHERE username='$username' AND password='$password'");

if(mysqli_num_rows($query)>0)
{
$_SESSION['user']=$username;
header("Location: dashboard.php");
}
else
{
echo "Invalid Login";
}
}
?>

<html>
<head>
<title>Login</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<h2>Attendance System Login</h2>

<form method="post">

Username:
<input type="text" name="username"><br><br>

Password:
<input type="password" name="password"><br><br>

<input type="submit" name="login" value="Login">

</form>

</body>
</html>