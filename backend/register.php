<?php
<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Content-Type: application/json");
include "connection.php";
header("Content-Type: application/json");
include "connection.php";

$firstname = $_REQUEST['firstname'] ?? '';
$lastname  = $_REQUEST['lastname'] ?? '';
$email     = $_REQUEST['email'] ?? '';
$phone     = $_REQUEST['phone'] ?? '';
$password  = $_REQUEST['password'] ?? '';

if ($firstname == '' || $email == '' || $phone == '' || $password == '') {
    echo json_encode(["code" => 0, "message" => "Fill in all fields"]);
    exit;
}

$check = $conn->prepare("SELECT userid FROM users WHERE email = ? OR phone = ?");
$check->bind_param("ss", $email, $phone);
$check->execute();
$check->store_result();

if ($check->num_rows > 0) {
    echo json_encode(["code" => 0, "message" => "User already exists"]);
    exit;
}

$userid = uniqid();
$hashed = password_hash($password, PASSWORD_DEFAULT);

$stmt = $conn->prepare("INSERT INTO users (userid, firstname, lastname, email, phone, password) VALUES (?, ?, ?, ?, ?, ?)");
$stmt->bind_param("ssssss", $userid, $firstname, $lastname, $email, $phone, $hashed);

if ($stmt->execute()) {
    echo json_encode(["code" => 1, "message" => "Registered successfully"]);
} else {
    echo json_encode(["code" => 0, "message" => "Registration failed"]);
}
?>