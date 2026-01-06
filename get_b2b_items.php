<?php
header('Content-Type: application/json');
include 'db_connect.php';

$category = $_GET['category'] ?? 'Dairy';

// Query items from your XAMPP table
$sql = "SELECT * FROM b2b_catalog WHERE category = '$category'";
$result = mysqli_query($conn, $sql);
$items = [];

if ($result) {
    while($row = mysqli_fetch_assoc($result)) {
        $items[] = [
            "id" => (int)$row['id'],
            "name" => $row['name'],
            "unit" => $row['unit'],
            "emoji" => $row['emoji'],
            "category" => $row['category']
        ];
    }
    echo json_encode(["status" => "success", "items" => $items]);
} else {
    echo json_encode(["status" => "error", "message" => mysqli_error($conn)]);
}
?>