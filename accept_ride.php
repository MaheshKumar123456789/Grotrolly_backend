<?php
header('Content-Type: application/json');
include 'db_connect.php';

$ride_id = $_POST['ride_id'];
$email = $_POST['driver_email'];

// Update only if no one else has accepted it yet
$sql = "UPDATE rides SET assigned_driver = '$email', status = 'accepted' 
        WHERE id = $ride_id AND assigned_driver IS NULL";

if ($conn->query($sql) && $conn->affected_rows > 0) {
    echo json_encode(["status" => "success", "message" => "Ride assigned to you!"]);
} else {
    echo json_encode(["status" => "error", "message" => "Ride already taken by another driver"]);
}
?>