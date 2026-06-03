<?php
require_once 'config.php';

// Fetch the time period
$start_date = $_POST['start_date'] ?? '';
$end_date = $_POST['end_date'] ?? '';

// Initialize query conditions.
$where_clause = "1=1";
$params = [];
$types = "";

if (!empty($start_date) && !empty($end_date)) {
    $where_clause .= " AND Payroll.pay_period_start >= ? AND Payroll.pay_period_end <= ?";
    $params[] = $start_date;
    $params[] = $end_date;
    $types .= "ss";
}

// Get filter conditions.
$filter_department = $_POST['filter_department'] ?? null;
$filter_role = $_POST['filter_role'] ?? null;
$filter_salary_min = $_POST['filter_salary_min'] ?? null;
$filter_salary_max = $_POST['filter_salary_max'] ?? null;

if ($filter_department) {
    $where_clause .= " AND position.department = ?";
    $params[] = $filter_department;
    $types .= "s";
}

if ($filter_role) {
    $where_clause .= " AND employees.position = ?";
    $params[] = $filter_role;
    $types .= "s";
}

if ($filter_salary_min) {
    $where_clause .= " AND Payroll.net_pay >= ?";
    $params[] = $filter_salary_min;
    $types .= "d";
}

if ($filter_salary_max) {
    $where_clause .= " AND Payroll.net_pay <= ?";
    $params[] = $filter_salary_max;
    $types .= "d";
}

// Query salary data.
$sql = "SELECT employees.name, position.department, employees.position,
               Payroll.base_salary, Payroll.bonus, Payroll.incentives, Payroll.allowances,
               Payroll.tax_deductions, Payroll.insurance_deductions, Payroll.retirement_contributions,
               Payroll.net_pay, Payroll.pay_period_start, Payroll.pay_period_end
        FROM Payroll
        JOIN employees ON Payroll.id = employees.id
        JOIN position ON employees.position = position.position
        WHERE $where_clause";

$stmt = $conn->prepare($sql);
if ($types) {
    $stmt->bind_param($types, ...$params);
}
$stmt->execute();
$result = $stmt->get_result();

// Export as PDF or CSV.
if (isset($_POST['export_type'])) {
    $export_type = $_POST['export_type'];
    if ($export_type == 'csv') {
        header('Content-Type: text/csv');
        header('Content-Disposition: attachment;filename=salary_report.csv');
        $output = fopen('php://output', 'w');
        fputcsv($output, ['Name', 'Department', 'Position', 'Base Salary', 'Bonus', 'Incentives', 'Allowances', 'Tax Deductions', 'Insurance Deductions', 'Retirement Contributions', 'Net Pay', 'Pay Period Start', 'Pay Period End']);
        while ($row = $result->fetch_assoc()) {
            fputcsv($output, $row);
        }
        fclose($output);
        exit;
    } elseif ($export_type == 'pdf') {
        require('fpdf.php');
        $pdf = new FPDF();
        $pdf->AddPage();
        $pdf->SetFont('Arial', 'B', 12);
        $pdf->Cell(0, 10, 'Salary Report', 1, 1, 'C');
        $pdf->SetFont('Arial', '', 10);
        $header = ['Name', 'Department', 'Position', 'Base Salary', 'Bonus', 'Incentives', 'Allowances', 'Tax Deductions', 'Insurance Deductions', 'Retirement Contributions', 'Net Pay', 'Pay Period Start', 'Pay Period End'];
        foreach ($header as $col) {
            $pdf->Cell(25, 10, $col, 1);
        }
        $pdf->Ln();
        while ($row = $result->fetch_assoc()) {
            foreach ($row as $col) {
                $pdf->Cell(25, 10, $col, 1);
            }
            $pdf->Ln();
        }
        $pdf->Output('D', 'salary_report.pdf');
        exit;
    }
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Salary Report</title>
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
        <h2>Salary Report</h2>
        <form method="POST" action="">
            <label for="start_date">Start Date:</label>
            <input type="text" id="start_date" name="start_date" placeholder="YYYY-MM-DD">

            <label for="end_date">End Date:</label>
            <input type="text" id="end_date" name="end_date" placeholder="YYYY-MM-DD">

            <label for="filter_department">Department:</label>
            <input type="text" id="filter_department" name="filter_department">

            <label for="filter_role">Position:</label>
            <input type="text" id="filter_role" name="filter_role">

            <label for="filter_salary_min">Minimum Salary:</label>
            <input type="number" id="filter_salary_min" name="filter_salary_min" step="0.01">

            <label for="filter_salary_max">Maximum Salary:</label>
            <input type="number" id="filter_salary_max" name="filter_salary_max" step="0.01">

            <button type="submit" name="generate_report">Generate Report</button>
            <button type="submit" name="export_type" value="csv">Export as CSV</button>
            <button type="submit" name="export_type" value="pdf">Export as PDF</button>
        </form>
        <br>
        <table>
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Department</th>
                    <th>Position</th>
                    <th>Base Salary</th>
                    <th>Bonus</th>
                    <th>Incentives</th>
                    <th>Allowances</th>
                    <th>Tax Deductions</th>
                    <th>Insurance Deductions</th>
                    <th>Retirement Contributions</th>
                    <th>Net Pay</th>
                    <th>Pay Period Start</th>
                    <th>Pay Period End</th>
                </tr>
            </thead>
            <tbody>
                <?php while ($row = $result->fetch_assoc()) { ?>
                    <tr>
                        <td><?php echo htmlspecialchars($row['name']); ?></td>
                        <td><?php echo htmlspecialchars($row['department']); ?></td>
                        <td><?php echo htmlspecialchars($row['position']); ?></td>
                        <td><?php echo htmlspecialchars($row['base_salary']); ?></td>
                        <td><?php echo htmlspecialchars($row['bonus']); ?></td>
                        <td><?php echo htmlspecialchars($row['incentives']); ?></td>
                        <td><?php echo htmlspecialchars($row['allowances']); ?></td>
                        <td><?php echo htmlspecialchars($row['tax_deductions']); ?></td>
                        <td><?php echo htmlspecialchars($row['insurance_deductions']); ?></td>
                        <td><?php echo htmlspecialchars($row['retirement_contributions']); ?></td>
                        <td><?php echo htmlspecialchars($row['net_pay']); ?></td>
                        <td><?php echo htmlspecialchars($row['pay_period_start']); ?></td>
                        <td><?php echo htmlspecialchars($row['pay_period_end']); ?></td>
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
