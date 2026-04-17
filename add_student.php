<?php
include 'db.php';

if(isset($_POST['submit']))
{
$name = $_POST['name'];
$class = $_POST['class'];

mysqli_query($conn,"INSERT INTO students(name,class) VALUES('$name','$class')");
}
?>

<!DOCTYPE html>
<html>
<head>
<title>Add Student</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<h2>Add Student</h2>

<form method="post">

Student Name:
<input type="text" name="name" required>
<br><br>

Class:
<input type="text" name="class" required>
<br><br>

<input type="submit" name="submit" value="Add Student">

</form>

</body>
</html>