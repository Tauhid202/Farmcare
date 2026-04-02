<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Booking Form</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="background">
        <div class="booking-form">
            <h2>Sent message</h2>
            <form action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>" method="post">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required><br>
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required><br>
                <label for="number">Phone Number:</label>
                <input type="tel" id="number" name="number" required><br>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message" rows="4" required></textarea><br>
                <input type="submit" name="submit" value="Send Message">
            </form>
            <?php
            // PHP code for handling form submission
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

            if ($_SERVER["REQUEST_METHOD"] == "POST") {
                $name = $_POST["name"];
                $email = $_POST["email"];
                $number = $_POST["number"];
                $message = $_POST["message"];

                // SQL to insert data into database
                $insert_sql = "INSERT INTO messages (name, email, number, message)
                               VALUES ('$name', '$email', '$number', '$message')";

                if ($conn->query($insert_sql) === TRUE) {
                    echo "<script>alert('Message sent successfully!!');</script>";
                } else {
                    echo "Error: " . $insert_sql . "<br>" . $conn->error;
                }
            }

            // Close the database connection
            $conn->close();
            ?>
        </div>
    </div>
</body>
</html>
