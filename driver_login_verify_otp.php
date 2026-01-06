<?php
header("Content-Type: application/json");
include 'db_connect.php';

// Read JSON
$data = json_decode(file_get_contents("php://input"), true);

$email = $data['email'] ?? '';
$otp   = $data['otp'] ?? '';

if (empty($email) || empty($otp)) {
    echo json_encode([
        "status"=>"error",
        "message"=>"Email and OTP required"
    ]);
    exit;
}

// Verify OTP
$result = mysqli_query(
    $conn,
    "SELECT id, name, phone, vehicle_type 
     FROM drivers 
     WHERE email='$email' AND otp='$otp' AND verified=1"
);

if (mysqli_num_rows($result) === 1) {

    $driver = mysqli_fetch_assoc($result);

    // Clear OTP after login
    mysqli_query(
        $conn,
        "UPDATE drivers SET otp=NULL WHERE email='$email'"
    );

    echo json_encode([
        "status"=>"success",
        "message"=>"Driver login successful",
        "driver"=>[
            "id"=>$driver['id'],
            "name"=>$driver['name'],
            "email"=>$email,
            "phone"=>$driver['phone'],
            "vehicle_type"=>$driver['vehicle_type']
        ]
    ]);

} else {
    echo json_encode([
        "status"=>"error",
        "message"=>"Invalid OTP"
    ]);
}
?>
