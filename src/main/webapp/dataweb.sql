/*
SQLyog Community v13.3.1 (64 bit)
MySQL - 9.4.0 : Database - dataweb
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`dataweb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `dataweb`;

/*Table structure for table `account` */

DROP TABLE IF EXISTS `account`;

CREATE TABLE `account` (
  `Email` char(100) NOT NULL,
  `Pass` char(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Avatar` varchar(255) DEFAULT NULL,
  `NgaySinh` date DEFAULT NULL,
  `GioiTinh` varchar(10) DEFAULT NULL,
  `DiaChi` text,
  `SoDienThoai` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `account` */

LOCK TABLES `account` WRITE;

UNLOCK TABLES;

/*Table structure for table `cart` */

DROP TABLE IF EXISTS `cart`;

CREATE TABLE `cart` (
  `Email` char(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `MaSP` varchar(100) NOT NULL,
  `TenSP` varchar(255) DEFAULT NULL,
  `AnhSP` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `SoLuong` int NOT NULL DEFAULT '1',
  `GiaBan` decimal(15,2) NOT NULL,
  `NgayThem` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Email`,`MaSP`),
  KEY `MaSP` (`MaSP`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`Email`) REFERENCES `account` (`Email`),
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`MaSP`) REFERENCES `products` (`MaSP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `cart` */

LOCK TABLES `cart` WRITE;

UNLOCK TABLES;

/*Table structure for table `invoice_details` */

DROP TABLE IF EXISTS `invoice_details`;

CREATE TABLE `invoice_details` (
  `MaHoaDon` varchar(50) NOT NULL,
  `MaSP` varchar(100) NOT NULL,
  `TenSP` varchar(255) NOT NULL,
  `AnhSP` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `SoLuong` int NOT NULL,
  `DonGia` decimal(15,2) NOT NULL,
  `ThanhTien` decimal(15,2) GENERATED ALWAYS AS ((`SoLuong` * `DonGia`)) STORED,
  PRIMARY KEY (`MaHoaDon`,`MaSP`),
  KEY `MaSP` (`MaSP`),
  CONSTRAINT `invoice_details_ibfk_1` FOREIGN KEY (`MaHoaDon`) REFERENCES `invoices` (`MaHoaDon`),
  CONSTRAINT `invoice_details_ibfk_2` FOREIGN KEY (`MaSP`) REFERENCES `products` (`MaSP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `invoice_details` */

LOCK TABLES `invoice_details` WRITE;

UNLOCK TABLES;

/*Table structure for table `invoices` */

DROP TABLE IF EXISTS `invoices`;

CREATE TABLE `invoices` (
  `MaHoaDon` varchar(50) NOT NULL,
  `Email` char(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `NgayTao` datetime DEFAULT CURRENT_TIMESTAMP,
  `TongTien` decimal(15,2) DEFAULT '0.00',
  `TrangThai` varchar(50) DEFAULT 'pending',
  `PhuongThucTT` varchar(20) DEFAULT 'COD',
  PRIMARY KEY (`MaHoaDon`),
  KEY `Email` (`Email`),
  CONSTRAINT `invoices_ibfk_1` FOREIGN KEY (`Email`) REFERENCES `account` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `invoices` */

LOCK TABLES `invoices` WRITE;

UNLOCK TABLES;

/*Table structure for table `product_detail` */

DROP TABLE IF EXISTS `product_detail`;

CREATE TABLE `product_detail` (
  `MaSP` varchar(100) NOT NULL,
  `Mota` text,
  `Dacdiem` text,
  `Anhsp` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`MaSP`),
  CONSTRAINT `product_detail_ibfk_1` FOREIGN KEY (`MaSP`) REFERENCES `products` (`MaSP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `product_detail` */

LOCK TABLES `product_detail` WRITE;

insert  into `product_detail`(`MaSP`,`Mota`,`Dacdiem`,`Anhsp`) values 
('Airpods-pro-3-2025','Tai nghe Apple AirPods Pro 3 (2025). Chip H3 mới, âm thanh Lossless cải tiến, chống ồn chủ động vượt trội và thiết kế mới với cổng sạc Type-C.','[\"Chip H3 (Giả định)\", \"Âm thanh Lossless\", \"Chống ồn chủ động (ANC) thế hệ mới\", \"Cổng sạc USB-C\"]','img/Airpods-pro-3-2025.png'),
('am-dun-sieu-toc','Ấm đun siêu tốc Philips. Dung tích 1.7L, chất liệu inox 304 an toàn. Tự động ngắt khi nước sôi hoặc cạn nước, đun sôi nhanh chóng.','[\"Dung tích 1.7L\", \"Chất liệu Inox 304\", \"Tự động ngắt khi sôi\", \"Đế xoay 360 độ\"]','img/amdun.jpg'),
('apple-charger','Sạc nhanh Apple 20W USB-C. Hàng chính hãng Apple Việt Nam. Sạc nhanh cho iPhone (từ iPhone 8 trở lên), iPad Pro, iPad Air.','[\"Công suất 20W\", \"Cổng USB-C\", \"Hỗ trợ Power Delivery (PD)\", \"Hàng chính hãng Apple\"]','img/apple-charger.jpg'),
('apple-watch-s10','Apple Watch Series 10 (2024). Thiết kế mới mỏng hơn (Giả định), màn hình lớn hơn, cảm biến sức khỏe tiên tiến (ví dụ: đo huyết áp).','[\"Thiết kế mới (Giả định)\", \"Cảm biến đo huyết áp (Giả định)\", \"Chip S10 SiP\", \"Màn hình Always-On Retina\"]','img/apple-watch-s10.png'),
('apple-watch-s9','Apple Watch Series 9. Vi xử lý S9 SiP mạnh mẽ, màn hình sáng hơn và tính năng Double Tap mới. Trợ lý sức khỏe thông minh trên cổ tay bạn.','[\"Chip S9 SiP\", \"Tính năng Double Tap\", \"Màn hình Always-On Retina\", \"Đo Oxy máu (SpO2)\", \"Phát hiện va chạm\"]','img/applew.jpg'),
('bep-dien-tu','Bếp điện từ Bluestone. Mặt kính Ceramic chịu lực, chịu nhiệt cao. Bảng điều khiển cảm ứng, nhiều chế độ nấu (lẩu, xào, hấp) tiện lợi.','[\"Mặt kính Ceramic cao cấp\", \"Điều khiển cảm ứng\", \"Nhiều chế độ nấu\", \"Công suất 2000W\"]','img/bep.jpg'),
('binh-nuoc-nong','Bình nước nóng Ferroli 15L. Làm nóng gián tiếp, giữ nhiệt tốt. Thanh đốt tráng men Titan, chống rò rỉ điện với cầu dao ELCB an toàn.','[\"Dung tích 15L\", \"Làm nóng gián tiếp\", \"Thanh đốt tráng men Titan\", \"Chống giật ELCB\"]','img/binhnonglanh.jpg'),
('bong-tai-Dior','Bông Tai Dior. Thiết kế bất đối xứng hoặc kiểu dáng ngọc trai Tribales đặc trưng, mang lại vẻ đẹp hiện đại, nữ tính và sang trọng.','[\"Thiết kế đặc trưng Dior (ví dụ: Tribales)\", \"Chất liệu kim loại cao cấp\", \"Đính ngọc trai hoặc pha lê\"]','img/bongtaiDior.jpg'),
('cai-ao-Chanel','Cài Áo Chanel CC Brooch. Biểu tượng logo CC kinh điển của Chanel, mạ vàng và đính đá pha lê lấp lánh, tạo điểm nhấn sang trọng cho mọi trang phục.','[\"Logo CC Chanel\", \"Chất liệu kim loại mạ vàng\", \"Đính đá pha lê\", \"Kiểu cài ghim\"]','img/caiaoChanel.webp'),
('cai-ao-Dior','Cài Áo Nữ Dior Petit CD Brooch, thiết kế logo \"CD\" tinh giản, mạ vàng gold. Phụ kiện nhỏ xinh nhưng đầy tinh tế, đậm chất Dior.','[\"Logo CD (Petit CD)\", \"Kim loại mạ vàng\", \"Thiết kế tối giản\", \"Thương hiệu Dior\"]','img/caiaoDior.webp'),
('canon-eos-r5','Máy ảnh Mirrorless Canon EOS R5. Cảm biến Full-frame 45MP, khả năng quay video 8K RAW. Hệ thống lấy nét Dual Pixel CMOS AF II hàng đầu.','[\"Cảm biến Full-frame 45MP\", \"Quay video 8K RAW\", \"Lấy nét Dual Pixel CMOS AF II\", \"Chống rung 5 trục (IBIS)\"]','img/r5.jpg'),
('day-chuyen-Van','Dây Chuyền Nữ Van Cleef & Arpels Vintage Alhambra, mặt đá Onyx đen huyền bí trên nền vàng 18K. Vẻ đẹp cổ điển, không bao giờ lỗi mốt.','[\"Chất liệu Vàng 18K\", \"Mặt đá Onyx đen\", \"Bộ sưu tập Vintage Alhambra\", \"Khóa cài an toàn\"]','img/daychuyenVan.webp'),
('dji-mini-4-pro','DJI Mini 4 Pro. Flycam siêu nhỏ gọn, cảm biến 1/1.3-inch, quay video 4K/60fps HDR và khả năng tránh vật cản 360 độ.','[\"Trọng lượng dưới 249g\", \"Quay video 4K/60fps HDR\", \"Cảm biến 1/1.3-inch\", \"Tránh vật cản 360°\", \"ActiveTrack 360°\"]','img/dji.jpg'),
('dong-ho-Van','Đồng Hồ Van Cleef & Arpels Lady Arpels Pont Des Amoureux. Mặt đồng hồ kể câu chuyện tình yêu \"Cây cầu hẹn hò\", một kiệt tác cơ khí và nghệ thuật.','[\"Cơ chế hiển thị giờ phức tạp\", \"Mặt đồng hồ tráng men thủ công\", \"Vỏ vàng trắng đính kim cương\", \"Dây đeo da cá sấu\"]','img/donghoVan.webp'),
('galaxy-s24-ultra','Samsung Galaxy S24 Ultra - Đỉnh cao công nghệ AI. Tích hợp bút S Pen, camera 200MP zoom không tưởng và khung viền Titan bền bỉ.','[\"Galaxy AI tích hợp\", \"Camera 200MP Zoom 100x\", \"Bút S Pen tích hợp\", \"Khung viền Titan\", \"Màn hình Dynamic AMOLED 2X\"]','img/samsung.jpg'),
('galaxy-s25-ultra','Samsung Galaxy S25 Ultra (2025). Camera 200MP cải tiến, tích hợp Galaxy AI thế hệ mới, bút S Pen và chip Snapdragon 8 Gen 4 (Giả định).','[\"Chip Snapdragon 8 Gen 4 (Giả định)\", \"Camera 200MP\", \"Galaxy AI 2.0\", \"Bút S Pen tích hợp\"]','img/galaxy-s25-ultra.png'),
('gaming-chair-rgb','Ghế Gaming RGB Pro với thiết kế công thái học, hỗ trợ cột sống. Chất liệu da PU cao cấp, gác tay 4D và hệ thống LED RGB tùy chỉnh.','[\"Thiết kế công thái học\", \"LED RGB viền\", \"Da PU cao cấp\", \"Gác tay 4D\", \"Ngả lưng 180 độ\"]','img/ghe.png'),
('gaming-keyboard','Bàn phím cơ gaming RGB với switch cơ học (Blue/Red/Brown) siêu bền. Keycap PBT double-shot và hệ thống LED RGB 16.8 triệu màu.','[\"Mechanical Switch\", \"LED RGB 16.8 triệu màu\", \"Keycap PBT Double-shot\", \"Layout Fullsize/TKL\"]','img/banphim.jpg'),
('gaming-keyboard-aula-f75','Bàn phím cơ không dây AULA F75. Layout 75% nhỏ gọn, kết nối 3 chế độ (Bluetooth, 2.4Ghz, Cáp), switch Gateron Pro, núm xoay tiện lợi.','[\"Layout 75%\", \"Kết nối 3 chế độ\", \"Switch Gateron Pro (Hotswap)\", \"Núm xoay (Knob)\"]','img/aula-f75.png'),
('gaming-mouse','Chuột gaming không dây siêu nhẹ. Mắt đọc quang học chính xác cao, độ trễ thấp và thời lượng pin ấn tượng cho các phiên chơi game kéo dài.','[\"Kết nối không dây 2.4GHz\", \"Mắt đọc quang học 26.000 DPI\", \"Thiết kế siêu nhẹ\", \"Pin 80 giờ\"]','img/chuot.png'),
('gaming-mouse-mchouse-g3','Chuột Gaming Wireless Mchouse G3. Thiết kế công thái học, mắt đọc Pixart 3395 chính xác, trọng lượng nhẹ, kết nối không dây độ trễ thấp.','[\"Mắt đọc Pixart 3395\", \"Kết nối không dây 2.4GHz\", \"Thiết kế công thái học\", \"Trọng lượng nhẹ\"]','img/mchouse-g3.png'),
('ghe-gaming','Ghế gaming công thái học (Ergonomic). Hỗ trợ tối đa cho cột sống, chất liệu lưới thoáng khí, gác tay 3D, giúp ngồi lâu không mỏi.','[\"Thiết kế công thái học (Ergonomic)\", \"Chất liệu lưới thoáng khí\", \"Hỗ trợ cột sống S-curve\", \"Gác tay 3D\"]','img/ghe-gaming.png'),
('ipad-pro-m2','iPad Pro 12.9 inch M2. Sức mạnh đáng kinh ngạc từ chip M2, màn hình mini-LED Liquid Retina XDR tuyệt đẹp và hỗ trợ Apple Pencil 2 (Hover).','[\"Chip Apple M2\", \"Màn hình mini-LED 12.9 inch\", \"Hỗ trợ Apple Pencil 2 (Hover)\", \"ProRes Video\", \"Face ID\"]','img/ipad.png'),
('ipad-pro-m4','iPad Pro M4 11 inch. Màn hình Ultra Retina XDR (OLED) mỏng nhất, chip M4 siêu khủng, hỗ trợ Apple Pencil Pro mới.','[\"Chip Apple M4\", \"Màn hình Ultra Retina XDR (Tandem OLED)\", \"Thiết kế siêu mỏng\", \"Hỗ trợ Apple Pencil Pro\"]','img/ipad-pro-m4.png'),
('iphone-15-pro','iPhone 15 Pro 256GB với chip A17 Pro siêu mạnh, khung viền Titan chuẩn hàng không vũ trụ và hệ thống camera Pro đột phá, mang đến trải nghiệm di động đỉnh cao.','[\"Chip A17 Pro\", \"Khung viền Titan\", \"Cổng sạc USB-C (Thunderbolt)\", \"Nút Action Button\", \"Camera chính 48MP\"]','img/iphone.jpg'),
('iphone-17-pro','iPhone 17 Pro 256GB (2025). Màn hình ProMotion 120Hz, hệ thống camera 3 mắt cải tiến, chip A19 Pro (Giả định) mạnh mẽ nhất.','[\"Chip A19 Pro (Giả định)\", \"Màn hình ProMotion 120Hz\", \"Hệ thống 3 camera Pro\", \"Dynamic Island\"]','img/iphone-17-pro.jpg'),
('kep-toc-Chanel','Kẹp Tóc Chanel B21 Barrettes AB5651, chất liệu kim loại mạ vàng gold tinh xảo. Điểm nhấn logo Chanel đính ngọc trai nhân tạo và đá.','[\"Chất liệu kim loại mạ vàng\", \"Đính ngọc trai nhân tạo và đá\", \"Logo Chanel\", \"Kiểu kẹp tăm (Barrette)\"]','img/keptocChanel.webp'),
('khuyen-tai-Van','Khuyên Tai Nữ Van Cleef & Arpels Alhambra Vintage, mặt đá Onyx đen viền vàng 18K. Biểu tượng may mắn, sang trọng và dễ dàng nhận diện.','[\"Chất liệu Vàng 18K\", \"Mặt đá Onyx đen\", \"Bộ sưu tập Vintage Alhambra\", \"Kiểu dáng hoa tai cài\"]','img/khuyentaiVan.webp'),
('lac-co-Swa','Dây Chuyền Swarovski Dazzling Swan. Mặt dây chuyền hình thiên nga, biểu tượng của Swarovski, đính đá pha lê nhiều màu trên nền mạ vàng hồng.','[\"Mặt hình Thiên Nga (Dazzling Swan)\", \"Đính đá pha lê Swarovski nhiều màu\", \"Mạ vàng hồng (Rose-Gold Tone)\", \"Bộ sưu tập Dazzling Swan\"]','img/laccoSwa.webp'),
('lac-tay-Ca','Vòng tay Cartier Juste Un Clou (JUC) 3.5mm, thiết kế hình cây đinh táo bạo và hiện đại. Chế tác từ vàng 18K, biểu tượng cho sự tự do và cá tính.','[\"Thiết kế hình cây đinh\", \"Chất liệu Vàng 18K (Vàng, Hồng, Trắng)\", \"Độ dày 3.5mm\", \"Thương hiệu Cartier\"]','img/lactayCa.jpg'),
('laptop-asus-nitro-v15','Laptop Gaming Acer Nitro V 15. CPU Ryzen 5 7535HS, GPU RTX (có thể là 2050/3050/4050), màn hình 144Hz. Lựa chọn tốt trong phân khúc tầm trung.','[\"CPU Ryzen 5 7535HS\", \"GPU NVIDIA RTX 2050/3050/4050\", \"16GB RAM\", \"Màn hình 144Hz\"]','img/laptop-nitro-v15.png'),
('laptop-gaming','Laptop Gaming RTX 4060. Cấu hình tối ưu cho game thủ với CPU i5/Ryzen 5 và GPU NVIDIA RTX 4060, màn hình 144Hz mượt mà.','[\"GPU NVIDIA RTX 4060\", \"CPU Intel Core i5 / Ryzen 5\", \"Màn hình 15.6 inch 144Hz\", \"16GB RAM DDR5\"]','img/laptop-gaming.png'),
('laptop-rog-strix','Laptop Gaming ROG Strix. Trang bị CPU Intel Core i9 và GPU RTX 40-series. Màn hình 2K 240Hz, hệ thống tản nhiệt AAS Plus 2.0 hiệu quả.','[\"CPU Intel Core i9\", \"GPU NVIDIA RTX 4070/4080\", \"Màn hình 2K 240Hz\", \"Tản nhiệt AAS Plus 2.0\"]','img/laptop.jpg'),
('lo-vi-song','Lò vi sóng Samsung 25L. Chức năng vi sóng, nướng, rã đông. Khoang lò tráng men gốm Ceramic Enamel chống trầy xước, dễ lau chùi.','[\"Dung tích 25L\", \"Chức năng Vi sóng, Nướng, Rã đông\", \"Khoang lò tráng men gốm\", \"Bảng điều khiển điện tử\"]','img/lovisong.jpg'),
('loa-jbl-flip6','Loa Bluetooth JBL Flip 6. Âm thanh JBL Original Pro mạnh mẽ, thiết kế chống nước IP67 và thời lượng pin 12 giờ.','[\"Chất âm JBL Original Pro\", \"Chống nước IP67\", \"Pin 12 giờ\", \"Kết nối PartyBoost\"]','img/loa.jpg'),
('macbook-air-m3','MacBook Air M3 13 inch mới, mỏng nhẹ hơn bao giờ hết. Hiệu năng vượt trội với chip M3, màn hình Liquid Retina sắc nét và thời lượng pin lên đến 18 giờ.','[\"Chip Apple M3\", \"Màn hình Liquid Retina 13.6 inch\", \"Thiết kế không quạt\", \"Hỗ trợ 2 màn hình ngoài\", \"Pin 18 giờ\"]','img/macbook.jpg'),
('macbook-pro-m4-pro','MacBook Pro 16 M4 Pro. Chip M4 Pro với 14 nhân CPU, 20 nhân GPU. RAM 48GB, SSD 512GB. Hiệu năng đồ họa và xử lý AI đỉnh cao.','[\"Chip M4 Pro (14-CPU, 20-GPU)\", \"48GB Unified RAM\", \"512GB SSD\", \"Màn hình Liquid Retina XDR 16 inch\"]','img/macbook-pro-m4.png'),
('may-giat','Máy giặt Toshiba 8kg. Cửa trên, lồng giặt ngôi sao pha lê giúp bảo vệ quần áo. Công nghệ giặt cô đặc bằng bọt khí, giặt sạch hiệu quả.','[\"Khối lượng giặt 8kg\", \"Cửa trên\", \"Công nghệ giặt bọt khí\", \"Lồng giặt ngôi sao pha lê\"]','img/maygiat.jpg'),
('may-hut-bui','Máy hút bụi Electrolux (dạng hộp hoặc cầm tay). Công nghệ hút xoáy Cyclone hiệu quả, bộ lọc HEPA giúp lọc sạch bụi mịn và vi khuẩn.','[\"Công nghệ hút xoáy Cyclone\", \"Bộ lọc HEPA\", \"Thiết kế dạng hộp hoặc cầm tay\", \"Dễ dàng vệ sinh\"]','img/hutbui.jpg'),
('may-loc-nuoc','Máy lọc nước Kangaroo. Hệ thống 8-10 lõi lọc RO, loại bỏ vi khuẩn, kim loại nặng. Tích hợp lõi tạo khoáng, Hydrogen, bổ sung vi chất cho nước.','[\"Công nghệ lọc RO\", \"Hệ thống 8-10 lõi\", \"Bổ sung Khoáng, Hydrogen\", \"Thiết kế tủ đứng\"]','img/maylocnuoc.jpg'),
('may-say-toc','Máy sấy tóc Philips 2200W. Công suất lớn, sấy khô nhanh. Chế độ sấy mát bảo vệ tóc, công nghệ Ion giúp tóc bóng mượt, không xoăn rối.','[\"Công suất 2200W\", \"Chế độ sấy mát\", \"Công nghệ Ion (chống xoăn rối)\", \"Nhiều mức nhiệt và gió\"]','img/maysay.jpg'),
('may-xay-sinh-to','Máy xay sinh tố Sunhouse. Cối xay bằng thủy tinh chịu lực, lưỡi dao thép không gỉ sắc bén. Xay nhuyễn trái cây, thực phẩm khô dễ dàng.','[\"Cối thủy tinh chịu lực\", \"Lưỡi dao thép không gỉ\", \"Nhiều tốc độ xay\", \"Có cối xay khô đi kèm\"]','img/mayxay.jpg'),
('meta-quest-3','Kính thực tế ảo Meta Quest 3. Trải nghiệm thực tế hỗn hợp (Mixed Reality) đột phá. Hiệu năng mạnh mẽ với chip Snapdragon XR2 Gen 2.','[\"Thực tế hỗn hợp (MR)\", \"Độ phân giải 4K+\", \"Chip Snapdragon XR2 Gen 2\", \"Thiết kế Pancake Lens mỏng gọn\"]','img/meta.png'),
('mipham_01','Son Dior Rouge. Biểu tượng của Dior, màu sắc rực rỡ, chất son satin hoặc matte lâu trôi, đồng thời dưỡng ẩm cho môi mềm mượt.','[\"Chất son Satin/Matte\", \"Độ bám màu cao\", \"Thành phần dưỡng ẩm từ hoa\", \"Vỏ son có thể refill\"]','img/sondior.jpg'),
('mipham_02','Kem Dưỡng Ẩm Laneige (ví dụ: Water Bank). Cấp ẩm sâu cho da với công nghệ Blue Hyaluronic Acid, mang lại làn da căng mọng, ẩm mượt suốt ngày dài.','[\"Công nghệ Blue Hyaluronic Acid\", \"Cấp ẩm sâu\", \"Chất kem mỏng nhẹ\", \"Phù hợp mọi loại da\"]','img/KemLaneige.jpg'),
('mipham_03','Nước Hoa Chanel No.5. Hương thơm huyền thoại, biểu tượng của sự nữ tính, sang trọng. Sự kết hợp tinh tế của hoa hồng, hoa nhài và Aldehydes.','[\"Hương hoa cỏ Aldehyde\", \"Mùi hương cổ điển, sang trọng\", \"Dạng Eau de Parfum\", \"Biểu tượng của Chanel\"]','img/nuochoa.jpg'),
('mipham_04','Serum Estee Lauder Advanced Night Repair (ANR). Serum phục hồi da ban đêm hàng đầu, chống lão hóa, giảm nếp nhăn và làm sáng da hiệu quả.','[\"Công nghệ Chronolux™ Power Signal\", \"Phục hồi da ban đêm\", \"Chống lão hóa\", \"Cấp ẩm 72 giờ\"]','img/serum.jpg'),
('mipham_05','Sữa Rửa Mặt Cetaphil Gentle Skin Cleanser. Công thức dịu nhẹ, không xà phòng, làm sạch hiệu quả mà không gây khô da. Dành cho mọi loại da, kể cả da nhạy cảm.','[\"Dịu nhẹ, không xà phòng\", \"Không gây kích ứng\", \"Dành cho da nhạy cảm\", \"Duy trì độ ẩm tự nhiên\"]','img/suaruamat.jpg'),
('mipham_06','Kem Chống Nắng Anessa Perfect UV Sunscreen Skincare Milk. Chống nắng phổ rộng, kiềm dầu, chống trôi trong nước và mồ hôi. Phiên bản \"sữa\" thẩm thấu nhanh.','[\"Chống nắng SPF 50+ PA++++\", \"Công nghệ Auto Booster (chống trôi)\", \"Kiềm dầu\", \"Dạng sữa, thẩm thấu nhanh\"]','img/kemchongnang.jpg'),
('mipham_07','Toner Innisfree Green Tea Seed Skin. Nước hoa hồng chiết xuất từ trà xanh đảo Jeju, cấp ẩm tức thì, làm dịu da và cân bằng độ pH.','[\"Chiết xuất trà xanh Jeju\", \"Cấp ẩm, làm dịu da\", \"Cân bằng độ pH\", \"Kết cấu lỏng nhẹ\"]','img/tonner.jpg'),
('mipham_08','Phấn Nước Laneige Neo Cushion. Độ che phủ cao, kiềm dầu tốt, mang lại lớp nền mịn lì tự nhiên. Thiết kế hiện đại, chống ánh sáng xanh.','[\"Độ che phủ cao (Full Coverage)\", \"Lớp nền mịn lì (Matte)\", \"Kiềm dầu 24 giờ\", \"Chống ánh sáng xanh\"]','img/cushion.jpg'),
('mipham_09','Son YSL Rouge Pur Couture. Dòng son cao cấp với màu sắc chuẩn nét, chất son satin mềm mượt, giàu dưỡng ẩm và thiết kế vỏ vàng sang trọng.','[\"Chất son Satin\", \"Màu sắc chuẩn, rực rỡ\", \"Giàu dưỡng ẩm\", \"Thiết kế vỏ vàng sang trọng\"]','img/sonysl.jpg'),
('mipham_10','Kem Dưỡng Ẩm Clinique Moisture Surge 100H. Chất gel-cream dịu mát, cấp ẩm tự động cho da suốt 100 giờ, giúp da căng mọng, rạng rỡ.','[\"Cấp ẩm 100 giờ\", \"Công nghệ Auto-Replenishing\", \"Chất gel-cream không chứa dầu\", \"Thành phần lô hội và Hyaluronic Acid\"]','img/clinique.jpg'),
('mipham_11','Nước Hoa Gucci Bloom. Hương thơm nữ tính của vườn hoa trắng (hoa nhài, hoa huệ), mang lại cảm giác thanh lịch, tự nhiên và lãng mạn.','[\"Hương hoa trắng (Hoa nhài, Hoa huệ)\", \"Phong cách nữ tính, lãng mạn\", \"Dạng Eau de Parfum\", \"Thiết kế chai sơn mài cổ điển\"]','img/gucci.jpg'),
('mipham_12','Serum The Ordinary Niacinamide 10% + Zinc 1%. Giải pháp hiệu quả cho da dầu mụn, giúp giảm thâm, điều tiết bã nhờn và se nhỏ lỗ chân lông.','[\"Niacinamide 10%\", \"Zinc 1%\", \"Giảm thâm, kiềm dầu\", \"Hỗ trợ da mụn\", \"Giá cả phải chăng\"]','img/ordinary.jpg'),
('mipham_13','Sữa Rửa Mặt Hada Labo Gokujyun. Sữa rửa mặt tạo bọt mịn, chứa Hyaluronic Acid, làm sạch sâu nhưng vẫn giữ lại độ ẩm tối ưu cho da.','[\"Hệ dưỡng ẩm Hyaluronic Acid (HA)\", \"Độ pH cân bằng\", \"Làm sạch sâu\", \"Da ẩm mượt, không khô căng\"]','img/hadalabo.jpg'),
('mipham_14','Kem Chống Nắng Vichy Capital Soleil. Chống nắng phổ rộng, màng lọc Mexoryl độc quyền, bảo vệ da khỏi tia UVA/UVB, chất kem mỏng nhẹ.','[\"Chống nắng SPF 50+\", \"Màng lọc Mexoryl XL\", \"Chất kem mỏng nhẹ, không nhờn rít\", \"Phù hợp da nhạy cảm\"]','img/vichy.jpg'),
('mipham_15','Toner Thayers Witch Hazel Rose Petal. Nước hoa hồng không cồn, chiết xuất cây phỉ và cánh hoa hồng, giúp làm sạch, se khít lỗ chân lông và làm dịu da.','[\"Không cồn (Alcohol-Free)\", \"Chiết xuất cây phỉ (Witch Hazel)\", \"Hương hoa hồng\", \"Làm dịu da, se khít lỗ chân lông\"]','img/thayers.jpg'),
('mipham_16','Phấn Nước Maybelline Fit Me. Lớp nền mỏng nhẹ, tự nhiên, kiềm dầu tốt và che phủ lỗ chân lông. Chỉ số chống nắng SPF 50+.','[\"Hiệu ứng Fit Me (Tiệp màu da)\", \"Kiềm dầu\", \"Mỏng nhẹ, che phủ tự nhiên\", \"Chống nắng SPF 50+\"]','img/maybelline.jpg'),
('mipham_17','Son 3CE Velvet Lip Tint. Chất son kem lì, mềm mịn như nhung, không gây khô môi. Màu sắc đa dạng, chuẩn phong cách Hàn Quốc.','[\"Chất son kem lì (Velvet)\", \"Mịn mượt, không khô môi\", \"Độ bám màu tốt\", \"Bảng màu thời thượng\"]','img/3ce.jpg'),
('mipham_18','Kem Dưỡng Ẩm CeraVe Moisturizing Cream. Chứa 3 loại Ceramides thiết yếu và Hyaluronic Acid, giúp phục hồi hàng rào bảo vệ da, dành cho da khô đến rất khô.','[\"Chứa 3 loại Ceramides\", \"Hyaluronic Acid\", \"Công nghệ MVE (Phóng thích chậm)\", \"Dành cho da khô\"]','img/cerave.jpg'),
('mipham_19','Nước Hoa Dior Sauvage. Hương thơm nam tính, mạnh mẽ và tươi mát từ Cam Bergamot và hương Gỗ. Biểu tượng của người đàn ông hiện đại.','[\"Hương Cam Bergamot và Gỗ\", \"Phong cách nam tính, mạnh mẽ\", \"Dạng Eau de Toilette/Parfum\", \"Lưu hương lâu\"]','img/diorsauvage.jpg'),
('mipham_20','Serum Kiehl’s Midnight Recovery Concentrate. Serum phục hồi da ban đêm chiết xuất từ tinh dầu hoa Oải Hương và Squalane, giúp da rạng rỡ, khỏe mạnh vào sáng hôm sau.','[\"Phục hồi da ban đêm\", \"Chiết xuất Oải Hương, Squalane\", \"Dạng dầu (Oil Concentrate)\", \"Không chứa Paraben\"]','img/kiehls.jpg'),
('monitor-4k-27','Màn hình gaming 4K 27 inch. Tần số quét 144Hz, tấm nền IPS cho màu sắc trung thực và tốc độ phản hồi 1ms, mang lại trải nghiệm chơi game mượt mà.','[\"Độ phân giải 4K (3840x2160)\", \"Tần số quét 144Hz\", \"Tấm nền IPS\", \"Phản hồi 1ms\", \"Hỗ trợ G-Sync/FreeSync\"]','img/manhinh.jpg'),
('monitor-samsung-4k-27','Màn Hình Samsung Gaming 4K 27inch (Odyssey). Tần số quét 144Hz+, tấm nền QLED hoặc OLED cho màu sắc sống động, độ cong hoàn hảo.','[\"Độ phân giải 4K\", \"Tần số quét 144Hz+\", \"Tấm nền QLED/OLED\", \"Tốc độ phản hồi 1ms\"]','img/samsung-monitor-4k.jpg'),
('mu-luoi-trai-Dior','Mũ Dior Adjustable Cap. Mũ lưỡi trai với họa tiết Oblique hoặc logo \"Christian Dior\" thêu nổi. Dây điều chỉnh phía sau, màu xanh navy cổ điển.','[\"Kiểu dáng Mũ Lưỡi Trai (Cap)\", \"Họa tiết Oblique hoặc logo thêu\", \"Màu Xanh Navy\", \"Dây điều chỉnh kích cỡ\"]','img/muluoichaiDior.webp'),
('nhan-Bul','Nhẫn Bvlgari B.Zero1 4 vòng, thiết kế xoắn ốc lấy cảm hứng từ Đấu trường Colosseum. Kết hợp vàng hồng 18K, gốm đen và viền kim cương.','[\"Thiết kế B.Zero1 4 vòng\", \"Vàng hồng 18K\", \"Chất liệu Gốm đen (Ceramic)\", \"Viền kim cương (Diamond Edge)\"]','img/nhanBul.jpg'),
('nhan-ca','Nhẫn Cartier Classic Trinity, biểu tượng của tình yêu, tình bạn và lòng trung thành qua ba vòng vàng đan xen (vàng vàng, vàng trắng, vàng hồng).','[\"Ba vòng vàng 18K (Vàng, Trắng, Hồng)\", \"Thiết kế kinh điển của Cartier\", \"Bản rộng 3.2mm\", \"Chế tác Hong Kong\"]','img/nhanCa.jpg'),
('noi-com-dien','Nồi cơm điện Sharp 1.8L. Dung tích lớn cho gia đình 4-6 người. Lòng nồi hợp kim nhôm chống dính, giữ nhiệt tốt, cơm chín đều và ngon.','[\"Dung tích 1.8L\", \"Lòng nồi chống dính\", \"Nắp gài, giữ nhiệt tốt\", \"Thương hiệu Sharp (Nhật Bản)\"]','img/noicom.jpg'),
('non-Chanel','Nón Chanel, chất liệu vải cao cấp (Tweed, Cotton...) với logo CC hoặc hoa trà đặc trưng. Phụ kiện thời trang cao cấp, thể hiện đẳng cấp.','[\"Chất liệu cao cấp (Vải Tweed, Cotton...)\", \"Logo CC hoặc biểu tượng Chanel\", \"Thiết kế thời trang\"]','img/nonChanel.jpg'),
('non-Dior','Mũ Dior Oblique Small Brim Bucket Hat, họa tiết Oblique trứ danh của Dior. Kiểu dáng mũ xô (bucket) vành nhỏ, màu trắng xám thời thượng.','[\"Họa tiết Dior Oblique\", \"Kiểu dáng Mũ Xô (Bucket Hat)\", \"Vành nhỏ (Small Brim)\", \"Màu trắng xám\"]','img/nonDior.webp'),
('nuoc-hoa','Nước Hoa Unisex Maison Francis Kurkdjian Baccarat Rouge 540 Extrait. Hương thơm sang trọng, nhóm hương hoa cỏ gỗ, độ lưu hương cực lâu.','[\"Phiên bản Extrait De Parfum\", \"Dung tích 200ml\", \"Hương hoa cỏ gỗ (Gourmand)\", \"Độ lưu hương rất lâu\"]','img/nuochoa.webp'),
('pc-gaming-hyte-y60','PC HYTE Y60 ULTRA WHITE. Vỏ case kính cường lực 3 mặt độc đáo. Cấu hình khủng với i7 13700K, RTX 4070 Super, tản nhiệt nước AIO, màu trắng tuyệt đẹp.','[\"Vỏ case HYTE Y60 (Kính 3 mặt)\", \"CPU i7 13700K\", \"GPU RTX 4070 Super 12GB\", \"Tản nhiệt nước AIO\", \"Build màu trắng (Ultra White)\"]','img/pc-hyte-y60.jpg'),
('pc-gaming-i7','PC Gaming i7 RTX 4070. Cấu hình mạnh mẽ với CPU Intel Core i7 thế hệ 13/14, card đồ họa RTX 4070, RAM 32GB, sẵn sàng cho mọi tựa game và công việc đồ họa.','[\"CPU Intel Core i7 Gen 13/14\", \"GPU NVIDIA RTX 4070\", \"32GB RAM DDR5\", \"Ổ cứng 1TB SSD NVMe\"]','img/pc.jpg'),
('playstation-5','Máy chơi game PlayStation 5. Ổ cứng SSD siêu tốc, tay cầm DualSense phản hồi xúc giác và đồ họa Ray Tracing cho trải nghiệm game thế hệ mới.','[\"Ổ cứng SSD siêu tốc\", \"Tay cầm DualSense\", \"Đồ họa Ray Tracing\", \"Hỗ trợ 4K 120Hz\"]','img/playgame.jpg'),
('power-bank-20000','Sạc dự phòng 20000mAh. Hỗ trợ sạc nhanh Power Delivery (PD) 20W, sạc đầy iPhone 15 trong thời gian ngắn. Tích hợp 2-3 cổng sạc tiện lợi.','[\"Dung lượng 20000mAh\", \"Sạc nhanh Power Delivery 20W\", \"Hỗ trợ Quick Charge 3.0\", \"Lõi pin Polymer cao cấp\"]','img/power.jpeg'),
('power-bank-25000','Pin dự phòng Anker 25.000mAh 165W. Công suất cực lớn, sạc được cho cả laptop (MacBook). Tích hợp cáp rút gọn tiện lợi, màn hình hiển thị thông tin.','[\"Dung lượng 25.000mAh\", \"Tổng công suất 165W\", \"Sạc được laptop\", \"Tích hợp cáp rút gọn\", \"Màn hình thông minh\"]','img/anker-powerbank.png'),
('quanao_01','Áo thun nam basic làm từ 100% cotton mềm mại, thoáng khí. Chất vải co giãn nhẹ, mang lại cảm giác thoải mái trong mọi hoạt động. Thiết kế đơn giản, dễ phối cùng quần jeans hoặc quần short, phù hợp để đi học, đi làm hay đi chơi.','[\"Cotton cao cấp, thấm hút tốt\",\"Form unisex dễ mặc\",\"Dễ phối đồ hàng ngày\"]','img/aothun.jpg'),
('quanao_02','Quần jeans nữ với thiết kế slimfit tôn dáng, màu xanh trẻ trung. Vải denim co giãn nhẹ giúp thoải mái khi vận động. Sản phẩm dễ phối với áo thun, áo sơ mi hay áo khoác, phù hợp cả đi chơi lẫn đi làm.','[\"Chất liệu denim bền chắc\",\"Màu xanh dễ phối đồ\",\"Co giãn nhẹ, ôm dáng đẹp\"]','img/quanjean.jpg'),
('quanao_03','Áo khoác hoodie unisex phong cách Hàn Quốc, chất liệu nỉ dày dặn, ấm áp vào mùa đông. Thiết kế trẻ trung với mũ trùm đầu rộng, phù hợp cho cả nam và nữ. Có thể mặc đi học, đi chơi hay tập thể thao ngoài trời.','[\"Chất liệu nỉ dày, ấm\",\"Form rộng thoải mái\",\"Có túi và mũ tiện lợi\"]','img/aokhoac.jpg'),
('quanao_04','Váy nữ dáng xòe nhẹ nhàng, chất liệu voan cao cấp mềm mại. Thiết kế trẻ trung, tôn dáng, mang lại sự tự tin cho người mặc. Phù hợp cho buổi tiệc, hẹn hò hoặc đi dạo phố.','[\"Chất liệu voan mát nhẹ\",\"Thiết kế dáng xòe nữ tính\",\"Dễ phối phụ kiện\"]','img/vay.jpg'),
('quanao_05','Áo sơ mi công sở thanh lịch, chất liệu cotton thoáng mát. Thiết kế cổ điển dễ phối cùng quần tây hoặc chân váy. Thích hợp cho môi trường làm việc, họp hành và cả đi dạo.','[\"Chất liệu cotton thoáng mát\",\"Form slimfit thanh lịch\",\"Dễ kết hợp trang phục\"]','img/aosomi.jpg'),
('quanao_06','Quần short nam chất liệu kaki mềm, thoáng khí và thấm hút mồ hôi tốt. Kiểu dáng năng động, phù hợp cho các hoạt động ngoài trời. Có thể phối cùng áo thun, áo polo hoặc sơ mi để tạo phong cách đa dạng.','[\"Chất liệu kaki bền\",\"Thoáng mát, nhẹ\",\"Phong cách năng động\"]','img/short.jpg'),
('quanao_07','Áo polo nam vải cá sấu thoáng mát, sang trọng nhưng vẫn trẻ trung. Thiết kế cổ bẻ, tay ngắn, phù hợp nhiều hoàn cảnh như đi làm, đi học hoặc đi chơi. Dễ phối với quần jeans, short hoặc kaki.','[\"Vải cá sấu thoáng khí\",\"Thiết kế cổ bẻ lịch sự\",\"Thích hợp nhiều hoàn cảnh\"]','img/polo.jpg'),
('quanao_08','Áo len nữ dáng ôm, giữ ấm cơ thể tốt trong mùa lạnh. Chất len mềm mịn, không gây ngứa, thoải mái khi mặc cả ngày. Phù hợp đi học, đi làm hoặc dạo phố mùa thu đông.','[\"Len mềm mại, không xù lông\",\"Giữ ấm tốt\",\"Phong cách nữ tính, trẻ trung\"]','img/aolen.jpg'),
('quanao_09','Quần tây nam lịch lãm, chất liệu vải cao cấp ít nhăn. Kiểu dáng slimfit giúp tôn dáng, thích hợp cho công sở hoặc dự tiệc. Có thể kết hợp với áo sơ mi, áo vest để tạo phong cách chuyên nghiệp.','[\"Vải cao cấp, ít nhăn\",\"Slimfit tôn dáng\",\"Phù hợp công sở, sự kiện\"]','img/quantay.jpg'),
('quanao_10','Áo khoác bomber phong cách trẻ trung, cá tính. Chất vải gió nhẹ, chống thấm tốt, phù hợp cả mùa thu và mùa đông. Dễ phối với quần jeans, jogger hoặc short.','[\"Chống thấm nhẹ\",\"Thiết kế unisex cá tính\",\"Thích hợp nhiều mùa\"]','img/bomber.jpg'),
('quanao_11','Áo blazer nữ thanh lịch, chất liệu tuyết mưa mềm mịn. Thiết kế hiện đại, dễ phối với chân váy hoặc quần tây. Thích hợp mặc đi làm, dự tiệc hoặc gặp gỡ đối tác.','[\"Chất vải tuyết mưa cao cấp\",\"Form hiện đại thanh lịch\",\"Thích hợp công sở, sự kiện\"]','img/blazer.jpg'),
('quanao_12','Áo thun nữ oversize phong cách đường phố, mang lại sự thoải mái tối đa. Chất liệu cotton co giãn, phù hợp đi chơi, đi học hoặc tập luyện. Phối hợp tốt với quần jean, short hoặc chân váy.','[\"Form rộng thoải mái\",\"Cotton co giãn tốt\",\"Phong cách streetwear\"]','img/thunoversize.jpg'),
('quanao_13','Áo măng tô nam phong cách châu Âu, vải dạ dày dặn giữ ấm tốt. Thiết kế dáng dài sang trọng, phù hợp với thời tiết se lạnh. Dễ kết hợp với áo len, sơ mi và quần tây.','[\"Chất liệu dạ cao cấp\",\"Giữ ấm tốt\",\"Phong cách sang trọng\"]','img/mangto.jpg'),
('quanao_14','Áo cardigan nữ dáng dài, chất liệu len mềm mại. Thiết kế đơn giản, nữ tính, dễ phối cùng váy hoặc quần jeans. Thích hợp cho mùa thu đông và cả mùa xuân se lạnh.','[\"Len mềm mại, thoải mái\",\"Dáng dài nữ tính\",\"Thích hợp nhiều mùa\"]','img/cardigan.jpg'),
('quanao_15','Áo khoác da nam cao cấp, thiết kế mạnh mẽ và cá tính. Chất liệu da mềm, bền đẹp, chống gió hiệu quả. Thích hợp đi chơi, đi phượt và cả khi đi làm.','[\"Da cao cấp, bền đẹp\",\"Chống gió tốt\",\"Phong cách cá tính, nam tính\"]','img/khoacda.jpg'),
('quat-dien','Quạt điện Panasonic. Quạt cây (hoặc quạt bàn) với 5 cánh, tạo làn gió mát tự nhiên. Động cơ bạc đạn hoạt động êm ái, bền bỉ.','[\"Thương hiệu Panasonic\", \"Động cơ bạc đạn (êm ái, bền bỉ)\", \"5 cánh quạt\", \"Nhiều tốc độ gió\"]','img/quat.jpg'),
('rtx-4080-super','Card đồ họa RTX 4080 Super 16GB. Kiến trúc Ada Lovelace mới nhất, hỗ trợ Ray Tracing và DLSS 3, chiến mọi tựa game AAA ở độ phân giải 4K.','[\"16GB GDDR6X VRAM\", \"Kiến trúc Ada Lovelace\", \"Hỗ trợ DLSS 3\", \"Ray Tracing thế hệ 3\"]','img/rtx.png'),
('samsung-z-fold-7','Samsung Galaxy Z Fold7 (2025). Màn hình gập bền bỉ hơn, camera ẩn dưới màn hình cải tiến, chip Snapdragon 8 Gen 4 (Giả định) và hỗ trợ S Pen.','[\"Màn hình gập Dynamic AMOLED 2X\", \"Hỗ trợ S Pen\", \"Chip Snapdragon 8 Gen 4 (Giả định)\", \"Camera ẩn dưới màn hình\"]','img/samsung-z-fold-7.jpg'),
('smart-tv-oled-55','Smart TV OLED 55 inch 4K. Trải nghiệm màu đen tuyệt đối và độ tương phản vô hạn. Hệ điều hành thông minh, âm thanh vòm Dolby Atmos.','[\"Công nghệ màn hình OLED\", \"Độ phân giải 4K\", \"Dolby Vision & Dolby Atmos\", \"Hệ điều hành WebOS/Tizen/Google TV\"]','img/tivi.jpg'),
('sony-playstation-vr2','Kính thực tế ảo Sony Playstation VR2 (PSVR 2). Dành riêng cho PS5. Màn hình OLED 4K HDR, theo dõi mắt, tay cầm Sense với phản hồi xúc giác.','[\"Dành riêng cho PS5\", \"Màn hình OLED 4K HDR\", \"Theo dõi mắt (Eye Tracking)\", \"Tay cầm Sense (Phản hồi xúc giác)\"]','img/ps-vr2.png'),
('tai-nghe-bluetooth','Trải nghiệm âm thanh sống động với tai nghe Bluetooth chống ồn chủ động. Thiết kế thoải mái, thời lượng pin dài, hoàn hảo cho việc di chuyển và làm việc.','[\"Chống ồn chủ động (ANC)\", \"Kết nối Bluetooth 5.2\", \"Thời lượng pin 24 giờ\", \"Driver 40mm\"]','img/tainghe.png'),
('tivi-samsung','Tivi Samsung Smart 4K 55 inch. Bộ xử lý Crystal 4K tối ưu hình ảnh, hệ điều hành Tizen thông minh, thiết kế 3 cạnh không viền sang trọng.','[\"Độ phân giải 4K\", \"Bộ xử lý Crystal 4K\", \"Hệ điều hành Tizen\", \"Thiết kế 3 cạnh không viền\"]','img/tivi-ss.png'),
('tu-lanh','Tủ lạnh Aqua 200L. Thiết kế 2 cánh, ngăn đá trên. Công nghệ Inverter tiết kiệm điện, hệ thống làm lạnh đa chiều giúp thực phẩm tươi lâu.','[\"Dung tích 200L\", \"Công nghệ Inverter tiết kiệm điện\", \"Làm lạnh đa chiều\", \"Ngăn đá trên\"]','img/tulanh.jpg'),
('tui-Balen','Túi Xách Tay Nữ Balenciaga Hourglass Small, phom dáng đồng hồ cát độc đáo. Chất liệu da bê cao cấp, logo \"B\" kim loại, màu đen huyền bí.','[\"Thiết kế Hourglass (Đồng hồ cát)\", \"Chất liệu da bê\", \"Logo B kim loại\", \"Size Small\"]','img/tuiBalen.webp'),
('tui-Coach','Túi Cầm Tay Nam Coach Small Travel Kit. Họa tiết Signature Canvas đặc trưng, màu đen xám. Dùng làm túi đựng đồ cá nhân khi du lịch hoặc cầm tay.','[\"Họa tiết Signature Canvas\", \"Màu Đen Xám (Charcoal/Black)\", \"Dành cho nam\", \"Dùng đựng đồ du lịch (Travel Kit)\"]','img/tuiCoach.webp'),
('tui-Gucci','Túi Xách Balenciaga x Gucci The Hacker 2WAY Bag. Sự kết hợp độc đáo giữa hai nhà mốt, họa tiết \"BB\" Balenciaga trên nền canvas GG của Gucci.','[\"Bộ sưu tập The Hacker Project\", \"Kết hợp họa tiết Balenciaga và Gucci\", \"Kiểu túi 2WAY (Xách tay & Đeo chéo)\", \"Phiên bản giới hạn\"]','img/tuiGucci.webp'),
('tui-MCM','Túi Đeo Chéo MCM Patricia, họa tiết Visetos-Print đặc trưng màu nâu (Cognac). Thiết kế cổ điển, khóa cài Laurel Lock, dây đeo tháo rời.','[\"Họa tiết Visetos-Print\", \"Màu Nâu (Cognac)\", \"Khóa Laurel Lock\", \"Dây đeo vai tháo rời\"]','img/tuiMCM.webp'),
('vong-tay-Van','Vòng Tay Van Cleef Mother Of Pearl, biểu tượng cỏ 4 lá may mắn. Chế tác từ vàng 18K và mặt xà cừ trắng tinh xảo, mang lại vẻ đẹp thanh lịch và sang trọng.','[\"Chất liệu Vàng 18K\", \"Mặt xà cừ (Mother of Pearl)\", \"Biểu tượng cỏ 4 lá Alhambra\", \"Thương hiệu Van Cleef & Arpels\"]','img/vongtayVan.webp'),
('xiaomi-14t-pro','Xiaomi 14T Pro. Cấu hình flagship, hợp tác camera với Leica, chip MediaTek Dimensity 9300+, sạc nhanh HyperCharge 120W.','[\"Camera hợp tác Leica\", \"Chip Dimensity 9300+\", \"Sạc nhanh 120W HyperCharge\", \"Màn hình AMOLED 1.5K 144Hz\"]','img/xiaomi-14t-pro.png'),
('xiaomi-air-puridier','Máy lọc không khí Xiaomi Air Purifier 4 Lite. Lọc hiệu quả bụi mịn PM2.5, khử mùi hôi. Hoạt động êm ái, điều khiển thông minh qua app Mi Home.','[\"Lọc bụi mịn PM2.5\", \"Lõi lọc 3 lớp HEPA\", \"Điều khiển qua app Mi Home\", \"Hoạt động êm ái\"]','img/xiaomi-air-purifier.png'),
('zflip-6','Samsung Galaxy Z Flip6 (2024). Điện thoại gập vỏ sò, màn hình ngoài lớn hơn (Flex Window), chip Snapdragon 8 Gen 3, camera 50MP.','[\"Thiết kế gập vỏ sò\", \"Màn hình ngoài Flex Window\", \"Chip Snapdragon 8 Gen 3\", \"Camera 50MP\"]','img/zflip-6.png');

UNLOCK TABLES;

/*Table structure for table `products` */

DROP TABLE IF EXISTS `products`;

CREATE TABLE `products` (
  `MaSP` varchar(100) NOT NULL,
  `TenSP` varchar(255) NOT NULL,
  `Sosao` decimal(3,1) DEFAULT NULL,
  `Solg` int DEFAULT NULL,
  `Giagoc` decimal(15,2) DEFAULT NULL,
  `Giaban` decimal(15,2) DEFAULT NULL,
  `Loai` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`MaSP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `products` */

LOCK TABLES `products` WRITE;

insert  into `products`(`MaSP`,`TenSP`,`Sosao`,`Solg`,`Giagoc`,`Giaban`,`Loai`) values 
('Airpods-pro-3-2025','Tai nghe Bluetooth Apple AirPods Pro 3 2025 Type-C | Chính hãng (MFHP4ZP/A)',4.8,2547,6790000.00,6290000.00,'dientu'),
('am-dun-sieu-toc','Ấm đun siêu tốc Philips',4.9,4567,690000.00,450000.00,'dogiadung'),
('apple-charger','Sạc nhanh Apple 20w USB-C chính hãng Apple Việt Nam',4.9,234,890000.00,520000.00,'dientu'),
('apple-watch-s10','Apple Watch Series 10',4.7,2134,10990000.00,10290000.00,'dientu'),
('apple-watch-s9','Apple Watch Series 9',4.7,2134,12490000.00,9990000.00,'sanphamphobien'),
('bep-dien-tu','Bếp điện từ Bluestone',4.8,2134,1590000.00,1290000.00,'dogiadung'),
('binh-nuoc-nong','Bình nước nóng Ferroli 15L',4.7,1892,2790000.00,2190000.00,'dogiadung'),
('bong-tai-Dior','Bông Tai Dior',4.7,67,230000000.00,32990000.00,'phukienthoitrang'),
('cai-ao-Chanel','Cài Áo Chanel CC Brooch Màu Vàng',4.5,876,24900000.00,17430000.00,'phukienthoitrang'),
('cai-ao-Dior','Cài Áo Nữ Dior Petit CD Brooch Màu Vàng Gold',4.8,876,15000000.00,14000000.00,'phukienthoitrang'),
('canon-eos-r5','Canon EOS R5 Mirrorless',4.9,123,95990000.00,89990000.00,'sanphamphobien'),
('day-chuyen-Van','Dây Chuyền Nữ Van Cleef & Arpels Vintage Alhambra Old Model Màu Đen',5.0,300,100000000.00,81000000.00,'phukienthoitrang'),
('dji-mini-4-pro','DJI Mini 4 Pro Drone',4.8,456,24990000.00,18990000.00,'sanphamphobien'),
('dong-ho-Van','Đồng Hồ Van Cleef & Arpels Lady Arpels Pont Des Amoureux Printemps',4.9,6,8596800000.00,8586800000.00,'phukienthoitrang'),
('galaxy-s24-ultra','Samsung Galaxy S24 Ultra',4.6,1567,32990000.00,24990000.00,'sanphamphobien'),
('galaxy-s25-ultra','Samsung Galaxy S25 Ultra 12GB 256GB',4.6,1567,33380000.00,27280000.00,'dientu'),
('gaming-chair-rgb','Ghế Gaming RGB Pro',4.5,876,6990000.00,3990000.00,'sanphamphobien'),
('gaming-keyboard','Bàn Phím Cơ Gaming RGB',4.9,3421,2990000.00,1990000.00,'sanphamphobien'),
('gaming-keyboard-aula-f75','Bàn phím cơ không dây AULA F75 đen',4.9,3421,1499000.00,1190000.00,'dientu'),
('gaming-mouse','Chuột Gaming Wireless',4.8,2876,1490000.00,990000.00,'sanphamphobien'),
('gaming-mouse-mchouse-g3','Chuột Gaming Wireless Mchouse G3',4.8,2876,1490000.00,990000.00,'dientu'),
('ghe-gaming','Ghế Gaming Ergonomic',4.4,712,4290000.00,3490000.00,'sanphamhot'),
('ipad-pro-m2','iPad Pro 12.9 inch M2',4.8,743,29990000.00,26990000.00,'sanphamphobien'),
('ipad-pro-m4','iPad Pro M4 11 inch Wifi 256GB | Chính hãng Apple Việt Nam',4.8,743,28990000.00,27390000.00,'dientu'),
('iphone-15-pro','iPhone 15 Pro 256GB',4.9,1234,32990000.00,28990000.00,'sanphamphobien'),
('iphone-17-pro','iPhone 17 Pro 256GB',4.9,1234,34990000.00,30990000.00,'dientu'),
('kep-toc-Chanel','Kẹp Tóc Chanel B21 Barrettes AB5651 B02818 Màu Vàng Gold',4.9,421,12990000.00,8443500.00,'phukienthoitrang'),
('khuyen-tai-Van','Khuyên Tai Nữ Van Cleef & Arpels Alhambra Vintage Earrings Onyx Yellow',4.9,67,112000000.00,95200000.00,'phukienthoitrang'),
('lac-co-Swa','Dây Chuyền Swarovski Dazzling Swan Necklace Multi-Colored Rose-Gold Tone Plated 5469989',4.8,456,4155000.00,2700000.00,'phukienthoitrang'),
('lac-tay-Ca','Cartier Juste Un Clou 3.5mm',4.8,23,111200000.00,110200000.00,'phukienthoitrang'),
('laptop-asus-nitro-v15','Laptop Gaming Acer Nitro V 15 ProPanel ANV15-41-R7APR5-7535HS/16GB/512GB PCIE/VGA',4.7,345,22990000.00,17490000.00,'dientu'),
('laptop-gaming','Laptop Gaming RTX 4060',4.6,642,25990000.00,22490000.00,'sanphamhot'),
('laptop-rog-strix','Laptop Gaming ROG Strix',4.7,345,42990000.00,35990000.00,'sanphamphobien'),
('lo-vi-song','Lò vi sóng Samsung 25L',4.4,1567,2250000.00,1850000.00,'dogiadung'),
('loa-jbl-flip6','Loa Bluetooth JBL Flip 6',4.8,4567,3490000.00,2990000.00,'sanphamphobien'),
('macbook-air-m3','MacBook Air M3 13 inch',4.7,856,34990000.00,29990000.00,'sanphamphobien'),
('macbook-pro-m4-pro','MacBook Pro 16 M4 Pro 14CPU 20GPU 48GB 512GB | Chính hãng Apple Việt Nam',4.7,856,74990000.00,73990000.00,'dientu'),
('may-giat','Máy giặt Toshiba 8kg',4.7,2890,9990000.00,6990000.00,'dogiadung'),
('may-hut-bui','Máy hút bụi Electrolux',4.9,943,3290000.00,2490000.00,'dogiadung'),
('may-loc-nuoc','Máy lọc nước Kangaroo',4.6,1234,4190000.00,3290000.00,'dogiadung'),
('may-say-toc','Máy sấy tóc Philips 2200W',4.5,3218,690000.00,550000.00,'dogiadung'),
('may-xay-sinh-to','Máy xay sinh tố Sunhouse',4.5,856,950000.00,690000.00,'dogiadung'),
('meta-quest-3','Meta Quest 3 VR Headset',4.6,234,14990000.00,12990000.00,'sanphamphobien'),
('mipham_01','Son Dior Rouge',4.3,125,1050000.00,850000.00,'mipham'),
('mipham_02','Kem Dưỡng Ẩm Laneige',5.0,5000,1200000.00,950000.00,'mipham'),
('mipham_03','Nước Hoa Chanel No.5',4.1,215,3150000.00,2650000.00,'mipham'),
('mipham_04','Serum Estee Lauder Advanced Night Repair',5.0,346,3200000.00,2950000.00,'mipham'),
('mipham_05','Sữa Rửa Mặt Cetaphil Gentle Skin',4.1,897,250000.00,220000.00,'mipham'),
('mipham_06','Kem Chống Nắng Anessa Perfect UV',4.2,245,890000.00,750000.00,'mipham'),
('mipham_07','Toner Innisfree Green Tea',4.5,3485,420000.00,320000.00,'mipham'),
('mipham_08','Phấn Nước Laneige Neo Cushion',4.0,215,1150000.00,950000.00,'mipham'),
('mipham_09','Son YSL Rouge Pur Couture',5.0,245,1100000.00,880000.00,'mipham'),
('mipham_10','Kem Dưỡng Ẩm Clinique Moisture Surge',4.6,59451,1350000.00,1150000.00,'mipham'),
('mipham_11','Nước Hoa Gucci Bloom',4.7,846,2750000.00,2350000.00,'mipham'),
('mipham_12','Serum The Ordinary Niacinamide 10%',4.8,1548,390000.00,320000.00,'mipham'),
('mipham_13','Sữa Rửa Mặt Hada Labo Gokujyun',4.9,155,190000.00,160000.00,'mipham'),
('mipham_14','Kem Chống Nắng Vichy Capital Soleil',4.3,122,520000.00,450000.00,'mipham'),
('mipham_15','Toner Thayers Witch Hazel Rose',4.5,154,330000.00,280000.00,'mipham'),
('mipham_16','Phấn Nước Maybelline Fit Me',4.6,1244,360000.00,290000.00,'mipham'),
('mipham_17','Son 3CE Velvet Lip Tint',3.1,155,390000.00,320000.00,'mipham'),
('mipham_18','Kem Dưỡng Ẩm CeraVe Moisturizing Cream',1.2,2154,410000.00,350000.00,'mipham'),
('mipham_19','Nước Hoa Dior Sauvage',3.2,12156,3250000.00,2950000.00,'mipham'),
('mipham_20','Serum Kiehl’s Midnight Recovery Concentrate',4.1,4154,1600000.00,1350000.00,'mipham'),
('monitor-4k-27','Màn Hình Gaming 4K 27inch',4.7,567,11990000.00,8990000.00,'sanphamphobien'),
('monitor-samsung-4k-27','Màn Hình Samsung Gaming 4K 27inch',4.7,567,11990000.00,8990000.00,'dientu'),
('mu-luoi-trai-Dior','Mũ Dior Adjustable Cap Màu Xanh Navy',4.7,345,25000000.00,18900000.00,'phukienthoitrang'),
('nhan-Bul','Bvlgari B.Zero1 18ct Rose Gold Black Ceramic 4 Band Diamond Edge Ring',4.9,234,171356470.00,119946283.00,'phukienthoitrang'),
('nhan-ca','Nhẫn Cartier Classic Trinity Chế Tác Vàng 18K Hong Kong Phối Màu Rộng 3.2mm - MiA Jewelry',4.7,134,37000000.00,34410000.00,'phukienthoitrang'),
('noi-com-dien','Nồi cơm điện Sharp 1.8L',4.7,1234,1090000.00,890000.00,'dogiadung'),
('non-Chanel','Nón Chanel',4.6,432,43000000.00,30100000.00,'phukienthoitrang'),
('non-Dior','Mũ Dior Oblique Small Brim Bucket Hat Màu Trắng Xám Size 57',5.0,567,25000000.00,19200000.00,'phukienthoitrang'),
('nuoc-hoa','Nước Hoa Unisex Maison Francis Kurkdjian Paris Baccarat Rouge 540 Extrait De Parfum 200ml',4.8,152,18000000.00,15990000.00,'phukienthoitrang'),
('pc-gaming-hyte-y60','PC HYTE Y60 ULTRA WHITE 13700K RTX 4070 Super 12GB ( ALL NEW )',4.8,167,55699000.00,50990000.00,'dientu'),
('pc-gaming-i7','PC Gaming i7 RTX 4070',4.8,167,49990000.00,39990000.00,'sanphamphobien'),
('playstation-5','PlayStation 5 Console',4.9,789,15990000.00,13990000.00,'sanphamphobien'),
('power-bank-20000','Power Bank 20000mAh',4.5,8765,799000.00,399000.00,'sanphamphobien'),
('power-bank-25000','Pin dự phòng Anker 25.000mAh 165W tích hợp cáp rút gọn A1695',4.5,8765,2490000.00,1890000.00,'dientu'),
('quanao_01','Áo thun nam basic',4.8,2547,150000.00,120000.00,'quanao'),
('quanao_02','Quần jeans nữ',4.9,1234,320000.00,280000.00,'quanao'),
('quanao_03','Áo khoác hoodie',4.7,856,450000.00,380000.00,'quanao'),
('quanao_04','Váy nữ thời trang',5.0,1567,420000.00,350000.00,'quanao'),
('quanao_05','Áo sơ mi',4.7,912,260000.00,220000.00,'quanao'),
('quanao_06','Quần short nam',4.6,678,200000.00,180000.00,'quanao'),
('quanao_07','Áo polo nam',4.9,1024,300000.00,250000.00,'quanao'),
('quanao_08','Áo len nữ',4.6,832,380000.00,320000.00,'quanao'),
('quanao_09','Quần tây nam',4.8,1004,420000.00,350000.00,'quanao'),
('quanao_10','Áo khoác bomber',4.5,650,500000.00,420000.00,'quanao'),
('quanao_11','Áo blazer nữ',4.9,723,550000.00,480000.00,'quanao'),
('quanao_12','Áo thun nữ oversize',4.6,1352,200000.00,150000.00,'quanao'),
('quanao_13','Áo măng tô nam',5.0,498,750000.00,650000.00,'quanao'),
('quanao_14','Áo cardigan nữ',4.7,1023,360000.00,300000.00,'quanao'),
('quanao_15','Áo khoác da nam',4.9,789,1000000.00,700000.00,'quanao'),
('quat-dien','Quạt điện Panasonic',4.6,1765,790000.00,590000.00,'dogiadung'),
('rtx-4080-super','RTX 4080 Super 16GB',4.9,234,32990000.00,29990000.00,'sanphamphobien'),
('samsung-z-fold-7','Samsung Galaxy Z Fold7 12GB 256GB',4.5,876,46990000.00,43990000.00,'dientu'),
('smart-tv-oled-55','Smart TV OLED 55inch 4K',4.6,1432,28990000.00,19990000.00,'sanphamphobien'),
('sony-playstation-vr2','Kính thực tế ảo Sony Playstation VR2 (CFI-ZVR1 G)',4.6,234,17890000.00,14990000.00,'dientu'),
('tai-nghe-bluetooth','Tai Nghe Bluetooth Chống Ồn',4.8,2547,1850000.00,1299000.00,'sanphamphobien'),
('tivi-samsung','Tivi Samsung Smart 4K 55 inch',4.5,523,15490000.00,12990000.00,'sanphamhot'),
('tu-lanh','Tủ lạnh Aqua 200L',4.8,3456,10990000.00,8490000.00,'dogiadung'),
('tui-Balen','Túi Xách Tay Nữ Balenciaga Hourgla Small Top Handle Bag 5935461QJ4M1000 Màu Đen',4.9,23,45000000.00,44990000.00,'phukienthoitrang'),
('tui-Coach','Túi Cầm Tay Nam Coach Small Travel Kit In Signature Canvas CAR15 Màu Đen Xám',4.5,459,3560000.00,3290000.00,'phukienthoitrang'),
('tui-Gucci','Túi Xách Tay Nữ Balenciaga x Gucci The Hacker 2WAY Bag Màu Xanh Đen',4.8,67,68000000.00,51500000.00,'phukienthoitrang'),
('tui-MCM','Túi Đeo Chéo MCM Patricia Visetos-Print Crossbody Bag Màu Nâu',4.9,789,19990000.00,18990000.00,'phukienthoitrang'),
('vong-tay-Van','Vòng Tay Van Cleef Mother Of Pearl',5.0,74,120000000.00,108000000.00,'phukienthoitrang'),
('xiaomi-14t-pro','Xiaomi 14T Pro 12GB-512GB',4.6,1432,17670000.00,14870000.00,'dientu'),
('xiaomi-air-puridier','Máy lọc không khí Xiaomi Air Purifier 4 Lite',4.9,123,2990000.00,1890000.00,'dientu'),
('zflip-6','Samsung Galaxy Z Flip6 12GB 256GB',4.8,456,28470000.00,21590000.00,'dientu');

UNLOCK TABLES;

/* Trigger structure for table `invoice_details` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `trg_invoice_details_after_insert_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `trg_invoice_details_after_insert_update` AFTER INSERT ON `invoice_details` FOR EACH ROW BEGIN
    UPDATE invoices
    SET TongTien = (
        SELECT IFNULL(SUM(SoLuong * DonGia), 0)
        FROM invoice_details
        WHERE MaHoaDon = NEW.MaHoaDon
    )
    WHERE MaHoaDon = NEW.MaHoaDon;
END */$$


DELIMITER ;

/* Trigger structure for table `invoice_details` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `trg_invoice_details_after_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `trg_invoice_details_after_update` AFTER UPDATE ON `invoice_details` FOR EACH ROW BEGIN
    UPDATE invoices
    SET TongTien = (
        SELECT IFNULL(SUM(SoLuong * DonGia), 0)
        FROM invoice_details
        WHERE MaHoaDon = NEW.MaHoaDon
    )
    WHERE MaHoaDon = NEW.MaHoaDon;
END */$$


DELIMITER ;

/* Trigger structure for table `invoice_details` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `trg_invoice_details_after_delete` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `trg_invoice_details_after_delete` AFTER DELETE ON `invoice_details` FOR EACH ROW BEGIN
    UPDATE invoices
    SET TongTien = (
        SELECT IFNULL(SUM(SoLuong * DonGia), 0)
        FROM invoice_details
        WHERE MaHoaDon = OLD.MaHoaDon
    )
    WHERE MaHoaDon = OLD.MaHoaDon;
END */$$


DELIMITER ;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
