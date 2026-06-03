<?php
require_once 'config.php';

if (isset($_POST['update_employee'])) {
    $update_id = $_POST['update_id'];
    $new_position = $_POST['new_position'];
    $salary_increase = $_POST['salary_increase'];

    // Fetch current salary
    $stmt = $conn->prepare("SELECT salary FROM employees WHERE id = ?");
    if (!$stmt) {
        echo "<p>Preparation failed: " . $conn->error . "</p>";
    } else {
        $stmt->bind_param("s", $update_id);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result->num_rows > 0) {
            $row = $result->fetch_assoc();
            $current_salary = $row['salary'];

            // Calculate the new salary.
            $new_salary = $current_salary * (1 + ($salary_increase / 100));

            // Update employee position and salary.
            $update_stmt = $conn->prepare("UPDATE employees SET position = ?, salary = ? WHERE id = ?");
            if (!$update_stmt) {
                echo "<p>Preparation failed: " . $conn->error . "</p>";
            } else {
                $update_stmt->bind_param("sds", $new_position, $new_salary, $update_id);

                if ($update_stmt->execute()) {
                    header("Location: manage_employee.php?update_success=1");
                    exit();
                } else {
                    echo "<p>Error executing update: " . $update_stmt->error . "</p>";
                }
            }
        } else {
            echo "<p>Employee ID not found.</p>";
        }
    }
}

$conn->close();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Employee</title>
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
        .form-group input, .form-group select {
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
        <h2>Update Employee Position and Salary</h2>
        <form method="POST" action="">
            <div class="form-group">
                <label for="update_id">Employee ID:</label>
                <input type="text" id="update_id" name="update_id" required>
            </div>
            <div class="form-group">
                <label for="new_position">New Position:</label>
                <select id="new_position" name="new_position" required>
                    <option value="CEO">CEO</option>
                    <option value="PA">PA</option>
                    <option value="CTO">CTO</option>
                    <option value="CMO">CMO</option>
                    <option value="CFO">CFO</option>
                    <option value="COO">COO</option>
                    <option value="Health & Safety Officer">Health & Safety Officer</option>
                    <option value="Factory Worker">Factory Worker</option>
                    <option value="Delivery Driver">Delivery Driver</option>
                    <option value="Accountant">Accountant</option>
                    <option value="Financial Analyst">Financial Analyst</option>
                    <option value="Brand Developer">Brand Developer</option>
                    <option value="Industry Researcher">Industry Researcher</option>
                    <option value="Product Designer">Product Designer</option>
                    <option value="Front End Developer">Front End Developer</option>
                    <option value="Back End Developer">Back End Developer</option>
                    <option value="Full Stack Developer">Full Stack Developer</option>
                    <option value="Junior Developer">Junior Developer</option>
                    <option value="Cyber Security">Cyber Security</option>
                </select>
            </div>
            <div class="form-group">
                <label for="salary_increase">Salary Increase Percentage (%):</label>
                <input type="text" id="salary_increase" name="salary_increase" required>
            </div>
            <div class="form-group">
                <button type="submit" name="update_employee">Update Employee</button>
            </div>
        </form>
    </div>
</body>
</html>
