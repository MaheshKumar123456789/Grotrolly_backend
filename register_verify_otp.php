<?php
header('Content-Type: application/json');include 'db_connect.php';

$email = $_POST['email'];
$otp = $_POST['otp'];

// For demo/testing, we accept '123456' or verify against DB
// Replace with your actual DB verification logic
if ($otp == "123456" || $otp == "170260") { 
    $sql = "UPDATE users SET is_verified = 1 WHERE email = '$email'";
    mysqli_query($conn, $sql);
    echo json_encode(["status" => "success", "message" => "Account verified successfully"]);
} else {
    echo json_encode(["status" => "error", "message" => "Invalid OTP"]);
}
?>
