<?php
require_once 'config.php';

// Get data from the 'terminated' table that is not older than 3 years.
$three_years_ago = date('Y-m-d', strtotime('-3 years'));
$stmt = $conn->prepare("SELECT * FROM `terminated` WHERE `delete_date` >= ?");
if (!$stmt) {
    die("Preparation failed: " . $conn->error);
}

$stmt->bind_param("s", $three_years_ago);
$stmt->execute();
$result = $stmt->get_result();

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Terminated Employees History</title>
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
            width: 80%;
            margin-top: 40px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 12px;
            text-align: left;
        }
        th {
            background-color: #007bff;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Terminated Employees History (Last 3 Years)</h2>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Position</th>
                    <th>Salary</th>
                    <th>Email</th>
                    <th>Date of Birth</th>
                    <th>Office</th>
                    <th>Home Address</th>
                    <th>Hired Date</th>
                    <th>Contract</th>
                    <th>Terminated By (Deleter ID)</th>
                    <th>Termination Date</th>
                    <th>Termination Time</th>
                </tr>
            </thead>
            <tbody>
                <?php while ($row = $result->fetch_assoc()) { ?>
                    <tr>
                        <td><?php echo htmlspecialchars($row['id']); ?></td>
                        <td><?php echo htmlspecialchars($row['name']); ?></td>
                        <td><?php echo htmlspecialchars($row['position']); ?></td>
                        <td><?php echo htmlspecialchars($row['salary']); ?></td>
                        <td><?php echo htmlspecialchars($row['email']); ?></td>
                        <td><?php echo htmlspecialchars($row['dob']); ?></td>
                        <td><?php echo htmlspecialchars($row['office']); ?></td>
                        <td><?php echo htmlspecialchars($row['home_address']); ?></td>
                        <td><?php echo htmlspecialchars($row['hired_date']); ?></td>
                        <td><?php echo htmlspecialchars($row['contract']); ?></td>
                        <td><?php echo htmlspecialchars($row['deleter_id']); ?></td>
                        <td><?php echo htmlspecialchars($row['delete_date']); ?></td>
                        <td><?php echo htmlspecialchars($row['delete_time']); ?></td>
                    </tr>
                <?php } ?>
            </tbody>
        </table>
    </div>
</body>
</html>

<?php
$stmt->close();
$conn->close();
?>
