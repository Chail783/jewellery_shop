<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Content-Type: application/json");
include "connection.php";

$email = $_REQUEST['email'] ?? '';

$stmt = $conn->prepare("SELECT firstname, lastname, email, phone FROM users WHERE email = ?");
$stmt->bind_param("s", $email);
$stmt->execute();
$user = $stmt->get_result()->fetch_assoc();

if ($user) {
    echo json_encode(["success" => 1, "data" => $user]);
} else {
    echo json_encode(["success" => 0, "data" => null]);
}
?>