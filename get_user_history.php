<?php
header('Content-Type: application/json');
include 'db_connect.php';

$email = $_GET['email'] ?? '';
$type  = $_GET['type'] ?? 'RIDES'; // RIDES, RENTALS, GOODS, DELIVERIES

// 1. Calculate Summary (Total spent by this user)
$summarySql = "SELECT COUNT(*) as total, SUM(CAST(fare AS DECIMAL)) as spent 
               FROM rides WHERE customer_email = '$email'";
$sumResult = mysqli_query($conn, $summarySql);
$sumRow = mysqli_fetch_assoc($sumResult);

// 2. Build Filter Condition
$condition = "";
if ($type == "GOODS") {
    $condition = "AND is_goods = 1";
} else if ($type == "RIDES") {
    $condition = "AND is_goods = 0 AND vehicle_type NOT LIKE '%Rental%'";
} else if ($type == "RENTALS") {
    $condition = "AND vehicle_type LIKE '%Rental%'";
} else if ($type == "DELIVERIES") {
    $condition = "AND vehicle_type LIKE '%Delivery%'";
}

// 3. Fetch Items
$sql = "SELECT pickup_location, drop_location, fare, created_at, vehicle_type, is_goods, status 
        FROM rides 
        WHERE customer_email = '$email' $condition 
        ORDER BY created_at DESC";

$result = mysqli_query($conn, $sql);
$rides = [];
while($row = mysqli_fetch_assoc($result)) {
    $rides[] = $row;
}

echo json_encode([
    "status" => "success",
    "total_rides" => $sumRow['total'] ?? "0",
    "month_rides" => count($rides), 
    "total_spent" => "₹" . number_format($sumRow['spent'] ?? 0),
    "rides" => $rides
]);
?>