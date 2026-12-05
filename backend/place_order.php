<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Content-Type: application/json");
include "connection.php";

$data = json_decode(file_get_contents("php://input"), true);
$userid = $data['userid'] ?? '';
$total = $data['totalprice'] ?? 0;
$items = $data['items'] ?? [];

if ($userid == '' || empty($items)) {
    echo json_encode(["code" => 0, "message" => "Missing order details"]);
    exit;
}

$stmt = $conn->prepare("INSERT INTO orders (userid, totalprice) VALUES (?, ?)");
$stmt->bind_param("sd", $userid, $total);
$stmt->execute();
$orderid = $conn->insert_id;

$stmt2 = $conn->prepare("INSERT INTO order_items (orderid, productid, quantity, price) VALUES (?, ?, ?, ?)");
foreach ($items as $item) {
    $stmt2->bind_param("iiid", $orderid, $item['productid'], $item['quantity'], $item['price']);
    $stmt2->execute();
}

echo json_encode(["code" => 1, "message" => "Order placed", "orderid" => $orderid]);
?>