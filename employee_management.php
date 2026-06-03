<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Management System</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #007bff;
            color: #ffffff;
            padding: 20px;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
        }
        .nav {
            background-color: #ffffff;
            padding: 10px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        .nav a {
            margin: 0 15px;
            text-decoration: none;
            color: #007bff;
            font-weight: bold;
            transition: color 0.3s;
        }
        .nav a:hover {
            color: #0056b3;
        }
        .container {
            margin: 40px auto;
            width: 80%;
            max-width: 800px;
            text-align: center;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
        }
        .container h3 {
            margin-bottom: 20px;
        }
        .footer {
            text-align: center;
            margin-top: 50px;
            color: #666;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="header">
        PeixuanHuang® Employee Management System
    </div>
    <div class="nav">
        <a href="search_employee.php">1. Search Employee Data</a>
        <a href="manage_employee.php">2. Employee Data Management</a>
        <a href="leave_management.php">3. Employee Leave Management</a>
        <a href="salary_report.php">4. Salary Report</a>
        <a href="birthday_query.php">5. Query Employee Birthdays</a>
        <a href="terminated_contracts.php">6. Record Terminated Contracts</a>
    </div>
    <div class="container">
        <h3>Welcome to the PeixuanHuang® Employee Management System</h3>
        <p>Use the navigation above to manage employees, view leave requests, generate payrolls, and more. This system is designed to streamline the process of managing employee records and ensure data accuracy.</p>
    </div>
    <div class="footer">
        &copy; 2024 PeixuanHuang® Employee Management System. All Rights Reserved.
    </div>
</body>
</html>
