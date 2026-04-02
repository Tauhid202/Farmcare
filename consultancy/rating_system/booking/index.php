<?php
session_start(); // Start session to use session variables

$servername = "localhost"; 
$username = "root"; 
$password = ''; 
$database = "farmcare_dbs"; 

// Create connection
$conn = new mysqli($servername, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Handling form submission
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name = $_POST["name"];
    $email = $_POST["email"];
    $phone = $_POST["phone"];
    $date = $_POST["choose-date"];
    $time = $_POST["choose-Time"];
    $location = $_POST["choose-Location"];
    $category = $_POST["select-category"];

    // Checking if the booking already exists in the database
    $check_sql = "SELECT * FROM bookings WHERE name='$name' AND email='$email' AND phone='$phone' AND date='$date' AND time='$time' AND location='$location' AND category='$category'";
    $result = $conn->query($check_sql);
    
    if ($result->num_rows > 0) {
        $_SESSION['message'] = "This booking already exists.";
    } else {
        // SQL to insert data into database
        $insert_sql = "INSERT INTO bookings (name, email, phone, date, time, location, category)
                       VALUES ('$name', '$email', '$phone', '$date', '$time', '$location', '$category')";

        if ($conn->query($insert_sql) === TRUE) {
            $_SESSION['message'] = "Booking successful!";
        } else {
            $_SESSION['message'] = "Error: " . $insert_sql . "<br>" . $conn->error;
        }
    }

    // Redirect back to the same page after form submission to avoid resubmission on page refresh
    header("Location: " . $_SERVER['PHP_SELF']);
    exit();
}

// Close the database connection
$conn->close();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Form</title>
    <link rel="stylesheet" href="style.css">
    <script>
        // JavaScript to display pop-up message based on session variable
        <?php
        if (isset($_SESSION['message'])) {
            echo "alert('" . $_SESSION['message'] . "');";
            unset($_SESSION['message']); // Clear the message after displaying
        }
        ?>
    </script>
</head>
<body>
    <div class="background">
        <div class="booking-form">
            <h2>Expert's Appointment</h2>
            <form action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>" method="post">
                <label for="name">Name:</label>
                <input type="text" name="name" id="name" required>
 
                <label for="email">Email:</label>
                <input type="email" name="email" id="email" required>
           
                <label for="phone">Phone:</label>
                <input type="text" name="phone" id="phone" required>
           
                <label for="date">Choose Date:</label>
                <input type="date" name="choose-date" id="choose-date" required>
               
                <label for="time">Choose Time:</label>
                <select name="choose-Time" id="choose-Time" required>
                    <option value="">Select Time</option>
                    <option value="09:00 AM">9:00 AM</option>
                    <option value="10:00 AM">10:00 AM</option>
                    <option value="11:00 AM">11:00 AM</option>
                    <option value="4:00 PM">4:00 PM</option>
                </select>
                

                <label for="location">Choose Consultant:</label>
                <select name="choose-Location" id="choose-Location" required style="width: 500px; height: 40px;">
                    <option value="">Select Consultant</option>
                    <option value="Dr. Walter White">Dr. Walter White</option>
                    <option value="Dr. Arko Sarker">Dr. Arko Sarker</option>
                    <option value="Dr. Ash Mahrez">Dr. Ash Mahrez</option>
                    <option value="Dr. Hameem">Dr. Hameem</option>
                    <option value="Dr. T Tanvir">Dr. T Tanvir</option>
                    <option value="Dr. Suxena">Dr. Suxena</option>
                </select>

                <div class="option">
                    <input type="radio" name="select-category" id="select-category-1" value="Online">
                    <label for="select-category-1">Online</label>
                </div>
                <div class="option">
                    <input type="radio" name="select-category" id="select-category-2" value="Offline">
                    <label for="select-category-2">Offline</label>
                </div>
                
                <button type="submit">Book Now</button>
            </form>
        </div>
    </div>
</body>
</html>
