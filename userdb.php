<?php
$conn = new mysqli("localhost", "root", "", "trollygo");

if ($conn->connect_error) {
    die(json_encode(["status"=>"error","message"=>"DB Failed"]));
}
?>