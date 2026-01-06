<?php
header('Content-Type: application/json');
include 'db_connect.php'; // Ensure this file connects to 'trollygo' database

// Get data from Android POST request
$email = $_POST['email'] ?? '';
$status = $_POST['status'] ?? 0;

if (empty($email)) {
    echo json_encode(["status" => "error", "message" => "Email is required"]);
    exit;
}

// Update the is_online column in the drivers table
$sql = "UPDATE drivers SET is_online = $status WHERE email = '$email'";

if (mysqli_query($conn, $sql)) {
    // Check if any row was actually updated
    if (mysqli_affected_rows($conn) > 0) {
        echo json_encode(["status" => "success", "message" => "Status updated to " . ($status == 1 ? "Online" : "Offline")]);
    } else {
        echo json_encode(["status" => "error", "message" => "Driver not found or status already set"]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "Database Error: " . mysqli_error($conn)]);
}
?>