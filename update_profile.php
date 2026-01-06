<?php
header('Content-Type: application/json');
include 'db_connect.php';

$email = $_POST['email'] ?? '';
$newName = $_POST['name'] ?? '';
$userType = $_POST['user_type'] ?? 'customer';

if (empty($email) || empty($newName)) {
    echo json_encode(["status" => "error", "message" => "Missing data"]);
    exit;
}

// Determine which table to update
$table = ($userType == "driver") ? "drivers" : "users";

$sql = "UPDATE $table SET name = '$newName' WHERE email = '$email'";

if (mysqli_query($conn, $sql)) {
    echo json_encode(["status" => "success", "message" => "Profile updated in database"]);
} else {
    echo json_encode(["status" => "error", "message" => mysqli_error($conn)]);
}
?>