
<?php
if (session_id() == '') {
	session_start();
}
require 'connect.php';

if (!isset($_SESSION['admin_id'])) {
	header('Location: login.php');
	exit;
}

$id = $_SESSION['admin_id'];

// search query for admin login
$query = $conn->query("SELECT * FROM `admin` WHERE `admin_id` = '$id'") or die($conn->error);
$fetch = $query->fetch_array();
$name = isset($fetch['name']) ? $fetch['name'] : '';
?>
