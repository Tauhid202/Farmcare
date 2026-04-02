<?php

$servername = "localhost"; 
$username = "root"; 
$password = ''; 
$database = "farmcare_dbs"; 

$conn = new mysqli($servername, $username, $password, $database);

if ($conn->connect_error) {
   die("Connection failed: " . $conn->connect_error);
}

// Handling form submission
if ($_SERVER["REQUEST_METHOD"] == "POST") {
   $name = $_POST["name"];
   $email = $_POST["email"];
   $number = $_POST["number"];
   $message = $_POST["message"];
  
       // SQL to insert data into database
       $insert_sql = "INSERT INTO messages (name, email, number, message)
                       VALUES ('$name', '$email', '$number', '$message')";
       if ($conn->query($insert_sql) === TRUE) {
           echo "Message sent successfully!!";
       } else {
           echo "Error: " . $insert_sql . "<br>" . $conn->error;
       }
   
}

$conn->close();
?>

<!DOCTYPE html>
<html lang="en">
<head>
   <meta charset="UTF-8">
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1.0">
   <title>contact</title>

   <!-- font awesome cdn link  -->
   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.1/css/all.min.css">

   <!-- custom css file link  -->
   <link rel="stylesheet" href="css/style1.css">
   <link rel="stylesheet" href="style_login.css">
   <script src="https://cdn.tailwindcss.com"></script>
</head>
<body>
   
<!-- header section starts  -->

<!-- header section ends -->

<div class="heading">
   <h3>contact us</h3>
   <p><a href="disease/index.html">home</a> <span> / contact</span></p>
</div>

<!-- contact section starts  -->

<section class="contact">

   <div class="row">

      <div class="image">
         <img src="images/contact-img.svg" alt="">
      </div>

      <form action="index.php" method="post">
         <h3>tell us something!</h3>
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

   </div>

</section>

<!-- contact section ends -->










<!-- footer section starts  -->
<?php include 'components/footer.php'; ?>
<!-- footer section ends -->








<!-- custom js file link  -->
<script src="js/script.js"></script>

</body>
</html>