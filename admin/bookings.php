<?php
include '../components/connect.php';
$select_bookings = $conn->prepare("SELECT * FROM `bookings`");
$select_bookings->execute();
$bookings = $select_bookings->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookings</title>
    <link rel="stylesheet" href="../css/admin_style.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 800px;
            margin: 20px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        
        }
        h1 {
            font-size: 24px;
            margin-bottom: 20px;
            color: #333;
            text-align: center;
        }
        .booking {
            margin-bottom: 20px;
            padding: 20px;
            background-color: #ABB2B9 ;
            border-radius: 5px;
        }
        .booking p {
            margin: 5px 0;
        color: #2471A3;
        font-size: 15px;
        }
        .booking p span {
            font-weight: bold;
        }
        .empty {
            text-align: center;
            color: #999;
            font-style: italic;
        }
    </style>
</head>
<body>
<?php include '../components/admin_header.php' ?>
    <div class="container">
        <h1>Consultancy Bookings</h1>
        <?php if (!empty($bookings)): ?>
            <?php foreach ($bookings as $booking): ?>
                <div class="booking">
                    <p><span>Name:</span> <?= $booking['name']; ?></p>
                    <p><span>Email:</span> <?= $booking['email']; ?></p>
                    <p><span>Phone:</span> <?= $booking['phone']; ?></p>
                    <p><span>Choose Date:</span> <?= $booking['date']; ?></p>
                    <p><span>Choose Time:</span> <?= date('h:i A', strtotime($booking['time'])); ?></p>
                    <p><span>Consultant Name:</span> <?= $booking['location']; ?></p>
                    <p><span>Type:</span> <?= $booking['category']; ?></p>
                   
                </div>
            <?php endforeach; ?>
        <?php else: ?>
            <p class="empty">No bookings found.</p>
        <?php endif; ?>
    </div>
</body>
</html>
