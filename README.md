## debug console

dart-sdk/lib/\_internal/js_dev_runtime/patch/async_patch.dart 183:69 <fn>

## login.php

<?php 
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
require 'connect.php';
$flag['success'] = 0;
$flag['data'] = array();
$phone=$_GET['phone'];
$password=$_GET['password'];
if ($res = mysqli_query($con, "select * from users where phone = '$phone' and password = '$password'")) {
if (mysqli_num_rows($res) > 0) {
$flag['success'] = 1;
}
while ($row = mysqli_fetch_assoc($res)) {
$flag['data'][] = $row;
}
} 
print(json_encode($flag)); 
mysqli_close($con);
?>
