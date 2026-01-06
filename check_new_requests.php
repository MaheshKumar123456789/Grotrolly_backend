<?php
header('Content-Type: application/json');
include 'db_connect.php';

// Return the first pending ride that hasn't been assigned to anyone
$sql = "SELECT id, pickup_location, drop_location, fare FROM rides 
        WHERE status = 'pending' AND assigned_driver IS NULL 
        ORDER BY created_at DESC LIMIT 1";
$result = $conn->query($sql);

if ($result && $result->num_rows > 0) {
    $row = $result->fetch_assoc();
    echo json_encode([
        "status" => "success", 
        "ride_id" => (int)$row['id'], 
        "pickup" => $row['pickup_location'], 
        "fare" => $row['fare']
    ]);
} else {
    echo json_encode(["status" => "none"]);
}
?>