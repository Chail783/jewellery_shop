
<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");
require 'connection.php';

$flag['success'] = 0;
$flag['data'] = array();

if ($res = mysqli_query($conn, "SELECT * FROM products")) {
    $flag['success'] = 1;
    while ($row = mysqli_fetch_assoc($res)) {
        $flag['data'][] = $row;
    }
}

print(json_encode($flag));
mysqli_close($conn);
?>