<?php
require_once '../config.php';

$employeeId = isset($_POST['id']) ? $_POST['id'] : "";

if ($employeeId != "") {
    $sql = "SELECT id, e.name, e.position, e.salary, e.email, e.dob, e.office, e.home_address, e.hired_date, e.contract, e.nin, em.emergency_name, em.emergency_relation, em.emergency_phone FROM employees e LEFT JOIN emergency em ON e.id = em.id WHERE e.id = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("s", $employeeId);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows > 0) {
        $row = $result->fetch_assoc();
        echo "<h2>" . htmlspecialchars($row['name']) . "</h2>";
        echo "<p><strong>Position:</strong> " . htmlspecialchars($row['position']) . "</p>";
        echo "<p><strong>Salary:</strong> $" . number_format($row['salary'], 2) . "</p>";
        echo "<p><strong>Email:</strong> " . htmlspecialchars($row['email']) . "</p>";
        echo "<p><strong>Date of Birth:</strong> " . htmlspecialchars($row['dob']) . "</p>";
        echo "<p><strong>Office:</strong> " . htmlspecialchars($row['office']) . "</p>";
        echo "<p><strong>Home Address:</strong> " . htmlspecialchars($row['home_address']) . "</p>";
        echo "<p><strong>Hired Date:</strong> " . htmlspecialchars($row['hired_date']) . "</p>";
        echo "<p><strong>Contract Type:</strong> " . htmlspecialchars($row['contract']) . "</p>";
        echo "<p><strong>NIN:</strong> " . htmlspecialchars($row['nin']) . "</p>";
        echo "<h3>Emergency Contact</h3>";
        echo "<p><strong>Name:</strong> " . htmlspecialchars($row['emergency_name'] ?? '') . "</p>";
        echo "<p><strong>Relation:</strong> " . htmlspecialchars($row['emergency_relation'] ?? '') . "</p>";
        echo "<p><strong>Phone:</strong> " . htmlspecialchars($row['emergency_phone'] ?? '') . "</p>";
    } else {
        echo "<p>No details found for this employee.</p>";
    }

    $stmt->close();
} else {
    echo "<p>Invalid employee ID.</p>";
}

$conn->close();
