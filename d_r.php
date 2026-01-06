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

/* ====== READ POST DATA (JSON) ====== */
$data = json_decode(file_get_contents("php://input"), true);

$name          = $data['name'] ?? '';
$email         = $data['email'] ?? '';
$phone         = $data['phone'] ?? '';
$vehicle_type  = $data['vehicle_type'] ?? '';
$license_no    = $data['license_no'] ?? '';
$vehicle_reg_no= $data['vehicle_reg_no'] ?? '';
$latitude      = $data['latitude'] ?? 0;
$longitude     = $data['longitude'] ?? 0;

if (empty($name) || empty($email) || empty($phone) || empty($vehicle_type)) {
    echo json_encode(["status"=>"error","message"=>"Required fields missing"]);
    exit;
}

/* ====== GENERATE OTP ====== */
$otp = rand(100000, 999999);

/* ====== INSERT OR UPDATE DRIVER ====== */
$check = $conn->query("SELECT id FROM drivers WHERE email='$email'");

if ($check->num_rows > 0) {
    $conn->query("
        UPDATE drivers SET
            name='$name',
            phone='$phone',
            vehicle_type='$vehicle_type',
            license_no='$license_no',
            vehicle_reg_no='$vehicle_reg_no',
            latitude='$latitude',
            longitude='$longitude',
            otp='$otp',
            verified=0
        WHERE email='$email'
    ");
} else {
    $conn->query("
        INSERT INTO drivers
            (name,email,phone,vehicle_type,license_no,vehicle_reg_no,latitude,longitude,otp,verified)
        VALUES
            ('$name','$email','$phone','$vehicle_type','$license_no','$vehicle_reg_no','$latitude','$longitude','$otp',0)
    ");
}

/* ====== SEND OTP MAIL ====== */
$mail = new PHPMailer(true);

try {
    $mail->isSMTP();
    $mail->Host       = 'smtp.gmail.com';
    $mail->SMTPAuth   = true;
    $mail->Username   = 'kommumaheshmahesh24@gmail.com';
    $mail->Password   = 'jgvvasquqplrgdqu'; // 🔴 NO SPACES
    $mail->SMTPSecure = 'tls';
    $mail->Port       = 587;

    $mail->setFrom('kommumaheshmahesh24@gmail.com', 'GoTrolley Driver');
    $mail->addAddress($email);

    $mail->isHTML(true);
    $mail->Subject = "Driver Email Verification OTP";
    $mail->Body    = "<h2>Your Driver OTP is <b>$otp</b></h2>";

    $mail->send();

    echo json_encode([
        "status"=>"success",
        "message"=>"OTP sent to driver email"
    ]);

} catch (Exception $e) {
    echo json_encode([
        "status"=>"error",
        "message"=>"Mail error: ".$mail->ErrorInfo
    ]);
}
?>
