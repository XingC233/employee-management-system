<?php
require_once 'config.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Autogenerate a unique 8-digit ID.
    do {
        $id = rand(10000000, 99999999);
        $checkId = $conn->prepare("SELECT id FROM employees WHERE id = ?");
        $checkId->bind_param("s", $id);
        $checkId->execute();
        $checkId->store_result();
    } while ($checkId->num_rows > 0);
    
    // Fetch user input.
    $name = $_POST['name'];
    $position = $_POST['position'];
    $salary = $_POST['salary'];
    $email = $_POST['email'];
    $dob = $_POST['dob'];
    $office = $_POST['office'];
    $home_address = $_POST['home_address'];
    $hired_date = $_POST['hired_date'];
    $contract = $_POST['contract'];
    $nin = $_POST['nin'];
    $hashed_password = password_hash($_POST['password'], PASSWORD_DEFAULT);
    $emergency_name = isset($_POST['emergency_name']) ? $_POST['emergency_name'] : null;
    $emergency_relation = isset($_POST['emergency_relation']) ? $_POST['emergency_relation'] : null;
    $emergency_phone = isset($_POST['emergency_phone']) ? $_POST['emergency_phone'] : null;

    // Insert employee information.
    $stmt = $conn->prepare("INSERT INTO employees (id, name, position, salary, email, dob, office, home_address, hired_date, contract, nin, hashed_password) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("ssssssssssss", $id, $name, $position, $salary, $email, $dob, $office, $home_address, $hired_date, $contract, $nin, $hashed_password);
    if ($stmt->execute()) {
        // Insert emergency contact information before redirecting.
        if ($emergency_name && $emergency_relation && $emergency_phone) {
            $stmt_em = $conn->prepare("INSERT INTO emergency (id, emergency_name, emergency_relation, emergency_phone) VALUES (?, ?, ?, ?)");
            $stmt_em->bind_param("ssss", $id, $emergency_name, $emergency_relation, $emergency_phone);
            $stmt_em->execute();
        }
        header("Location: manage_employee.php?success=1");
        exit();
    } else {
        echo "<p>Error adding employee: " . $stmt->error . "</p>";
    }
}
$conn->close();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Employee</title>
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
        <h2>Add New Employee</h2>
        <form method="POST" action="">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            <div class="form-group">
                <label for="position">Position:</label>
                <select id="position" name="position" required>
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
                <label for="salary">Salary:</label>
                <input type="text" id="salary" name="salary" required>
            </div>
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="dob">Date of Birth (YYYY-MM-DD):</label>
                <input type="text" id="dob" name="dob" required>
            </div>
            <div class="form-group">
                <label for="office">Office:</label>
                <select id="office" name="office" required>
                    <option value="England North Distribution Centre">England North Distribution Centre</option>
                    <option value="Lewis Building">Lewis Building</option>
                    <option value="Scotland Distribution Centre">Scotland Distribution Centre</option>
                    <option value="Kilburn Building">Kilburn Building</option>
                    <option value="Wales Distribution Centre">Wales Distribution Centre</option>
                    <option value="England Central Distribution Centre">England Central Distribution Centre</option>
                    <option value="Northern Ireland Distribution Centre">Northern Ireland Distribution Centre</option>
                    <option value="England South Distribution Centre">England South Distribution Centre</option>
                    <option value="Broadgate Tower">Broadgate Tower</option>
                </select>
            </div>
            <div class="form-group">
                <label for="home_address">Home Address:</label>
                <input type="text" id="home_address" name="home_address" required>
            </div>
            <div class="form-group">
                <label for="hired_date">Hired Date (YYYY-MM-DD):</label>
                <input type="text" id="hired_date" name="hired_date" required>
            </div>
            <div class="form-group">
                <label for="contract">Contract:</label>
                <select id="contract" name="contract" required>
                    <option value="Full-Time">Full-Time</option>
                    <option value="Part-Time">Part-Time</option>
                    <option value="Freelance">Freelance</option>
                    <option value="Internship">Internship</option>
                </select>
            </div>
            <div class="form-group">
                <label for="nin">NIN:</label>
                <input type="text" id="nin" name="nin" required>
            </div>
            <div class="form-group">
                <label for="emergency_name">Emergency Contact Name:</label>
                <input type="text" id="emergency_name" name="emergency_name">
            </div>
            <div class="form-group">
                <label for="emergency_relation">Emergency Contact Relation:</label>
                <input type="text" id="emergency_relation" name="emergency_relation">
            </div>
            <div class="form-group">
                <label for="emergency_phone">Emergency Contact Phone:</label>
                <input type="text" id="emergency_phone" name="emergency_phone">
            </div>
            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" required>
            </div>
            <div class="form-group">
                <button type="submit">Add Employee</button>
            </div>
            <div class="form-group">
                <a href="update_employee.php" style="text-decoration: none;">
                    <button type="button">Update Employee Position and Salary</button>
                </a>
            </div>
        </form>
    </div>
</body>
</html>
