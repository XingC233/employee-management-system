<?php
require_once '../config.php';

$query = isset($_POST['query']) ? $_POST['query'] : "";

$sql = "SELECT id, name, position, email FROM employees WHERE name LIKE ? OR position LIKE ? OR office LIKE ?";
$stmt = $conn->prepare($sql);
$likeQuery = "%" . $query . "%";
$stmt->bind_param("sss", $likeQuery, $likeQuery, $likeQuery);
$stmt->execute();
$result = $stmt->get_result();

$output = "";
if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $id       = htmlspecialchars($row['id']);
        $name     = htmlspecialchars($row['name']);
        $position = htmlspecialchars($row['position']);
        $email    = htmlspecialchars($row['email']);
        $output .= "
            <div class='profile-card' data-id='{$id}'>
                <img src='default_photo.png' alt='{$name}'>
                <div class='info'>
                    <h3>{$name}</h3>
                    <p>Position: {$position}</p>
                    <p>Email: {$email}</p>
                </div>
            </div>
        ";
    }
} else {
    $output = "<p>No employees found.</p>";
}

echo $output;

$stmt->close();
$conn->close();
