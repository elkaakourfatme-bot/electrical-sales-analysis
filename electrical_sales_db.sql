-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 21, 2026 at 03:18 PM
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
-- Database: `electrical_sales.db`
--

-- --------------------------------------------------------

--
-- Stand-in structure for view `avgenergysaving`
-- (See below for the actual view)
--
CREATE TABLE `avgenergysaving` (
`Category` varchar(50)
,`AvgSaving` decimal(14,6)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `avgrevenuebrand`
-- (See below for the actual view)
--
CREATE TABLE `avgrevenuebrand` (
`Brand` varchar(50)
,`AvgRevenue` decimal(14,6)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `brandperformance`
-- (See below for the actual view)
--
CREATE TABLE `brandperformance` (
`Brand` varchar(50)
,`Revenue` decimal(32,2)
,`Profit` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `categoryperformance`
-- (See below for the actual view)
--
CREATE TABLE `categoryperformance` (
`Category` varchar(50)
,`Revenue` decimal(32,2)
,`Profit` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `high energy saving products`
-- (See below for the actual view)
--
CREATE TABLE `high energy saving products` (
`Product` varchar(100)
,`Revenue` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `highprofitproducts`
-- (See below for the actual view)
--
CREATE TABLE `highprofitproducts` (
`Product` varchar(100)
,`Profit` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `profit by brand`
-- (See below for the actual view)
--
CREATE TABLE `profit by brand` (
`Brand` varchar(50)
,`Profit` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `profitbycategory`
-- (See below for the actual view)
--
CREATE TABLE `profitbycategory` (
`Category` varchar(50)
,`Profit` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `profitbyregion`
-- (See below for the actual view)
--
CREATE TABLE `profitbyregion` (
`Region` varchar(50)
,`Profit` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `revenuebybrand`
-- (See below for the actual view)
--
CREATE TABLE `revenuebybrand` (
`Brand` varchar(50)
,`Revenue` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `revenue by category`
-- (See below for the actual view)
--
CREATE TABLE `revenue by category` (
`Category` varchar(50)
,`Revenue` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `revenuebyregion`
-- (See below for the actual view)
--
CREATE TABLE `revenuebyregion` (
`Region` varchar(50)
,`Revenue` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `Sale_ID` int(11) NOT NULL,
  `Date` date DEFAULT NULL,
  `Region` varchar(50) DEFAULT NULL,
  `Category` varchar(50) DEFAULT NULL,
  `Brand` varchar(50) DEFAULT NULL,
  `Product` varchar(100) DEFAULT NULL,
  `Quantity` int(11) DEFAULT NULL,
  `UnitCost` decimal(10,2) DEFAULT NULL,
  `SellingPrice` decimal(10,2) DEFAULT NULL,
  `Revenue` decimal(10,2) DEFAULT NULL,
  `Profit` decimal(10,2) DEFAULT NULL,
  `EnergySavingPercent` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`Sale_ID`, `Date`, `Region`, `Category`, `Brand`, `Product`, `Quantity`, `UnitCost`, `SellingPrice`, `Revenue`, `Profit`, `EnergySavingPercent`) VALUES
(2, '2025-01-05', 'Jeddah', 'VFD', 'ABB', 'ACS580-132kW', 1, 18000.00, 22500.00, 22500.00, 4500.00, 22.00),
(3, '2025-01-08', 'Riyadh', 'Solar Inverter', 'Huawei', 'SUN2000-100KTL', 2, 24000.00, 29500.00, 59000.00, 11000.00, 30.00),
(4, '2025-01-10', 'Dammam', 'LED Lighting', 'Philips', 'LED High Bay 200W', 50, 180.00, 250.00, 12500.00, 3500.00, 60.00),
(5, '2025-01-12', 'Madinah', 'MCCB', 'Schneider Electric', 'Compact NSX250', 10, 850.00, 1100.00, 11000.00, 2500.00, 5.00),
(6, '2025-01-15', 'Jeddah', 'VFD', 'Danfoss', 'FC302-90kW', 2, 14500.00, 18500.00, 37000.00, 8000.00, 20.00);

-- --------------------------------------------------------

--
-- Stand-in structure for view `top3products`
-- (See below for the actual view)
--
CREATE TABLE `top3products` (
`Product` varchar(100)
,`Revenue` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `topbrands`
-- (See below for the actual view)
--
CREATE TABLE `topbrands` (
`Brand` varchar(50)
,`Revenue` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `top products`
-- (See below for the actual view)
--
CREATE TABLE `top products` (
`Product` varchar(100)
,`Revenue` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Structure for view `avgenergysaving`
--
DROP TABLE IF EXISTS `avgenergysaving`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `avgenergysaving`  AS SELECT `sales`.`Category` AS `Category`, avg(`sales`.`EnergySavingPercent`) AS `AvgSaving` FROM `sales` GROUP BY `sales`.`Category` ORDER BY avg(`sales`.`EnergySavingPercent`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `avgrevenuebrand`
--
DROP TABLE IF EXISTS `avgrevenuebrand`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `avgrevenuebrand`  AS SELECT `sales`.`Brand` AS `Brand`, avg(`sales`.`Revenue`) AS `AvgRevenue` FROM `sales` GROUP BY `sales`.`Brand` ;

-- --------------------------------------------------------

--
-- Structure for view `brandperformance`
--
DROP TABLE IF EXISTS `brandperformance`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `brandperformance`  AS SELECT `sales`.`Brand` AS `Brand`, sum(`sales`.`Revenue`) AS `Revenue`, sum(`sales`.`Profit`) AS `Profit` FROM `sales` GROUP BY `sales`.`Brand` ;

-- --------------------------------------------------------

--
-- Structure for view `categoryperformance`
--
DROP TABLE IF EXISTS `categoryperformance`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `categoryperformance`  AS SELECT `sales`.`Category` AS `Category`, sum(`sales`.`Revenue`) AS `Revenue`, sum(`sales`.`Profit`) AS `Profit` FROM `sales` GROUP BY `sales`.`Category` ;

-- --------------------------------------------------------

--
-- Structure for view `high energy saving products`
--
DROP TABLE IF EXISTS `high energy saving products`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `high energy saving products`  AS SELECT `sales`.`Product` AS `Product`, sum(`sales`.`Revenue`) AS `Revenue` FROM `sales` GROUP BY `sales`.`Product` ORDER BY sum(`sales`.`Revenue`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `highprofitproducts`
--
DROP TABLE IF EXISTS `highprofitproducts`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `highprofitproducts`  AS SELECT `sales`.`Product` AS `Product`, `sales`.`Profit` AS `Profit` FROM `sales` WHERE `sales`.`Profit` > 5000 ;

-- --------------------------------------------------------

--
-- Structure for view `profit by brand`
--
DROP TABLE IF EXISTS `profit by brand`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `profit by brand`  AS SELECT `sales`.`Brand` AS `Brand`, sum(`sales`.`Profit`) AS `Profit` FROM `sales` GROUP BY `sales`.`Brand` ORDER BY sum(`sales`.`Profit`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `profitbycategory`
--
DROP TABLE IF EXISTS `profitbycategory`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `profitbycategory`  AS SELECT `sales`.`Category` AS `Category`, sum(`sales`.`Profit`) AS `Profit` FROM `sales` GROUP BY `sales`.`Category` ;

-- --------------------------------------------------------

--
-- Structure for view `profitbyregion`
--
DROP TABLE IF EXISTS `profitbyregion`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `profitbyregion`  AS SELECT `sales`.`Region` AS `Region`, sum(`sales`.`Profit`) AS `Profit` FROM `sales` GROUP BY `sales`.`Region` ;

-- --------------------------------------------------------

--
-- Structure for view `revenuebybrand`
--
DROP TABLE IF EXISTS `revenuebybrand`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `revenuebybrand`  AS SELECT `sales`.`Brand` AS `Brand`, sum(`sales`.`Revenue`) AS `Revenue` FROM `sales` GROUP BY `sales`.`Brand` ORDER BY sum(`sales`.`Revenue`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `revenue by category`
--
DROP TABLE IF EXISTS `revenue by category`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `revenue by category`  AS SELECT `sales`.`Category` AS `Category`, sum(`sales`.`Revenue`) AS `Revenue` FROM `sales` GROUP BY `sales`.`Category` ORDER BY sum(`sales`.`Revenue`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `revenuebyregion`
--
DROP TABLE IF EXISTS `revenuebyregion`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `revenuebyregion`  AS SELECT `sales`.`Region` AS `Region`, sum(`sales`.`Revenue`) AS `Revenue` FROM `sales` GROUP BY `sales`.`Region` ORDER BY sum(`sales`.`Revenue`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `top3products`
--
DROP TABLE IF EXISTS `top3products`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `top3products`  AS SELECT `sales`.`Product` AS `Product`, sum(`sales`.`Revenue`) AS `Revenue` FROM `sales` GROUP BY `sales`.`Product` ORDER BY sum(`sales`.`Revenue`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `topbrands`
--
DROP TABLE IF EXISTS `topbrands`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `topbrands`  AS SELECT `sales`.`Brand` AS `Brand`, sum(`sales`.`Revenue`) AS `Revenue` FROM `sales` GROUP BY `sales`.`Brand` ORDER BY sum(`sales`.`Revenue`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `top products`
--
DROP TABLE IF EXISTS `top products`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `top products`  AS SELECT `sales`.`Product` AS `Product`, sum(`sales`.`Revenue`) AS `Revenue` FROM `sales` GROUP BY `sales`.`Product` ORDER BY sum(`sales`.`Revenue`) DESC ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`Sale_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `Sale_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
