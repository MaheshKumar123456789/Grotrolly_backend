<?php
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

/* ====== MANUAL PHPMailer LOAD (NO COMPOSER) ====== */
require 'PHPMailer/PHPMailer.php';
require 'PHPMailer/SMTP.php';
require 'PHPMailer/Exception.php';

header("Content-Type: application/json");

/* ====== DB CONNECTION ====== */
$conn = new mysqli("localhost", "root", "", "trollygo");
if ($conn->connect_error) {
    echo json_encode(["status"=>"error","message"=>"DB connection failed"]);
    exit;
}

/* ====== READ POST DATA ====== */
$name  = $_POST['name']  ?? '';
$email = $_POST['email'] ?? '';

if (empty($name) || empty($email)) {
    echo json_encode(["status"=>"error","message"=>"Name & Email required"]);
    exit;
}

/* ====== GENERATE OTP ====== */
$otp = rand(100000, 999999);

/* ====== INSERT OR UPDATE USER ====== */
$check = $conn->query("SELECT id FROM users WHERE email='$email'");
if ($check->num_rows > 0) {
    $conn->query("UPDATE users SET name='$name', otp='$otp', verified=0 WHERE email='$email'");
} else {
    $conn->query("INSERT INTO users (name,email,otp,verified) VALUES ('$name','$email','$otp',0)");
}

/* ====== SEND OTP MAIL ====== */
$mail = new PHPMailer(true);

try {
    $mail->isSMTP();
    $mail->Host       = 'smtp.gmail.com';
    $mail->SMTPAuth   = true;
    $mail->Username   = 'kommumaheshmahesh24@gmail.com';
    $mail->Password   = 'jgvv asqu qplr gdqu'; // <-- App password
    $mail->SMTPSecure = 'tls';
    $mail->Port       = 587;

    $mail->setFrom('kommumaheshmahesh24@gmail.com', 'TrollyGo');
    $mail->addAddress($email);

    $mail->isHTML(true);
    $mail->Subject = "Email Verification OTP";
    $mail->Body    = "<h2>Your OTP is <b>$otp</b></h2>";

    $mail->send();

    echo json_encode([
        "status"=>"success",
        "message"=>"OTP sent to email"
    ]);

} catch (Exception $e) {
    echo json_encode([
        "status"=>"error",
        "message"=>"Mail error: ".$mail->ErrorInfo
    ]);
}
?>
