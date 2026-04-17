<?php
session_start();

if(!isset($_SESSION['user']))
{
header("Location: login.php");
}
?>

<html>
<head>
<title>Dashboard</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<h1>Attendance Management System</h1>

<div class="dashboard">

<a class="card" href="add_student.php">➕ Add Student</a>

<a class="card" href="attendance.php">📝 Mark Attendance</a>

<a class="card" href="report.php">📊 Attendance Report</a>

<a class="card" href="logout.php">🚪 Logout</a>

</div>

</body>
</html>