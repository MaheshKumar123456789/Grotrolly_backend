<?php
header('Content-Type: application/json');

// 1. Connection (Directly here to avoid db_connect issues)
$conn = mysqli_connect("localhost", "root", "", "trollygo");

if (!$conn) {
    echo json_encode(["status" => "error", "message" => "DB Connection failed"]);
    exit;
}

// 2. Read the JSON from Android
$json = file_get_contents('php://input');
$data = json_decode($json, true);

// Create a log file so you can see if the app reached the server
file_put_contents('debug_b2b.txt', "Received: " . $json . PHP_EOL, FILE_APPEND);

if ($data) {
    $user_email = $data['email'] ?? '';
    $route_name = $data['route_name'] ?? 'Manual Route';
    $warehouse_address = $data['warehouse_address'] ?? '';
    $shop_address = $data['shop_address'] ?? '';
    $category = $data['category'] ?? '';
    $stops = isset($data['stops']) ? (int)$data['stops'] : 2;
    $items_list = isset($data['items']) ? implode(", ", $data['items']) : '';

    if (empty($user_email)) {
        echo json_encode(["status" => "error", "message" => "Email is empty! Try logging out and in again."]);
        exit;
    }

    // 3. SQL INSERT
    $sql = "INSERT INTO b2b_routes (user_email, route_name, warehouse_address, shop_address, category, items, stops) 
            VALUES ('$user_email', '$route_name', '$warehouse_address', '$shop_address', '$category', '$items_list', $stops)";

    if (mysqli_query($conn, $sql)) {
        echo json_encode(["status" => "success", "message" => "Successfully saved to XAMPP!"]);
    } else {
        echo json_encode(["status" => "error", "message" => "SQL Error: " . mysqli_error($conn)]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "No data received. Check App URL."]);
}
?>