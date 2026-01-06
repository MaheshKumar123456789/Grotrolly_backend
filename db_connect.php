<?php
$host = "localhost";
$user = "root";      // Default XAMPP user
$pass = "";          // Default XAMPP password is empty
$db   = "trollygo";  // The database name we created above

$conn = new mysqli($host, $user, $pass, $db);

$conn = mysqli_connect("localhost", "root", "", "trollygo");


if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>
