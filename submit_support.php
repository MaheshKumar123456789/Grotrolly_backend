<?php
header('Content-Type: application/json');
include 'db_connect.php';

// Get data from Android
$email = $_POST['email'] ?? '';
$type = $_POST['user_type'] ?? 'customer';
$subject = $_POST['subject'] ?? 'Help Request';
$message = $_POST['message'] ?? '';

if (empty($email) || empty($message)) {
    echo json_encode(["status" => "error", "message" => "Email and message are required"]);
    exit;
}

$sql = "INSERT INTO support_requests (user_email, user_type, issue_subject, message) 
        VALUES ('$email', '$type', '$subject', '$message')";

if (mysqli_query($conn, $sql)) {
    echo json_encode(["status" => "success", "message" => "Your issue has been reported. We will contact you soon."]);
} else {
    echo json_encode(["status" => "error", "message" => "Failed to submit request: " . mysqli_error($conn)]);
}
?>