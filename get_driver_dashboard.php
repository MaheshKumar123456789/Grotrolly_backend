<?php
header('Content-Type: application/json');
include 'db_connect.php';

$email = $_GET['email'] ?? '';

// ✅ Fetch the specific name of the driver who logged in
$sql = "SELECT name, is_online FROM drivers WHERE email = '$email'";
$result = mysqli_query($conn, $sql);

if ($row = mysqli_fetch_assoc($result)) {
    echo json_encode([
        "status" => "success",
        "driver_name" => $row['name'], // ✅ This matches @SerializedName("driver_name") in Android
        "is_online" => (int)$row['is_online'],
        "summary" => [
            "earnings" => "₹850",
            "rides" => "12",
            "online_time" => "6h 30m",
            "distance" => "42 km"
        ]
    ]);
} else {
    echo json_encode(["status" => "error", "message" => "Driver not found"]);
}
?>