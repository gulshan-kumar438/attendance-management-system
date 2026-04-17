<?php
include 'db.php';

$result = mysqli_query($conn,"SELECT * FROM students");

if(isset($_POST['submit']))
{
$date = $_POST['date'];

foreach($_POST['status'] as $id=>$status)
{
mysqli_query($conn,"INSERT INTO attendance(student_id,date,status)
VALUES('$id','$date','$status')");
}
}
?>

<html>
<head>
<title>Mark Attendance</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<h2>Mark Attendance</h2>

<form method="post">

<label>Select Date:</label>
<input type="date" name="date" required>

<br><br>

<table border="1">
<tr>
<th>Name</th>
<th>Status</th>
</tr>

<?php
while($row=mysqli_fetch_assoc($result))
{
?>

<tr>
<td><?php echo $row['name']; ?></td>

<td>
<select name="status[<?php echo $row['id']; ?>]">
<option value="Present">Present</option>
<option value="Absent">Absent</option>
</select>
</td>

</tr>

<?php } ?>

</table>

<br>
<input type="submit" name="submit" value="Save Attendance">

</form>

</body>
</html>