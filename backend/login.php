<?php
header("Content-Type: application/json");
include "connection.php";

$username = $_REQUEST['username'] ?? '';
$password = $_REQUEST['password'] ?? '';

if ($username == '' || $password == '') {
    echo json_encode(["code" => 0, "message" => "Enter your username and password"]);
    exit;
}

$stmt = $conn->prepare("SELECT userid, firstname, lastname, email, phone, password FROM users WHERE email = ? OR phone = ?");
$stmt->bind_param("ss", $username, $username);
$stmt->execute();
$result = $stmt->get_result();

if ($row = $result->fetch_assoc()) {
    if (password_verify($password, $row['password'])) {
        unset($row['password']);
        echo json_encode(["code" => 1, "userdetails" => [$row]]);
    } else {
        echo json_encode(["code" => 0, "message" => "Wrong password"]);
    }
} else {
    echo json_encode(["code" => 0, "message" => "User not found"]);
}
?>