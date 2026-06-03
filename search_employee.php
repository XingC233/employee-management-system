<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Directory</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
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
        .search-container {
            margin: 20px;
            text-align: center;
        }
        .search-container input {
            padding: 10px;
            width: 60%;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .directory {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            padding: 20px;
        }
        .profile-card {
            background-color: #ffffff;
            width: 300px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            text-align: center;
            transition: transform 0.3s;
            cursor: pointer;
        }
        .profile-card:hover {
            transform: translateY(-5px);
        }
        .profile-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }
        .profile-card .info {
            padding: 20px;
        }
        .profile-card .info h3 {
            margin: 0 0 10px;
        }
        .profile-card .info p {
            margin: 5px 0;
            color: #555;
        }
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.7);
            justify-content: center;
            align-items: center;
        }
        .modal-content {
            background: #ffffff;
            padding: 30px;
            width: 600px;
            border-radius: 10px;
            text-align: left;
        }
        .close {
            position: absolute;
            top: 10px;
            right: 20px;
            font-size: 24px;
            color: #000;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <div class="header">Company-Wide Employee Directory</div>
    <div class="search-container">
        <input type="text" id="search" placeholder="Search employees by department, job title, or location...">
    </div>
    <div class="directory" id="directory"></div>

    <div class="modal" id="employeeModal">
        <div class="modal-content" id="modalContent">
            <span class="close" id="closeModal">&times;</span>
            <div id="employeeDetails"></div>
        </div>
    </div>

    <script>
        $(document).ready(function() {
            function fetchEmployees(query = "") {
                $.ajax({
                    url: "api/fetch_employees.php",
                    method: "POST",
                    data: { query: query },
                    success: function(data) {
                        $('#directory').html(data);
                    }
                });
            }

            // Initial load of all employee information.
            fetchEmployees();

            // Real-time filtering of the search input box.
            $('#search').on('input', function() {
                let query = $(this).val();
                fetchEmployees(query);
            });

            // Click on the profile card to load detailed information.
            $(document).on('click', '.profile-card', function() {
                let employeeId = $(this).data('id');
                $.ajax({
                    url: "api/fetch_employee_details.php",
                    method: "POST",
                    data: { id: employeeId },
                    success: function(data) {
                        $('#employeeDetails').html(data);
                        $('#employeeModal').fadeIn();
                    }
                });
            });

            // Close the modal.
            $('#closeModal').click(function() {
                $('#employeeModal').fadeOut();
            });
        });
    </script>
</body>
</html>
