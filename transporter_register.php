<?php
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require 'PHPMailer/PHPMailer.php';
require 'PHPMailer/SMTP.php';
require 'PHPMailer/Exception.php';

header("Content-Type: application/json");
include 'db_connect.php';

// Read JSON input from Android
$data = json_decode(file_get_contents("php://input"), true);

if ($data) {
    $business_name = $data['business_name'];
    $owner_name = $data['owner_name'];
    $email = $data['email'];
    $phone = $data['phone'];
    $v_type = $data['vehicle_type'];
    $license = $data['license_no'];
    $reg_no = $data['reg_no'];
    
    $otp = rand(100000, 999999);

    // SQL to Insert Transporter
    $sql = "INSERT INTO transporters (business_name, owner_name, email, phone, vehicle_type, license_no, reg_no, otp) 
            VALUES ('$business_name', '$owner_name', '$email', '$phone', '$v_type', '$license', '$reg_no', '$otp')
            ON DUPLICATE KEY UPDATE otp='$otp', verified=0";

    if ($conn->query($sql)) {
        // Send OTP via Email
        $mail = new PHPMailer(true);
        try {
            $mail->isSMTP();
            $mail->Host = 'smtp.gmail.com';
            $mail->SMTPAuth = true;
            $mail->Username = 'kommumaheshmahesh24@gmail.com';
            $mail->Password = 'jgvvasquqplrgdqu'; 
            $mail->SMTPSecure = 'tls';
            $mail->Port = 587;

            $mail->setFrom('kommumaheshmahesh24@gmail.com', 'GoTrolly Transporter');
            $mail->addAddress($email);
            $mail->Subject = "Transporter Verification OTP";
            $mail->Body = "<h2>Your verification code is: <b>$otp</b></h2>";
            $mail->send();

            echo json_encode(["status" => "success", "message" => "OTP sent to your email"]);
        } catch (Exception $e) {
            echo json_encode(["status" => "error", "message" => "Mail error: " . $mail->ErrorInfo]);
        }
    } else {
        echo json_encode(["status" => "error", "message" => "Database error"]);
    }
}
?>