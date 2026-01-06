<?php
header('Content-Type: application/json');
include 'db_connect.php';

$email = $_POST['email'] ?? '';
$otp   = $_POST['otp'] ?? '';

if (empty($email) || empty($otp)) {
    echo json_encode([
        "status" => "error",
        "message" => "Email and OTP required"
    ]);
    exit;
}

// Verify OTP from database
$sql = "SELECT id FROM drivers WHERE email='$email' AND otp='$otp'";
$result = mysqli_query($conn, $sql);

if (mysqli_num_rows($result) == 1) {

    // Mark driver as verified
    mysqli_query(
        $conn,
        "UPDATE drivers SET verified = 1 WHERE email = '$email'"
    );

    echo json_encode([
        "status" => "success",
        "message" => "Driver account verified successfully"
    ]);

} else {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid OTP"
    ]);
}
?>
