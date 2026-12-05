<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");

$conn = new mysqli("localhost", "root", "", "jewelleryshop2");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>