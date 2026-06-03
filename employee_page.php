<?php
require_once 'config.php';

if (isset($_POST['apply_leave'])) {
    $employee_id = $_POST['employee_id'];
    $leave_type = $_POST['leave_type'];
    $lsd = $_POST['lsd'];
    $led = $_POST['led'];
    $note = $_POST['note'];

    // Prepare to insert a leave application without inserting leave_id.
    $stmt = $conn->prepare("INSERT INTO `leave` (id, leave_type, lsd, led, note) VALUES (?, ?, ?, ?, ?)");
    if (!$stmt) {
        echo "<p>Preparation failed: " . $conn->error . "</p>";
    } else {
        $stmt->bind_param("issss", $employee_id, $leave_type, $lsd, $led, $note);
        if ($stmt->execute()) {
            echo "<p>Leave applied successfully!</p>";
        } else {
            echo "<p>Error applying leave: " . $stmt->error . "</p>";
        }
    }
}

$conn->close();
?>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Leave Request</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
            width: 500px;
        }
        .container h2 {
            text-align: center;
            margin-bottom: 30px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 10px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .form-group button {
            width: 100%;
            padding: 10px;
            background-color: #007bff;
            color: #ffffff;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .form-group button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Apply for Leave</h2>
        <form method="POST" action="">
            <div class="form-group">
                <label for="employee_id">Employee ID (from employees table):</label>
                <input type="text" id="employee_id" name="employee_id" required>
            </div>
            <div class="form-group">
                <label for="leave_type">Leave Type:</label>
                <select id="leave_type" name="leave_type" required>
                    <option value="sick">Sick</option>
                    <option value="vacation">Vacation</option>
                    <option value="personal">Personal</option>
                </select>
            </div>
            <div class="form-group">
                <label for="lsd">Leave Start Date (YYYY-MM-DD):</label>
                <input type="text" id="lsd" name="lsd" placeholder="YYYY-MM-DD" required>
            </div>
            <div class="form-group">
                <label for="led">Leave End Date (YYYY-MM-DD):</label>
                <input type="text" id="led" name="led" placeholder="YYYY-MM-DD" required>
            </div>
            <div class="form-group">
                <label for="note">Note:</label>
                <textarea id="note" name="note" rows="4"></textarea>
            </div>
            <div class="form-group">
                <button type="submit" name="apply_leave">Apply for Leave</button>
            </div>
        </form>
    </div>
</body>
</html>
