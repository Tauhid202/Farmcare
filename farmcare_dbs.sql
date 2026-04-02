-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 04, 2024 at 09:54 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `farmcare_dbs`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(100) NOT NULL,
  `name` varchar(20) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `name`, `password`) VALUES
(1, 'admin', '6216f8a75fd5bb3d5f22b6f9958cdede3fc086c2');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `name` varchar(55) NOT NULL,
  `email` varchar(20) NOT NULL,
  `phone` bigint(11) NOT NULL,
  `date` date NOT NULL,
  `time` varchar(10) NOT NULL,
  `location` varchar(55) NOT NULL,
  `category` varchar(55) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`name`, `email`, `phone`, `date`, `time`, `location`, `category`) VALUES
('tav', 'aaa@gmail.com', 1315002867, '2024-04-20', '09:00', 'Dhaka', ''),
('tav', 'aaa@gmail.com', 1315002867, '2024-04-20', '09:00', 'Dhaka', 'Option 1'),
('tav', 'aaa@gmail.com', 1315002867, '2024-04-20', '09:00', 'Dhaka', 'Option 1'),
('tav', 'aaa@gmail.com', 1315002867, '2024-04-20', '09:00', 'Dhaka', 'Option 2'),
('tav', 'aaa@gmail.com', 1315002867, '2024-04-20', '11:00', 'Barishal', ''),
('tav', 'aaa@gmail.com', 1315002867, '2024-04-20', '11:00', 'Barishal', ''),
('tav', 'aaa@gmail.com', 1315002867, '2024-04-20', '11:00', 'Barishal', ''),
('tav', 'aaa@gmail.com', 1315002867, '2024-04-20', '11:00', 'Barishal', 'Option 1'),
('tav', 'aaa@gmail.com', 1315002867, '2024-04-20', '11:00', 'Barishal', 'Option 2'),
('tav', 'aaa@gmail.com', 1315002867, '2024-04-20', '11:00', 'Barishal', 'Option 2'),
('Tauhidul', 'f@gmail.com', 1315002867, '2024-05-03', '4:00 PM', 'Barishal', ''),
('Tauhidul', 'f@gmail.com', 1315002867, '2024-05-03', '4:00 PM', 'Barishal', 'Offline'),
('Tauhidul', 't@gmail.com', 1315002867, '2024-05-04', '10:00 AM', 'Khulna', 'Online'),
('Tauhidul', 'f@gmail.com', 1315002867, '2024-05-02', '09:00 AM', 'Cumilla', 'Online'),
('admin', 'aaa@gmail.com', 1315002867, '2024-05-25', '10:00 AM', 'Barishal', 'Online');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `pid` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` int(10) NOT NULL,
  `quantity` int(10) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `pid`, `name`, `price`, `quantity`, `image`) VALUES
(16, 1, 3, 'Spray gun', 12, 1, '12.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `number` varchar(12) NOT NULL,
  `message` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `name`, `email`, `number`, `message`) VALUES
(3, 'Tauhidul', 't@gmail.com', '01422', 'I have an issue'),
(24, 'tav', 'fs@gmail.com', '01422', 'Good services.'),
(27, 'Spray', 'fs@gmail.com', '01422', ' I have done my work'),
(28, 'Tauhidul', 't@gmail.com', '01422', 'Bdjasbfb b,asb,mas b');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `name` varchar(20) NOT NULL,
  `number` varchar(10) NOT NULL,
  `email` varchar(50) NOT NULL,
  `method` varchar(50) NOT NULL,
  `address` varchar(500) NOT NULL,
  `total_products` varchar(1000) NOT NULL,
  `total_price` int(100) NOT NULL,
  `placed_on` date NOT NULL DEFAULT current_timestamp(),
  `payment_status` varchar(20) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `name`, `number`, `email`, `method`, `address`, `total_products`, `total_price`, `placed_on`, `payment_status`) VALUES
(1, 1, 'Tauhidul', '1', 'f@gmail.com', 'credit card', '2, 1, dg, h, h, h, hrr - 120', 'Spray gun (12 x 1) - Paijarin (22 x 2) - ', 56, '2024-04-02', 'completed'),
(2, 1, 'Tauhidul', '1', 'f@gmail.com', 'credit card', '2, 1, dg, h, h, h, hrr - 120', 'Paijarin (22 x 1) - Bravo (110 x 1) - Spray gun (12 x 1) - ', 144, '2024-04-02', 'pending'),
(3, 1, 'Tauhidul', '1', 'f@gmail.com', 'paytm', '2, 1, dg, h, h, h, hrr - 120', 'Spray gun (12 x 1) - Paijarin (22 x 1) - Bravo (110 x 1) - ', 144, '2024-04-20', 'pending'),
(4, 1, 'Tauhidul', '1', 'f@gmail.com', 'credit card', '2, 1, dg, h, h, h, hrr - 120', 'Spray gun (12 x 1) - Paijarin (22 x 1) - ', 34, '2024-04-23', 'pending'),
(5, 1, 'Tauhidul', '1', 'f@gmail.com', 'credit card', '2, 1, dg, h, h, h, hrr - 120', 'Spray gun (12 x 1) - Paijarin (22 x 1) - ', 34, '2024-04-23', 'pending'),
(6, 1, 'Tauhidul', '1', 'f@gmail.com', 'cash on delivery', '2, 1, dg, h, h, h, hrr - 120', 'Spray gun (12 x 1) - ', 12, '2024-04-23', 'pending'),
(7, 1, 'Tauhidul', '1', 'f@gmail.com', 'cash on delivery', '2, 1, dg, h, h, h, hrr - 120', 'Spray gun (12 x 1) - ', 12, '2024-04-23', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `category` varchar(100) NOT NULL,
  `price` int(10) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `category`, `price`, `image`) VALUES
(3, 'Spray gun', 'Farm Machinery', 12, '12.jpg'),
(4, 'Paijarin', 'Seeds', 22, '11.jpg'),
(5, 'Bravo', 'Pesticides', 110, '7.jpg'),
(6, 'Spray', 'Pesticides', 6, '100.jpg'),
(7, 'Alergin', 'Medicines', 120, 'pills.png');

-- --------------------------------------------------------

--
-- Table structure for table `rating`
--

CREATE TABLE `rating` (
  `review_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `rating` varchar(100) NOT NULL,
  `message` varchar(200) NOT NULL,
  `datetime` varchar(100) NOT NULL,
  `email` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rating`
--

INSERT INTO `rating` (`review_id`, `name`, `rating`, `message`, `datetime`, `email`) VALUES
(88, 'Arko', '3', 'ggg', '1713814490', ''),
(89, 'Arko', '4', 'ggg', '1713814538', ''),
(90, 'ada', '0', 'Finally', '1713816019', ''),
(96, 'admin', '0', 'ad a d a ', '1714808915', ''),
(97, 'Tauhidul', '0', 'ad a d a  ad ad ad a ', '1714808946', ''),
(98, 'Ashraf', '0', 'ad a d a  ad ad ad a  d da a ', '1714809005', ''),
(99, 'Arko1', '0', 'ad a d a  ad ad ad a  d da a ', '1714809124', '');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `name`, `email`, `password`) VALUES
(1, 'ArkoSarker', '', '40bd001563085fc35165329ea1ff5c5ecbdbbeef'),
(2, 'arko12', 'arkosarker23@gmail.c', '40bd001563085fc35165329ea1ff5c5ecbdbbeef');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(100) NOT NULL,
  `name` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `number` varchar(10) NOT NULL,
  `password` varchar(50) NOT NULL,
  `address` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `number`, `password`, `address`) VALUES
(1, 'Tauhidul', 'f@gmail.com', '1', '40bd001563085fc35165329ea1ff5c5ecbdbbeef', '2, 1, dg, h, h, h, hrr - 120'),
(2, 'i', 'fs@gmail.com', '2', '40bd001563085fc35165329ea1ff5c5ecbdbbeef', ''),
(3, 'i', 't@gmail.com', '12', '40bd001563085fc35165329ea1ff5c5ecbdbbeef', ''),
(4, 'i', 'sf@gmail.com', '01422', '40bd001563085fc35165329ea1ff5c5ecbdbbeef', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rating`
--
ALTER TABLE `rating`
  ADD PRIMARY KEY (`review_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `rating`
--
ALTER TABLE `rating`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
