<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Content-Type: application/json");
include "connection.php";

$userid = $_REQUEST['userid'] ?? '';

if ($userid == '') {
    echo json_encode(["success" => 0, "data" => []]);
    exit;
}

$stmt = $conn->prepare("SELECT orderid, totalprice, status, orderdate FROM orders WHERE userid = ? ORDER BY orderid DESC");
$stmt->bind_param("s", $userid);
$stmt->execute();
$result = $stmt->get_result();

$orders = [];
while ($row = $result->fetch_assoc()) {
    $orders[] = $row;
}

echo json_encode(["success" => 1, "data" => $orders]);
?>