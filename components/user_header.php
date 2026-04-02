<?php
if(isset($message)) {
   foreach($message as $msg) {
      echo '
      <div class="message">
         <span>'.$msg.'</span>
         <i class="fas fa-times" onclick="this.parentElement.remove();"></i>
      </div>
      ';
   }
}
?>

<nav class="flex">
    <img src="pictures/logo.png" class="w-35">
    <ul>
        <li class="font-bold px-0" style="font-size:40px"><a href="#">FarmCare</a></li>
        
        <li class="font-semibold" style="font-size:15px"><a href="disease/index.html">Home</a></li>
        <li class="font-semibold" style="font-size:15px"><a href="search.php"><i class="fas fa-search"></i>search</a>

        <li class="font-semibold" style="font-size:15px"><a href="#">Services</a>
            <ul class="dropdown-content">
                <li class="font-semibold"><a href="#">Products</a></li>
                <li class="font-semibold"><a href="consultancy/diseases.html">Diseases detection</a></li>
                <li class="font-semibold"><a href="consultancy/consultancy.html">Consultancy</a></li>
            </ul>
        </li>
        <div class="icons" >
         <?php
            $count_cart_items = $conn->prepare("SELECT * FROM `cart` WHERE user_id = ?");
            $count_cart_items->execute([$user_id]);
            $total_cart_items = $count_cart_items->rowCount();
         ?>
       
         <a href="cart.php"><i class="fas fa-shopping-cart"style="font-size:25px"></i><span>(<?= $total_cart_items; ?>)</span></a>
      
         
      </div>

      <div class="profile">
         <?php
            $select_profile = $conn->prepare("SELECT * FROM `users` WHERE id = ?");
            $select_profile->execute([$user_id]);
            if($select_profile->rowCount() > 0){
               $fetch_profile = $select_profile->fetch(PDO::FETCH_ASSOC);
         ?>
         <p class="name"><?= $fetch_profile['name']; ?></p>
         <div class="flex">
            <a href="profile.php" class="btn">profile</a>
            <a href="components/user_logout.php" onclick="return confirm('logout from this website?');" class="delete-btn">logout</a>
         </div>
         
         <?php
            }else{
         ?>
            <p class="name">please login first!</p>
            <a href="login.php" class="btn">login</a>
         <?php
          }
         ?>
      </div>

    </ul>
</nav> 
