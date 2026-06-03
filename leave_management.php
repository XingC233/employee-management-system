<?php
require_once 'config.php';

// Handle approve and reject requests.
if (isset($_GET['leave_id']) && isset($_GET['status'])) {
    $leave_id = $_GET['leave_id'];
    $new_status = $_GET['status'];

    $stmt = $conn->prepare("UPDATE `leave` SET status = ? WHERE leave_id = ?");
    if (!$stmt) {
        echo "<div style='position: fixed; top: 20px; left: 50%; transform: translateX(-50%); background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; font-size: 16px;'>Preparation failed: " . $conn->error . "</div>";
    } else {
        $stmt->bind_param("si", $new_status, $leave_id);
        if ($stmt->execute()) {
            echo "<div style='position: fixed; top: 20px; left: 50%; transform: translateX(-50%); background-color: #d4edda; color: #155724; padding: 15px; border-radius: 5px; font-size: 16px;'>Leave status updated successfully!</div>";
        } else {
            echo "<div style='position: fixed; top: 20px; left: 50%; transform: translateX(-50%); background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; font-size: 16px;'>Error updating leave status: " . $stmt->error . "</div>";
        }
    }
}

// Query leave requests with status as NULL.
$sql = "SELECT leave_id, id, leave_type, lsd, led, note FROM `leave` WHERE status IS NULL";
$result = $conn->query($sql);

// Calculate the total number of leave days.
$total_days = 0;
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Leave Management</title>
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
            width: 800px;
            margin-top: 40px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 15px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
        .form-group button {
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
        <h2>Employee Leave Management</h2>
        <form method="POST" action="">
            <table>
                <thead>
                    <tr>
                        <th>Leave ID</th>
                        <th>Employee ID</th>
                        <th>Leave Type</th>
                        <th>Start Date</th>
                        <th>End Date</th>
                        <th>Note</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <?php if ($result->num_rows > 0): ?>
                        <?php while ($row = $result->fetch_assoc()): ?>
                            <tr>
                                <td><?php echo htmlspecialchars($row['leave_id']); ?></td>
                                <td><?php echo htmlspecialchars($row['id']); ?></td>
                                <td><?php echo htmlspecialchars($row['leave_type']); ?></td>
                                <td><?php echo htmlspecialchars($row['lsd']); ?></td>
                                <td><?php echo htmlspecialchars($row['led']); ?></td>
                                <td><?php echo htmlspecialchars($row['note']); ?></td>
                                <td>
                                    <button type="submit" name="update_status" value="approve" formaction="?leave_id=<?php echo htmlspecialchars($row['leave_id']); ?>&status=Approved">Approve</button>
                                    <button type="submit" name="update_status" value="reject" formaction="?leave_id=<?php echo htmlspecialchars($row['leave_id']); ?>&status=Rejected">Reject</button>
                                </td>
                            </tr>
                            <?php
                            // Calculate leave days.
                            $start_date = new DateTime($row['lsd']);
                            $end_date = new DateTime($row['led']);
                            $total_days += $end_date->diff($start_date)->days + 1;
                            ?>
                        <?php endwhile; ?>
                    <?php else: ?>
                        <tr>
                            <td colspan="7">No leave applications pending approval.</td>
                        </tr>
                    <?php endif; ?>
                </tbody>
            </table>
        </form>
        <div class="form-group">
            <p>Total Leave Days for Pending Applications: <?php echo $total_days; ?> days</p>
        </div>
    </div>
</body>
</html>

<?php
$conn->close();
?>
