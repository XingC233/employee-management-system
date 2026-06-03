<?php
require_once 'config.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['fire_employee'])) {
    $your_id = $_POST['your_id'];
    $employee_id = $_POST['employee_id'];

    // get deleted employee info
    $stmt = $conn->prepare("SELECT * FROM employees WHERE id = ?");
    if (!$stmt) {
        echo "<div style='position: fixed; top: 20px; left: 50%; transform: translateX(-50%); background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; font-size: 16px;'>Preparation failed: " . $conn->error . "</div>";
    } else {
        $stmt->bind_param("s", $employee_id);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result->num_rows > 0) {
            $employee = $result->fetch_assoc();

            // Insert into the 'terminated' table.
            $insert_stmt = $conn->prepare("INSERT INTO `terminated` (`id`, `name`, `position`, `salary`, `email`, `dob`, `office`, `home_address`, `hired_date`, `contract`, `nin`, `deleter_id`, `delete_date`, `delete_time`) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
            if (!$insert_stmt) {
                echo "<div style='position: fixed; top: 20px; left: 50%; transform: translateX(-50%); background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; font-size: 16px;'>Preparation failed: " . $conn->error . "</div>";
            } else {
                $delete_date = date('Y-m-d');
                $delete_time = date('Y-m-d H:i:s');
                $insert_stmt->bind_param(
                    "isssssssssssss",
                    $employee['id'],
                    $employee['name'],
                    $employee['position'],
                    $employee['salary'],
                    $employee['email'],
                    $employee['dob'],
                    $employee['office'],
                    $employee['home_address'],
                    $employee['hired_date'],
                    $employee['contract'],
                    $employee['nin'],
                    $your_id,
                    $delete_date,
                    $delete_time
                );

                if ($insert_stmt->execute()) {
                    // Insert into the 'terminated' table first, then delete the employee record to avoid data loss.
                    $delete_stmt = $conn->prepare("DELETE FROM employees WHERE id = ?");
                    if (!$delete_stmt) {
                        echo "<div style='position: fixed; top: 20px; left: 50%; transform: translateX(-50%); background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; font-size: 16px;'>Preparation failed: " . $conn->error . "</div>";
                    } else {
                        $delete_stmt->bind_param("s", $employee_id);
                        if ($delete_stmt->execute()) {
                            echo "<div style='position: fixed; top: 20px; left: 50%; transform: translateX(-50%); background-color: #d4edda; color: #155724; padding: 15px; border-radius: 5px; font-size: 16px;'>Employee {$employee_id} has left the company for a different job.</div>";
                        } else {
                            echo "<div style='position: fixed; top: 20px; left: 50%; transform: translateX(-50%); background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; font-size: 16px;'>Error terminating employee: " . $delete_stmt->error . "</div>";
                        }
                    }
                } else {
                    echo "<div style='position: fixed; top: 20px; left: 50%; transform: translateX(-50%); background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; font-size: 16px;'>Error inserting into terminated table: " . $insert_stmt->error . "</div>";
                }
            }
        } else {
            echo "<div style='position: fixed; top: 20px; left: 50%; transform: translateX(-50%); background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; font-size: 16px;'>Employee not found.</div>";
        }
    }
}

$conn->close();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Terminate Employee Contract</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .container {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
            width: 400px;
            margin-top: 40px;
        }
        form {
            display: flex;
            flex-direction: column;
        }
        input[type="text"], input[type="number"] {
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
        }
        button {
            padding: 10px;
            background-color: #007bff;
            color: #ffffff;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Terminate Employee Contract</h2>
        <form method="POST" action="">
            <label for="your_id">Your ID:</label>
            <input type="number" id="your_id" name="your_id" required>

            <label for="employee_id">Employee ID to Terminate:</label>
            <input type="number" id="employee_id" name="employee_id" required>

            <button type="submit" name="fire_employee">Terminate Contract</button>
        </form>
        <br>
        <a href="terminated_history.php">View Terminated Employees History</a>
    </div>
</body>
</html>
