<?php
include 'db.php';

$result = mysqli_query($conn,"
SELECT students.name, attendance.date, attendance.status
FROM attendance
JOIN students ON students.id = attendance.student_id
");
?>

<html>
<head>
<title>Attendance Report</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<h2>Attendance Report</h2>

<table border="1">

<tr>
<th>Name</th>
<th>Date</th>
<th>Status</th>
</tr>

<?php
while($row=mysqli_fetch_assoc($result))
{
?>

<tr>
<td><?php echo $row['name']; ?></td>
<td><?php echo $row['date']; ?></td>
<td><?php echo $row['status']; ?></td>
</tr>

<?php } ?>

</table>

</body>
</html>