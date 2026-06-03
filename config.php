<?php
$servername = "localhost";
$username   = "root";
$password   = "YOUR_DB_PASSWORD";
$dbname     = "employee_management_system";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
