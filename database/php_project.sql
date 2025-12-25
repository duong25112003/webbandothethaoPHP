-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th6 23, 2025 lúc 10:03 AM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `php_project`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `admins`
--

CREATE TABLE `admins` (
  `admin_id` int(11) NOT NULL,
  `admin_name` varchar(108) NOT NULL,
  `admin_email` varchar(100) NOT NULL,
  `admin_password` varchar(100) NOT NULL,
  `reset_code` varchar(255) DEFAULT NULL,
  `reset_expiry` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `admins`
--

INSERT INTO `admins` (`admin_id`, `admin_name`, `admin_email`, `admin_password`, `reset_code`, `reset_expiry`) VALUES
(1, 'Admin', 'admin@gmail.com', 'admin\r\n', NULL, NULL),
(2, 'Huân', 'huan@gmail.com', '$2y$10$XaiQQaWr13ZnQEdbaxF6b.iDDq7jgcEacH0/M65XiQKPETl4fcUKm', 'cc267fc89f09d7e5cb2e4d4b29963de3', '2024-11-22 15:57:51'),
(4, ' Trinh', 'trinh@gmail.com', '$2y$10$C5NzoOsAvdeiJIWkjcnmBOHQkNJJ3BFIEcDRbOS0Z4b4eftNZrKvW', NULL, NULL),
(5, 'Huân', 'nguyenlehuan@gmail.com', '$2y$10$56KH3HNzYf70IPEt7gy0TO8BbSoECPwuk35ATiIrMFg/1h3WEpEVC', NULL, NULL),
(6, 'Admin', 'shop1@gmail.com', '$2y$10$GL90VTQ/xJpz3Z9qPJwf9u32kvtmwPq9tkfvpiBLZuUqy4IxZUoFC', NULL, NULL),
(7, 'Huân', 'nguyenlehuan0814745869@gmail.com', '$2y$10$PQvrAzfxMzn/9DnxD7mbVOHdBtrXHQZ2Ikrj4RwLW/Y8expFqbTVW', '43ba1e9ce5c891672807a75f992f2aee', '2024-11-22 16:00:55');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `category`
--

INSERT INTO `category` (`category_id`, `category_name`) VALUES
(1, 'TOPS'),
(3, 'SHOES'),
(4, 'ACCESSORIES'),
(6, 'TOPS/T-SHIRTS'),
(7, 'TOPS/POLOS'),
(8, 'TOPS/JERSEYS'),
(9, 'TOPS/SWEATSHIRTS & HOODIES'),
(10, 'TOPS/OUTERWEARS'),
(11, 'BOTTOMS'),
(12, 'BOTTOMS/PANTS'),
(13, 'BOTTOMS/SHORTS'),
(14, 'SHOES/SOCCER'),
(20, 'SHOES/RUNNING');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `order_cost` decimal(10,2) NOT NULL,
  `order_status` varchar(20) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `user_phone` varchar(20) NOT NULL,
  `user_address` varchar(255) NOT NULL,
  `order_date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`order_id`, `order_cost`, `order_status`, `user_id`, `user_phone`, `user_address`, `order_date`) VALUES
(90, 1170.00, 'Pending', 2, '0123456789', '1a', '2024-11-25 14:28:43'),
(91, 390.00, 'Pending', 2, '0123456789', '1a', '2024-11-25 14:32:31');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_items`
--

CREATE TABLE `order_items` (
  `item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_price` decimal(10,2) NOT NULL,
  `product_image` varchar(255) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_date` datetime NOT NULL DEFAULT current_timestamp(),
  `product_quantity` int(11) NOT NULL,
  `product_size` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `category_id` int(11) NOT NULL,
  `status_products_id` int(11) NOT NULL,
  `product_description` text DEFAULT NULL,
  `product_image` varchar(255) NOT NULL,
  `product_image2` varchar(255) DEFAULT NULL,
  `product_image3` varchar(255) DEFAULT NULL,
  `product_image4` varchar(255) DEFAULT NULL,
  `product_price` varchar(50) DEFAULT NULL,
  `product_price_discount` varchar(50) DEFAULT NULL,
  `product_color` varchar(108) DEFAULT NULL,
  `quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `category_id`, `status_products_id`, `product_description`, `product_image`, `product_image2`, `product_image3`, `product_image4`, `product_price`, `product_price_discount`, `product_color`, `quantity`) VALUES
(76, 'Áo thi  đấu Real Madrid 2025', 8, 2, 'Áo Thi Đấu Real Madrid 2025 Chính Hãng, Đẳng Cấp Hoàng Gia Mang phong cách hoàng gia và tinh thần thi đấu đỉnh cao, Áo thi đấu Real Madrid 2025 là lựa chọn hoàn hảo cho các tín đồ bóng đá và fan chân chính của "Kền kền trắng". Mẫu áo mùa giải 2025 được thiết kế với sự kết hợp hài hòa giữa truyền thống và hiện đại, thể hiện rõ nét bản sắc của câu lạc bộ vĩ đại nhất thế kỷ 20.', 'ao_thidau_REAL20251.png', 'ao_thidau_REAL20252.png', 'ao_thidau_REAL20253.png', 'ao_thidau_REAL20254.png', '3000000', '0', '', 100),
(77, 'Áo thi đấu Arsenal FC 2025', 8, 2, 'Áo thi đấu Arsenal 2025 là phiên bản mới nhất của CLB Arsenal trong mùa giải mới. Áo được thiết kế theo phong cách hiện đại nhưng vẫn giữ được nét truyền thống của Pháo thủ Bắc London. Chất liệu vải thể thao công nghệ mới giúp người mặc cảm thấy thoáng mát và thoải mái trong mọi hoạt động', 'ao_thidau_ARS1.png', 'ao_thidau_ARS2.png', 'ao_thidau_ARS3.png', 'ao_thidau_ARS4.png', '3000000', '0', '', 1),
(78, 'Áo thi đấu Chelsea FC 2025', 8, 1, 'Áo thi đấu Chelsea 2025 là mẫu áo mới nhất của The Blues trong mùa giải năm nay, mang đậm phong cách hiện đại kết hợp với bản sắc truyền thống của đội bóng thành London. Thiết kế nổi bật với gam màu xanh biểu tượng, đường nét sắc sảo và chất liệu cao cấp mang lại cảm giác thoải mái tối đa cho người mặc.', 'ao_thidau_CHE1.png', 'ao_thidau_CHE2.png', 'ao_thidau_CHE3.png', 'ao_thidau_CHE4.png', '2399000', '0', '', 130),
(79, 'Áo thi đấu đội tuyển Brazil 2024', 8, 5, 'Áo thi đấu Brazil 2024 mang đậm tinh thần Samba sôi động cùng phong cách thi đấu rực lửa của đội bóng giàu thành tích nhất thế giới. Thiết kế mới cho mùa giải 2024 vừa giữ nét đặc trưng truyền thống với màu vàng rực rỡ, vừa được nâng cấp với những chi tiết hiện đại giúp người mặc nổi bật cả trên sân cỏ lẫn đời thường.', 'ao_thidau_BZ1.png', 'ao_thidau_BZ2.png', 'ao_thidau_BZ3.png', 'ao_thidau_BZ4.png', '2399000', '0', '', 10),
(80, 'Áo thi đấu đội tuyển Pháp 2024', 8, 6, 'Áo thi đấu đội tuyển Pháp 2024 là sự kết hợp hoàn hảo giữa vẻ đẹp thanh lịch của nước Pháp và tinh thần thi đấu mạnh mẽ trên sân cỏ. Thiết kế mới nhất mang phong cách tối giản nhưng không kém phần sang trọng, với màu xanh lam chủ đạo cùng các chi tiết tinh tế làm nổi bật đẳng cấp của nhà vô địch thế giới', 'ao_thidau_PHAP1.png', 'ao_thidau_PHAP2.png', 'ao_thidau_PHAP3.png', 'ao_thidau_PHAP4.png', '2399000', '0', '', 0),
(81, 'Áo thi đấu Liverpool FC 2024', 8, 2, 'Áo thi đấu Liverpool sân khách 2024 màu đen mang phong cách mạnh mẽ và hiện đại, thể hiện cá tính của đội bóng vùng Merseyside khi thi đấu xa nhà. Thiết kế với gam màu đen huyền bí cùng các chi tiết sắc sảo giúp người mặc nổi bật cả trong thể thao lẫn thời trang thường ngày.', 'ao_thidau_LIVER1.png', 'ao_thidau_LIVER2.png', 'ao_thidau_LIVER3.png', 'ao_thidau_LIVER4.png', '2399000', '0', '', 13),
(82, 'Áo thi đấu Manchester United 2025', 8, 1, 'Áo thi đấu Manchester United 2025 là biểu tượng mới cho tinh thần chiến đấu không khoan nhượng và niềm tự hào của Quỷ đỏ thành Manchester. Mẫu áo mùa giải mới mang đến thiết kế hiện đại, mạnh mẽ nhưng vẫn giữ nguyên bản sắc truyền thống với gam màu đỏ đặc trưng cùng các chi tiết sắc sảo', 'ao_thidau_MAN1.png', 'ao_thidau_MAN2.png', 'ao_thidau_MAN3.png', 'ao_thidau_MAN4.png', '2200000', '0', '', 100),
(83, 'Áo thi đấu Newcastle United FC 2025', 8, 2, 'Áo thi đấu Newcastle United 2025 là biểu tượng của tinh thần thi đấu quả cảm và niềm tự hào của Chích chòe vùng Đông Bắc nước Anh. Mẫu áo mới mang phong cách cổ điển pha lẫn hiện đại với họa tiết sọc đen trắng đặc trưng, được thiết kế tỉ mỉ cùng chất liệu thể thao cao cấp.', 'ao_thidau_NEW1.png', 'ao_thidau_NEW2.png', 'ao_thidau_NEW3.png', 'ao_thidau_NEW4.png', '2200000', '0', '', 100),
(84, 'Áo thi đấu Paris Saint-Germain 2025', 8, 2, 'Áo thi đấu PSG 2025 là sự kết hợp hoàn hảo giữa phong cách thời trang Paris và tinh thần thi đấu đỉnh cao của một trong những câu lạc bộ hàng đầu châu Âu. Thiết kế mùa giải mới mang đến diện mạo mạnh mẽ, sang trọng với màu sắc đặc trưng cùng chất liệu thể thao hiện đại.', 'ao_thidau_PSG1.png', 'ao_thidau_PSG2.png', 'ao_thidau_PSG3.png', 'ao_thidau_PSG4.png', '2399000', '0', '', 130),
(85, 'Áo thi đấu Tottenham Hotspur 2025', 8, 2, 'Áo thi đấu Tottenham Hotspur 2025 là sự kết hợp giữa tinh thần thi đấu bền bỉ và phong cách thiết kế tinh tế đặc trưng của Gà trống thành London. Mẫu áo mới nhất được ra mắt cho mùa giải 2025 mang phong cách hiện đại, gọn gàng, giúp người mặc nổi bật cả trên sân cỏ lẫn ngoài đời thường.', 'ao_thidau_TOT1.png', 'ao_thidau_TOT2.png', 'ao_thidau_TOT3.png', 'ao_thidau_TOT4.png', '2399000', '0', '', 1313),
(86, 'Áo khoác chạy bộ Adizero Essentials (Adidas)', 10, 2, 'Áo khoác chạy bộ Adizero Essentials của Adidas là lựa chọn lý tưởng dành cho những người yêu thích thể thao và chạy bộ hàng ngày. Với thiết kế nhẹ, linh hoạt và phong cách năng động, chiếc áo mang đến sự thoải mái tối đa khi vận động ở mọi điều kiện thời tiết.', 'ao_khoac_adizero1.png', 'ao_khoac_adizero2.png', 'ao_khoac_adizero3.png', 'ao_khoac_adizero4.png', '1800000', '0', '', 130),
(87, 'Áo khoác chạy bộ Adizero Essentials (Adidas)', 10, 1, 'Áo khoác chạy bộ Adizero Essentials của Adidas là lựa chọn lý tưởng dành cho những người yêu thích thể thao và chạy bộ hàng ngày. Với thiết kế nhẹ, linh hoạt và phong cách năng động, chiếc áo mang đến sự thoải mái tối đa khi vận động ở mọi điều kiện thời tiết.', 'ao_khoac_adizero1.png', 'ao_khoac_adizero2.png', 'ao_khoac_adizero3.png', 'ao_khoac_adizero4.png', '1800000', '0', '', 1313),
(88, 'Áo khoác chạy bộ Dri-FIT dành cho nữ Nike', 10, 2, 'Áo khoác chạy bộ Dri-FIT dành cho nữ của Nike là lựa chọn hoàn hảo cho những cô nàng yêu thích vận động và theo đuổi lối sống năng động. Thiết kế trẻ trung, ôm dáng cùng công nghệ Dri-FIT hiện đại giúp giữ cho cơ thể luôn khô ráo và thoải mái trong suốt quá trình tập luyện.', 'ao_khoac_DRIFIT1.png', 'ao_khoac_DRIFIT2.png', 'ao_khoac_DRIFIT3.png', 'ao_khoac_DRIFIT4.png', '2759000', '0', '', 1313),
(90, 'Áo khoác nhẹ chạy bộ cho nam RUN (Puma) ', 10, 2, 'Áo khoác nhẹ chạy bộ RUN của Puma dành cho nam là sản phẩm lý tưởng cho những buổi tập luyện ngoài trời. Với thiết kế năng động, gọn nhẹ và chất liệu thoáng khí, chiếc áo này không chỉ hỗ trợ hiệu suất chạy bộ mà còn mang lại phong cách thể thao hiện đại.', 'ao_khoac_PUMA1.png', 'ao_khoac_PUMA2.png', 'ao_khoac_PUMA3.png', 'ao_khoac_PUMA4.png', '1939000', '2000000', '', 1313),
(89, 'Áo khoác Coaches nữ Nike_2759000', 10, 2, 'Áo khoác Coaches nữ Nike mang phong cách cổ điển kết hợp cùng thiết kế hiện đại, tạo nên sự thanh lịch và năng động cho người mặc. Đây là lựa chọn hoàn hảo cho những cô nàng yêu thích thời trang thể thao, vừa phù hợp trong tập luyện vừa dễ phối đồ trong cuộc sống hàng ngày.', 'ao_khoac_COASCHES1.png', 'ao_khoac_COASCHES2.png', 'ao_khoac_COASCHES3.png', 'ao_khoac_COASCHES4.png', '193000', '1940000', '', 130),
(91, 'Áo khoác Nike Windrunner', 10, 5, 'Áo khoác Nike Windrunner là biểu tượng thời trang thể thao kinh điển của thương hiệu Nike. Ra đời từ cuối những năm 1970, mẫu áo này luôn được ưa chuộng nhờ thiết kế chữ V đặc trưng, chất liệu nhẹ và khả năng chống gió hiệu quả. Phiên bản hiện đại vẫn giữ nguyên tinh thần thể thao năng động nhưng được cải tiến với công nghệ vải tiên tiến và kiểu dáng thời thượng hơn.', 'ao_khoac_WINDRUNNER1.png', 'ao_khoac_WINDRUNNER2.png', 'ao_khoac_WINDRUNNER3.png', 'ao_khoac_WINDRUNNER4.png', '2649000', '0', '', 13),
(92, 'Áo khoác Own the Run (Adidas)', 10, 6, 'Áo khoác Own the Run của Adidas là mẫu áo thể thao lý tưởng dành cho người yêu thích chạy bộ và các hoạt động ngoài trời. Thiết kế gọn nhẹ, linh hoạt cùng công nghệ vải tiên tiến giúp người mặc luôn cảm thấy khô ráo và thoải mái trong suốt quá trình vận động, ngay cả khi thời tiết thay đổi.', 'ao_khoac_OWN1.png', 'ao_khoac_OWN2.png', 'ao_khoac_OWN3.png', 'ao_khoac_OWN4.png', '1800000', '0', '', 0),
(93, 'Áo khoác racer dáng rộng ARCHIVE SEASONAL Unisex Puma', 10, 1, 'Áo khoác racer dáng rộng ARCHIVE SEASONAL Unisex của Puma là sự kết hợp giữa phong cách thể thao cổ điển và thời trang đường phố hiện đại. Với thiết kế rộng rãi, cá tính cùng chất liệu cao cấp, đây là lựa chọn lý tưởng cho cả nam và nữ muốn thể hiện gu thẩm mỹ trẻ trung, năng động.', 'ao_khoac_ARCHIVE1.png', 'ao_khoac_ARCHIVE2.png', 'ao_khoac_ARCHIVE3.png', 'ao_khoac_ARCHIVE4.png', '2100000', '2500000', '', 8),
(94, 'Áo hoodie  French Terry', 9, 2, 'Áo hoodie French Terry là mẫu áo khoác chui đầu được yêu thích nhờ sự kết hợp hoàn hảo giữa sự thoải mái và phong cách. Chất liệu vải French Terry mềm mại, nhẹ và thoáng khí mang lại cảm giác dễ chịu suốt cả ngày, phù hợp cho cả vận động nhẹ lẫn mặc thường ngày', 'ao_hd_french terry1.png', 'ao_hd_french terry2.png', 'ao_hd_french terry3.png', 'ao_hd_french terry4.png', '2299000', '0', '', 130),
(95, 'Áo hoodie bóng rổ Sabrina', 9, 2, 'Áo hoodie bóng rổ Sabrina là mẫu áo thời trang thể thao lấy cảm hứng từ phong cách thi đấu cá tính của nữ vận động viên bóng rổ nổi tiếng Sabrina Ionescu. Với thiết kế trẻ trung, form dáng hiện đại và chất liệu ấm áp, chiếc áo này là lựa chọn lý tưởng cho các tín đồ bóng rổ và thời trang đường phố.', 'ao_hd_sabrina1.png', 'ao_hd_sabrina2.png', 'ao_hd_sabrina3.png', 'ao_hd_sabrina4.png', '1839000', '0', '', 13),
(96, 'Áo hoodie Jordan Brooklynz', 9, 6, 'Áo hoodie Jordan Brooklyn là sự kết hợp hoàn hảo giữa phong cách bóng rổ đặc trưng của thương hiệu Jordan và sự thoải mái trong trang phục hàng ngày. Với thiết kế tối giản nhưng đầy cá tính, chất liệu dày dặn và logo Jumpman nổi bật, mẫu hoodie này phù hợp cho cả luyện tập, dạo phố hay phối đồ thời trang đường phố.', 'ao_hd_JORRDAN1.png', 'ao_hd_JORRDAN2.png', 'ao_hd_JORRDAN3.png', 'ao_hd_JORRDAN4.png', '1629000', '0', '', 0),
(97, 'Áo nỉ  Nike Club Fleece', 9, 2, 'Áo nỉ Nike Club Fleece là một trong những dòng sản phẩm kinh điển và bán chạy nhất của Nike, nổi bật với thiết kế tối giản, dễ mặc cùng chất liệu nỉ ấm áp, mềm mại. Đây là lựa chọn lý tưởng cho những ngày se lạnh, khi cần sự thoải mái nhưng vẫn giữ được phong cách thể thao năng động.', 'ao_ni_CLUB1.png', 'ao_ni_CLUB2.png', 'ao_ni_CLUB3.png', 'ao_ni_CLUB4.png', '1579000', '0', '', 13),
(98, 'Áo nỉ CNY Crew', 7, 6, 'Áo nỉ CNY Crew là mẫu áo giới hạn được ra mắt nhân dịp Tết Nguyên Đán, mang đậm dấu ấn văn hóa phương Đông kết hợp cùng phong cách thể thao hiện đại. Thiết kế đặc biệt với các chi tiết lấy cảm hứng từ năm âm lịch, cùng chất liệu nỉ dày dặn, mềm mại, giúp người mặc vừa ấm áp vừa nổi bật trong dịp lễ hội.', 'ao_ni_CREW1.png', 'ao_ni_CREW2.png', 'ao_ni_CREW3.png', 'ao_ni_CREW4.png', '1785000', '0', '', 0),
(99, 'Áo nỉ cổ tròn 3 sọc', 7, 2, 'Áo nỉ cổ tròn 3 sọc Adidas là biểu tượng của phong cách thể thao cổ điển kết hợp cùng sự thoải mái trong trang phục thường ngày. Thiết kế nổi bật với ba sọc đặc trưng chạy dọc tay áo, cùng logo Adidas tinh tế, mang lại diện mạo năng động và thời trang cho người mặc.', 'ao_ni_3soc1.png', 'ao_ni_3soc2.png', 'ao_ni_3soc3.png', 'ao_ni_3soc4.png', '999000', '0', '', 90),
(100, 'Áo nỉ của đội Collegiate Graphics Crew', 9, 2, 'Áo nỉ Collegiate Graphics Crew là mẫu áo lấy cảm hứng từ các trường đại học danh tiếng của Mỹ, kết hợp giữa tinh thần thể thao học đường và phong cách thời trang đường phố hiện đại. Với thiết kế cổ tròn, logo đội hoặc trường in lớn phía trước, chiếc áo này mang đến vẻ ngoài cá tính, trẻ trung và đầy năng lượng.', 'ao_ni_COLL1.png', 'ao_ni_COLL2.png', 'ao_ni_COLL3.png', 'ao_ni_COLL4.png', '1390000', '0', '', 13),
(101, 'Áo nỉ Dri-FIT Fleece', 9, 1, 'Áo nỉ Dri-FIT Fleece là sự kết hợp hoàn hảo giữa chất liệu giữ ấm và công nghệ thấm hút mồ hôi đặc trưng của Nike, mang đến sự thoải mái tối đa trong mọi điều kiện thời tiết. Thiết kế thể thao hiện đại cùng khả năng vận động linh hoạt khiến mẫu áo này trở thành lựa chọn lý tưởng cho cả luyện tập và mặc hàng ngày.', 'ao_ni_FLE1.png', 'ao_ni_FLE2.png', 'ao_ni_FLE3.png', 'ao_ni_FLE4.png', '1579000', '1979000', '', 50),
(102, 'Áo polo nam BMW M Motorsport', 7, 1, 'Áo polo nam BMW M Motorsport là sự kết hợp tinh tế giữa phong cách thể thao mạnh mẽ và tinh thần xe đua tốc độ của thương hiệu BMW. Thiết kế lịch lãm, hiện đại cùng chất liệu cao cấp mang lại sự thoải mái tối đa cho người mặc, phù hợp cho cả di chuyển hàng ngày lẫn các sự kiện thể thao và giải trí.', 'ao_polo_BMW1.png', 'ao_polo_BMW2.png', 'ao_polo_BMW3.png', 'ao_polo_BMW4.png', '1300000', '0', '', 13),
(103, 'Áo Polo Nike Golf Dri-FIT', 7, 5, 'Áo polo Nike Golf Dri-FIT là lựa chọn lý tưởng cho những người yêu thích môn thể thao quý tộc và mong muốn sự kết hợp giữa hiệu suất và phong cách. Với thiết kế sang trọng, chất liệu cao cấp và công nghệ Dri-FIT độc quyền, chiếc áo giúp người mặc luôn khô thoáng và thoải mái suốt vòng golf hay cả ngày dài làm việc', 'ao_polo_GOLF1.png', 'ao_polo_GOLF2.png', 'ao_polo_GOLF3.png', 'ao_polo_GOLF4.png', '1529000', '0', '', 80),
(104, 'Áo Polo Nike tay ngắn nam', 7, 2, 'Áo polo Nike tay ngắn nam mang đến sự kết hợp hoàn hảo giữa phong cách thể thao hiện đại và sự thoải mái trong từng chuyển động. Với thiết kế cổ điển nhưng không kém phần năng động, chất liệu cao cấp cùng form dáng gọn gàng, mẫu áo này phù hợp trong nhiều hoàn cảnh như đi làm, đi chơi hay luyện tập thể thao nhẹ nhàng.', 'ao_polo_NIKE1.png', 'ao_polo_NIKE2.png', 'ao_polo_NIKE3.png', 'ao_polo_NIKE4.png', '1279000', '0', '', 13),
(105, 'Áo thun Polo họa tiết Climacool của Club Tennis ', 7, 1, 'Áo thun polo họa tiết Climacool của Club Tennis là mẫu áo thể thao cao cấp dành cho các vận động viên hoặc người yêu thích tennis. Thiết kế hiện đại kết hợp cùng công nghệ làm mát Climacool giúp áo luôn khô thoáng và dễ chịu trong suốt quá trình vận động. Họa tiết nổi bật mang đậm tinh thần thể thao nhưng vẫn thời trang, giúp bạn tự tin cả trên sân đấu lẫn ngoài đời thường.', 'ao_polo_TENNIS1.png', 'ao_polo_TENNIS2.png', 'ao_polo_TENNIS3.png', 'ao_polo_TENNIS4.png', '1250000', '0', '', 60),
(106, 'Áo thun Polo Tennis Climacool FreeLift', 7, 5, 'Áo thun polo Tennis Climacool FreeLift là mẫu áo chuyên dụng dành cho người chơi tennis, được thiết kế để tối ưu hóa chuyển động và thoáng khí. Với công nghệ Climacool làm mát kết hợp thiết kế FreeLift giúp cử động tay linh hoạt hơn khi đánh bóng, mẫu áo này là sự lựa chọn hoàn hảo cho các vận động viên hoặc người chơi thể thao ở mọi trình độ.', 'ao_polo_FREELIFT1.png', 'ao_polo_FREELIFT2.png', 'ao_polo_FREELIFT3.png', 'ao_polo_FREELIFT4.png', '1700000', '0', '', 40),
(107, 'Áo thun Polo Trefoilo Essentials', 7, 1, 'Áo thun polo Trefoil Essentials là mẫu áo cổ điển đến từ dòng sản phẩm biểu tượng của Adidas – Trefoil Essentials. Thiết kế đơn giản, tinh tế với logo ba lá đặc trưng cùng chất liệu cotton cao cấp mang lại cảm giác thoải mái, thời trang và dễ mặc trong mọi hoàn cảnh.', 'ao_polo_ESSENTIALS1.png', 'ao_polo_ESSENTIALS2.png', 'ao_polo_ESSENTIALS3.png', 'ao_polo_ESSENTIALS4.png', '1000000', '0', '', 90),
(108, 'Quần dệt ZNE', 12, 1, 'Quần dệt ZNE là sản phẩm nổi bật trong bộ sưu tập Adidas Z.N.E., được thiết kế dành riêng cho những vận động viên và người yêu thể thao cần sự tập trung cao độ và cảm giác thoải mái tối đa trước và sau khi thi đấu. Chất liệu dệt cao cấp, co giãn tốt và thiết kế tinh giản mang đến sự linh hoạt, phong cách và hiệu suất vượt trội.', 'quan_dai_ZNE1.png', 'quan_dai_ZNE2.png', 'quan_dai_ZNE3.png', 'quan_dai_ZNE4.png', '1200000', '0', '', 90),
(109, 'Quần dệt NIKE Dri-FIT', 12, 1, 'Quần dệt Nike Dri-FIT là mẫu quần thể thao hiệu suất cao được thiết kế để tối ưu sự thoải mái, linh hoạt và thoáng khí trong mọi hoạt động. Sử dụng chất liệu dệt co giãn kết hợp công nghệ Dri-FIT độc quyền, mẫu quần này phù hợp cho cả luyện tập cường độ cao lẫn mặc thường ngày theo phong cách thể thao hiện đại.', 'quan_dai_DRIFIT1.png', 'quan_dai_DRIFIT2.png', 'quan_dai_DRIFIT3.png', 'quan_dai_DRIFIT4.png', '1379000', '0', '', 80),
(110, 'Quần Nam Jordan Chicago', 12, 6, 'Quần nam Jordan Chicago là mẫu quần mang đậm dấu ấn bóng rổ cổ điển kết hợp cùng phong cách đường phố hiện đại. Lấy cảm hứng từ di sản của đội bóng rổ Chicago và huyền thoại Michael Jordan, chiếc quần này nổi bật với thiết kế mạnh mẽ, cá tính cùng chất liệu cao cấp, phù hợp cho cả vận động lẫn thời trang thường ngày.', 'quan_dai_JORDAN1.png', 'quan_dai_JORDAN2.png', 'quan_dai_JORDAN3.png', 'quan_dai_JORDAN4.png', '2500000', '0', '', 0),
(111, 'Quần Run It TKO', 12, 1, 'Quần Run It TKO là mẫu quần chạy bộ hiệu suất cao của Adidas, được thiết kế để hỗ trợ tối đa trong quá trình luyện tập với khả năng co giãn linh hoạt, thoáng khí và nhẹ nhàng. Dòng TKO (Total Knock Out) mang phong cách mạnh mẽ, cá tính và phù hợp với những người yêu thích vận động ngoài trời cũng như thể thao cường độ cao.', 'quan_dai_TK01.png', 'quan_dai_TK02.png', 'quan_dai_TK03.png', 'quan_dai_TK04.png', '999000', '0', '', 70),
(112, 'Quần thể thao nam dáng rộng có họa tiết ROAD TO UNITY', 12, 2, 'Quần thể thao nam dáng rộng Road to Unity là sự kết hợp giữa phong cách thể thao hiện đại và thông điệp đoàn kết, đa văn hóa mà Adidas muốn truyền tải. Với họa tiết nổi bật, thiết kế rộng rãi thoải mái và chất liệu cao cấp, chiếc quần này mang đến vẻ ngoài cá tính, năng động và đầy ý nghĩa', 'quan_dai_hoatietPUMA1.png', 'quan_dai_hoatietPUMA2.png', 'quan_dai_hoatietPUMA3.png', 'quan_dai_hoatietPUMA4.png', '1200000', '0', '', 60),
(113, 'Quần thể thao Teamgeist Adicolor', 12, 2, 'Quần thể thao Teamgeist Adicolor là sự kết hợp giữa di sản bóng đá cổ điển và phong cách thời trang hiện đại của dòng Adicolor. Lấy cảm hứng từ thiết kế Teamgeist – biểu tượng của tinh thần đồng đội và các kỳ World Cup huyền thoại, mẫu quần này mang lại cảm giác năng động, thoải mái và đầy cá tính trong từng chi tiết.', 'quan_dai_ADICOLOR1.png', 'quan_dai_ADICOLOR2.png', 'quan_dai_ADICOLOR3.png', 'quan_dai_ADICOLOR4.png', '1700000', '0', '', 80),
(114, 'Quần vải NIKE French Terry', 12, 2, 'Quần vải Nike French Terry là mẫu quần thể thao lý tưởng cho những ai yêu thích sự mềm mại, thoải mái và phong cách năng động trong sinh hoạt hàng ngày. Chất liệu vải French Terry đặc trưng với lớp mặt ngoài mịn và mặt trong dạng vòng lông nhỏ giúp thấm hút tốt và giữ nhiệt vừa đủ, thích hợp cho cả mùa thu và mùa xuân.', 'quan_dai_TERRY1.png', 'quan_dai_TERRY2.png', 'quan_dai_TERRY3.png', 'quan_dai_TERRY4.png', '1800000', '0', '', 90),
(115, 'Quần bó chạy bộ Dri-FIT Brief-Lined', 13, 2, 'Quần bó chạy bộ Dri-FIT Brief-Lined là mẫu quần chuyên dụng dành cho các vận động viên chạy bộ và những người yêu thể thao. Thiết kế ôm sát giúp hỗ trợ cơ bắp, giảm ma sát, trong khi lớp lót brief bên trong tăng thêm độ che chắn và thoải mái. Công nghệ Dri-FIT độc quyền của Nike giúp thấm hút mồ hôi nhanh chóng, giữ cho cơ thể luôn khô thoáng.', 'quan_ngan_LINED1.png', 'quan_ngan_LINED2.png', 'quan_ngan_LINED3.png', 'quan_ngan_LINED4.png', '1019000', '0', '', 45),
(116, 'Quần PUMA short phối Unisex', 13, 2, 'Quần Puma short phối Unisex là mẫu quần thể thao ngắn mang phong cách năng động, cá tính và dễ phối đồ cho cả nam và nữ. Thiết kế phối màu hoặc phối chất liệu tinh tế giúp tạo điểm nhấn nổi bật, đồng thời giữ được sự thoải mái và linh hoạt trong mọi hoạt động thường ngày hay thể thao nhẹ.', 'quan_ngan_PUMA1.png', 'quan_ngan_PUMA2.png', 'quan_ngan_PUMA3.png', 'quan_ngan_PUMA4.png', '1365000', '0', '', 50),
(117, 'Quần PUMA short tập luyện nam Blaster 7', 13, 5, 'Quần short tập luyện nam Puma Blaster 7 là lựa chọn lý tưởng cho những buổi tập luyện cường độ cao, mang đến sự thoải mái, linh hoạt và phong cách thể thao hiện đại. Với độ dài tiêu chuẩn 7 inch (khoảng 18 cm), mẫu quần này giúp tăng cường sự vận động mà vẫn giữ được độ che phủ vừa phải, phù hợp cho cả gym, chạy bộ hay tập chức năng.', 'quan_ngan_BLASTER1.png', 'quan_ngan_BLASTER2.png', 'quan_ngan_BLASTER3.png', 'quan_ngan_BLASTER4.png', '499000', '0', '', 80),
(118, 'Quần short Chelsea 3 sọc', 13, 6, 'Quần short Chelsea 3 sọc là mẫu quần thể thao mang đậm phong cách bóng đá cổ điển, lấy cảm hứng từ câu lạc bộ Chelsea kết hợp cùng biểu tượng 3 sọc đặc trưng của Adidas. Thiết kế gọn gàng, chất liệu thoáng mát và logo nổi bật giúp người mặc tự tin trên sân cỏ cũng như khi diện thường ngày', 'quan_ngan_3soc1.png', 'quan_ngan_3soc2.png', 'quan_ngan_3soc3.png', 'quan_ngan_3soc4.png', '699000', '0', '', 0),
(119, 'Quần short dệt thoi PUMA RUN nam', 13, 2, 'Quần short dệt thoi Puma RUN nam là mẫu quần chạy bộ được thiết kế chuyên dụng với chất liệu nhẹ, thoáng khí và form dáng linh hoạt, giúp tối ưu hiệu suất vận động. Thiết kế đơn giản, tinh gọn cùng các chi tiết hỗ trợ tập luyện cường độ cao khiến sản phẩm trở thành lựa chọn hàng đầu của các vận động viên và người yêu thích thể thao.', 'quan_ngan_PUMARUN1.png', 'quan_ngan_PUMARUN2.png', 'quan_ngan_PUMARUN3.png', 'quan_ngan_PUMARUN4.png', '570000', '0', '', 89),
(120, 'Quần short lưới Dri-FIT', 13, 2, 'Quần short lưới Dri-FIT là mẫu quần thể thao nhẹ, thoáng mát và linh hoạt, được thiết kế đặc biệt để tối ưu hóa hiệu suất vận động. Với chất liệu lưới thoáng khí kết hợp công nghệ Dri-FIT độc quyền từ Nike, sản phẩm giúp giữ cho cơ thể luôn khô ráo, dễ chịu trong suốt quá trình luyện tập hay thi đấu.', 'quan_ngan_DRI1.png', 'quan_ngan_DRI2.png', 'quan_ngan_DRI3.png', 'quan_ngan_DRI4.png', '919000', '0', '', 79),
(121, 'Quần short Nike Dri-FIT', 13, 1, 'Quần short Nike Dri-FIT là mẫu quần thể thao đa năng được thiết kế để mang lại sự thoải mái, nhẹ nhàng và khô thoáng tối ưu trong suốt quá trình vận động. Nhờ tích hợp công nghệ Dri-FIT thấm hút mồ hôi hiệu quả, sản phẩm phù hợp cho cả luyện tập trong nhà lẫn hoạt động ngoài trời.', 'quan_ngan_FIT1.png', 'quan_ngan_FIT2.png', 'quan_ngan_FIT3.png', 'quan_ngan_FIT4.png', '1019000', '0', '', 99),
(122, 'Quần Short Own the Run ADIDAS', 13, 5, 'Quần short Own the Run Adidas là mẫu quần chạy bộ hiệu suất cao, được thiết kế để đồng hành cùng bạn trong từng bước chạy. Với chất liệu nhẹ, co giãn tốt cùng công nghệ AEROREADY giúp thấm hút mồ hôi nhanh chóng, mẫu quần này mang lại sự thoải mái và tập trung tối đa trong mọi cự ly chạy.', 'quan_ngan_OWN1.png', 'quan_ngan_OWN2.png', 'quan_ngan_OWN3.png', 'quan_ngan_OWN4.png', '900000', '0', '', 9),
(123, 'Bảo vệ ống chân Tiro Club', 4, 1, 'Bảo vệ ống chân Tiro Club là phụ kiện thể thao thiết yếu dành cho các cầu thủ bóng đá, giúp bảo vệ vùng ống chân khỏi va chạm, chấn thương trong quá trình thi đấu và luyện tập. Sản phẩm được thiết kế nhẹ, ôm sát và thoáng khí, đảm bảo sự an toàn mà không làm ảnh hưởng đến khả năng di chuyển.', 'baoveongdong_TIRO1.png', 'baoveongdong_TIRO2.png', 'baoveongdong_TIRO3.png', 'baoveongdong_TIRO4.png', '300000', '0', '', 80),
(124, 'Bóng đá Adidas M21', 4, 1, 'Bóng đá Adidas M21 là quả bóng chất lượng cao được thiết kế dành cho luyện tập và thi đấu bán chuyên nghiệp. Với công nghệ hiện đại, bề mặt bóng mịn màng và độ bền vượt trội, M21 mang lại cảm giác kiểm soát bóng chính xác và sự ổn định khi sút hay rê bóng.', 'bongda_M1.png', 'bongda_M2.png', 'bongda_M3.png', 'bongda_M4.png', '400000', '0', '', 70),
(125, 'Bóng tập Adidas Predator', 4, 2, 'Bóng tập Adidas Predator là quả bóng được thiết kế chuyên biệt dành cho luyện tập hàng ngày, giúp cải thiện kỹ năng kiểm soát và xử lý bóng. Với chất liệu bền bỉ cùng thiết kế mặt bóng sắc nét, Predator là lựa chọn lý tưởng cho cả sân cỏ tự nhiên và sân nhân tạo.', 'bongda_predator1.png', 'bongda_predator2.png', 'bongda_predator3.png', 'bongda_predator4.png', '800000', '0', '', 70),
(126, 'Bóng thi đấu Champions League 2025', 4, 2, 'Bóng thi đấu Champions League 2025 là quả bóng chính thức được sử dụng trong các trận đấu của giải UEFA Champions League mùa giải 2024-2025. Sản phẩm được thiết kế với công nghệ tiên tiến, mang lại độ chính xác, độ bền và hiệu suất tối ưu, đáp ứng các tiêu chuẩn khắt khe của giải đấu hàng đầu châu Âu.', 'bongda_C1.png', 'bongda_C2.png', 'bongda_C3.png', 'bongda_C4.png', '3300000', '0', '', 130),
(127, 'Tất cổ cao có đệm hiệu suất CLIMACOOL', 4, 2, 'Tất cổ cao có đệm hiệu suất Climacool là sản phẩm dành cho các vận động viên và người yêu thể thao, được thiết kế để mang lại sự thoáng khí tối ưu và hỗ trợ vượt trội trong suốt quá trình vận động. Công nghệ Climacool giúp điều chỉnh nhiệt độ và độ ẩm, giữ cho đôi chân luôn khô ráo và mát mẻ.', 'Tat_COL1.png', 'Tat_COL2.png', 'Tat_COL3.png', 'Tat_COL4.png', '1500000', '0', '', 40),
(128, 'Giày chạy bộ Adidas Adistar 4', 20, 2, 'Giày chạy bộ Adidas Adistar 4 là mẫu giày hiệu suất cao được thiết kế dành riêng cho các vận động viên và người yêu chạy bộ. Với công nghệ đệm êm ái, thiết kế ôm chân và độ bền vượt trội, Adistar 4 giúp tối ưu hóa từng bước chạy, mang lại cảm giác nhẹ nhàng và hỗ trợ tối đa trên mọi địa hình.', 'giaychaybo_ADISTAR1.png', 'giaychaybo_ADISTAR2.png', 'giaychaybo_ADISTAR3.png', 'giaychaybo_ADISTAR4.png', '3500000', '0', '', 60),
(129, 'Giày chạy bộ Adidas Duramo RC2', 20, 2, 'Giày chạy bộ Adidas Duramo RC2 là mẫu giày thiết kế dành cho những người yêu thích chạy bộ với phong cách năng động và thoải mái. Sản phẩm kết hợp công nghệ đệm nhẹ nhàng và đế ngoài bền chắc, giúp mang lại trải nghiệm chạy êm ái và ổn định trên nhiều địa hình khác nhau.', 'giaychaybo_DURAMO1.png', 'giaychaybo_DURAMO2.png', 'giaychaybo_DURAMO3.png', 'giaychaybo_DURAMO4.png', '1100000', '0', '', 90),
(130, 'Giày chạy bộ Adidas Duramo', 20, 1, 'Giày chạy bộ Adidas Duramo là mẫu giày thể thao đa năng, được thiết kế để mang lại sự thoải mái và hiệu suất tốt trong các hoạt động chạy bộ và tập luyện hàng ngày. Sản phẩm kết hợp chất liệu nhẹ, đệm Bounce êm ái và đế ngoài bền chắc, phù hợp với nhiều loại địa hình.', 'giaychaybo_DURA1.png', 'giaychaybo_DURA2.png', 'giaychaybo_DURA3.png', 'giaychaybo_DURA4.png', '1530000', '0', '', 20),
(131, 'Giày Nike Pegasus 41', 20, 2, 'Giày Nike Pegasus 41 là mẫu giày chạy bộ nổi tiếng với thiết kế hiện đại, phù hợp cho cả vận động viên chuyên nghiệp lẫn người chạy bộ yêu thích sự thoải mái và hiệu suất cao. Pegasus 41 kết hợp công nghệ đệm React và thiết kế ôm vừa vặn, giúp mang lại trải nghiệm chạy nhẹ nhàng, êm ái và hỗ trợ tối ưu.', 'giaychaybo_PEGASUS1.png', 'giaychaybo_PEGASUS2.png', 'giaychaybo_PEGASUS3.png', 'giaychaybo_PEGASUS4.png', '3829000', '0', '', 80),
(132, 'Giày Nike Vomero 18', 20, 2, 'Giày Nike Vomero 18 là mẫu giày chạy bộ cao cấp được thiết kế để mang lại sự êm ái tối đa và hỗ trợ vượt trội cho những vận động viên đòi hỏi hiệu suất cao trong từng bước chạy. Vomero 18 kết hợp công nghệ đệm Zoom Air và React, giúp giảm lực tác động và tăng sự đàn hồi, đem lại trải nghiệm chạy bộ nhẹ nhàng và thoải mái.', 'giaychaybo_VOMERO1.png', 'giaychaybo_VOMERO2.png', 'giaychaybo_VOMERO3.png', 'giaychaybo_VOMERO4.png', '4279000', '0', '', 50),
(133, 'Giày bóng đá Nike Mercurial Vapor 16 Elite FG', 14, 2, 'Giày bóng đá Nike Mercurial Vapor 16 Elite FG là phiên bản cao cấp thuộc dòng Mercurial, được thiết kế dành riêng cho các cầu thủ tốc độ và kỹ thuật trên mặt sân cỏ tự nhiên. Với thiết kế ôm sát chân, trọng lượng nhẹ và công nghệ tiên tiến, Vapor 16 Elite FG giúp tối ưu hóa sự linh hoạt và khả năng tăng tốc nhanh chóng trong mọi tình huống thi đấu.', 'giaydabong_VAPOR1.png', 'giaydabong_VAPOR2.png', 'giaydabong_VAPOR3.png', 'giaydabong_VAPOR4.png', '5500000', '0', '', 160),
(134, 'Giày cỏ nhân tạo Adidas F50', 14, 2, 'Giày cỏ nhân tạo Adidas F50 là mẫu giày bóng đá được thiết kế chuyên biệt dành cho các trận đấu và luyện tập trên sân cỏ nhân tạo. Sản phẩm nổi bật với thiết kế nhẹ nhàng, ôm sát chân và đế giày tối ưu hóa độ bám trên bề mặt cỏ nhân tạo, giúp cầu thủ có thể di chuyển linh hoạt và nhanh nhẹn trong mọi tình huống.', 'giaydabong_F5031.png', 'giaydabong_F5032.png', 'giaydabong_F5033.png', 'giaydabong_F5034.png', '2400000', '0', '', 50),
(135, 'Giày đá bóng Nike Mercurial Superfly 10 Elite x Air Max 95 SE', 14, 5, 'Giày đá bóng Nike Mercurial Superfly 10 Elite x Air Max 95 SE là sự kết hợp độc đáo giữa dòng giày tốc độ Mercurial Superfly và thiết kế mang tính biểu tượng của Air Max 95. Phiên bản SE (Special Edition) này vừa mang lại hiệu suất đỉnh cao trên sân cỏ vừa thể hiện phong cách thời trang ấn tượng và cá tính.', 'giaydabong_AIR1.png', 'giaydabong_AIR2.png', 'giaydabong_AIR3.png', 'giaydabong_AIR4.png', '4500000', '0', '', 98),
(136, 'Giày đá bóng Nike Mercurial Superfly 10 Elite \'Kylian Mbappé\'', 14, 6, 'Giày đá bóng Nike Mercurial Superfly 10 Elite Kylian Mbappé là phiên bản đặc biệt được thiết kế hợp tác với siêu sao bóng đá Kylian Mbappé, mang đến sự kết hợp hoàn hảo giữa hiệu suất đỉnh cao và phong cách cá nhân ấn tượng trên sân cỏ. Với thiết kế ôm sát, trọng lượng nhẹ và công nghệ tiên tiến, sản phẩm giúp tối ưu hóa tốc độ và khả năng kiểm soát bóng cho người chơi.', 'giaydabong_M3P1.png', 'giaydabong_M3P2.png', 'giaydabong_M3P3.png', 'giaydabong_M3P4.png', '5999000', '0', '', 0),
(137, 'Giày đá bóng Nike Mercurial Vapor 16 Elite x Air Max 95 SE', 14, 2, 'Giày đá bóng Nike Mercurial Vapor 16 Elite x Air Max 95 SE là sự kết hợp độc đáo giữa dòng giày tốc độ Mercurial Vapor và thiết kế mang tính biểu tượng của Air Max 95. Phiên bản SE (Special Edition) này không chỉ mang lại hiệu suất đỉnh cao trên sân cỏ mà còn thể hiện phong cách thời trang ấn tượng và cá tính.', 'giaydabong_MER1.png', 'giaydabong_MER2.png', 'giaydabong_MER3.png', 'giaydabong_MER4.png', '5999000', '0', '', 80);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `slider`
--

CREATE TABLE `slider` (
  `slider_id` int(11) NOT NULL,
  `slider_name` varchar(100) NOT NULL,
  `slider_image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `slider`
--

INSERT INTO `slider` (`slider_id`, `slider_name`, `slider_image`) VALUES
(4, '3', 'banner 1.png');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `status_products`
--

CREATE TABLE `status_products` (
  `status_products_id` int(11) NOT NULL,
  `status_products_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `status_products`
--

INSERT INTO `status_products` (`status_products_id`, `status_products_name`) VALUES
(1, 'New Product'),
(2, 'In Stock'),
(5, 'Pre Order'),
(6, 'Sold Out');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `user_name` varchar(108) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `user_password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`user_id`, `user_name`, `user_email`, `user_password`) VALUES
(1, 'Lê Huân', 'huan@gmail.com', '123'),
(2, 'Huân', 'nguyenlehuan0814745869@gmail.com', 'e10adc3949ba59abbe56e057f20f883e'),
(4, 'Băng Tâm', 'chinbe94@gmail.com', 'e10adc3949ba59abbe56e057f20f883e');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `UX_Constraint` (`admin_email`);

--
-- Chỉ mục cho bảng `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `slider`
--
ALTER TABLE `slider`
  ADD PRIMARY KEY (`slider_id`);

--
-- Chỉ mục cho bảng `status_products`
--
ALTER TABLE `status_products`
  ADD PRIMARY KEY (`status_products_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `UX_Constraint` (`user_email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `admins`
--
ALTER TABLE `admins`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT cho bảng `order_items`
--
ALTER TABLE `order_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=138;

--
-- AUTO_INCREMENT cho bảng `slider`
--
ALTER TABLE `slider`
  MODIFY `slider_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `status_products`
--
ALTER TABLE `status_products`
  MODIFY `status_products_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
