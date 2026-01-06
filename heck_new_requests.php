<?php
header('Content-Type: application/json');
include 'db_connect.php';

$type = $_GET['user_type'] ?? 'driver'; 
// Find rides that are pending and not yet assigned
$sql = "SELECT id, pickup_location, drop_location, fare, vehicle_type 
        FROM rides WHERE status = 'pending' AND assigned_driver IS NULL LIMIT 1";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    $row = $result->fetch_assoc();
    echo json_encode(["status" => "success", "ride_id" => $row['id'], "pickup" => $row['pickup_location'], "drop" => $row['drop_location'], "fare" => $row['fare']]);
} else {
    echo json_encode(["status" => "none"]);
}
?>