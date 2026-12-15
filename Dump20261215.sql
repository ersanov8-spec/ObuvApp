-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: obuvvvapppppp
-- ------------------------------------------------------
-- Server version	8.4.6

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `Category_id` int NOT NULL,
  `Category_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Детская обувь'),(2,'Женская обувь'),(3,'Мужская обувь');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manufacturers`
--

DROP TABLE IF EXISTS `manufacturers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manufacturers` (
  `Manufacturer_id` int NOT NULL,
  `Manufacturer_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Manufacturer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manufacturers`
--

LOCK TABLES `manufacturers` WRITE;
/*!40000 ALTER TABLE `manufacturers` DISABLE KEYS */;
INSERT INTO `manufacturers` VALUES (1,'Малыш-Спорт'),(2,'Топ-Топ'),(3,'Лапушка'),(4,'Тёплые ножки'),(5,'Северята'),(6,'Весна'),(7,'Здоровый шаг'),(8,'Карапуз'),(9,'Маленький франт'),(10,'Барбари'),(11,'Твой комфорт'),(12,'Стиль и комфорт'),(13,'Кожевенные традиции'),(14,'Модный силуэт'),(15,'Азимут'),(16,'Берестов');
/*!40000 ALTER TABLE `manufacturers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order`
--

DROP TABLE IF EXISTS `order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order` (
  `Order_id` int NOT NULL,
  `Order_date` date NOT NULL,
  `User_id` int NOT NULL,
  PRIMARY KEY (`Order_id`),
  KEY `fk_order_user` (`User_id`),
  CONSTRAINT `fk_order_user` FOREIGN KEY (`User_id`) REFERENCES `users` (`User_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order`
--

LOCK TABLES `order` WRITE;
/*!40000 ALTER TABLE `order` DISABLE KEYS */;
INSERT INTO `order` VALUES (1,'2026-04-01',3),(2,'2026-04-02',5),(3,'2026-04-03',7),(4,'2026-04-03',9),(5,'2026-04-03',12),(6,'2026-05-04',14),(7,'2026-05-05',15),(8,'2026-05-07',17),(9,'2026-05-08',20),(10,'2026-05-08',17);
/*!40000 ALTER TABLE `order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orderitem`
--

DROP TABLE IF EXISTS `orderitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orderitem` (
  `Order_id` int NOT NULL,
  `Product_id` int DEFAULT NULL,
  `Size_value` int DEFAULT NULL,
  `Quantity` int DEFAULT NULL,
  `Price` int DEFAULT NULL,
  PRIMARY KEY (`Order_id`),
  UNIQUE KEY `Order_id_UNIQUE` (`Order_id`),
  KEY `fk_orderitem_product` (`Product_id`),
  CONSTRAINT `fk_orderitem_product` FOREIGN KEY (`Product_id`) REFERENCES `products` (`Product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orderitem`
--

LOCK TABLES `orderitem` WRITE;
/*!40000 ALTER TABLE `orderitem` DISABLE KEYS */;
INSERT INTO `orderitem` VALUES (1,1,25,1,2190),(2,2,34,1,2490);
/*!40000 ALTER TABLE `orderitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `Product_id` int NOT NULL,
  `Category_id` int DEFAULT NULL,
  `Subcategory_id` int DEFAULT NULL,
  `Manufacturer_id` int DEFAULT NULL,
  `Product_name` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Composition` varchar(255) DEFAULT NULL,
  `Price` int DEFAULT NULL,
  `Size_id` int DEFAULT NULL,
  PRIMARY KEY (`Product_id`),
  KEY `fk_product_category` (`Category_id`),
  KEY `fk_product_subcategory` (`Subcategory_id`),
  KEY `fk_product_manufacturer` (`Manufacturer_id`),
  CONSTRAINT `fk_product_category` FOREIGN KEY (`Category_id`) REFERENCES `category` (`Category_id`),
  CONSTRAINT `fk_product_manufacturer` FOREIGN KEY (`Manufacturer_id`) REFERENCES `manufacturers` (`Manufacturer_id`),
  CONSTRAINT `fk_product_subcategory` FOREIGN KEY (`Subcategory_id`) REFERENCES `subcategory` (`Subcategory_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,1,1,'Кроссовки детские «Звёздочка» экокожа','1.jpg','Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск','Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ',2190,1),(2,1,1,2,'Кроссовки детские «Гонщик» экокожа','2.jpg','Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)',2490,2),(3,1,1,3,'Кроссовки детские «Радуга» экокожа перфорированная','3.jpg','Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда','Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА',1990,3),(4,1,2,4,'Сапожки детские «Снежинка» зимние на меху','4.jpg','Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск','Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)',3490,4),(5,1,2,5,'Сапожки детские «Медвежонок» демисезонные непромокаемые','5.jpg','Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск','Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина',3190,5),(6,1,2,6,'Сапожки детские «Принцесса» кожаные','6.jpg','Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула','Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан',4290,6),(7,1,3,7,'Сандалии детские «Пчёлка» ортопедические летние','7.jpg','Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж','Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук',2790,7),(8,1,3,8,'Сандалии детские «Морячок» текстильные с фиксатором','8.jpg','Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар','Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая',1690,3),(9,1,4,9,'Туфли детские «Бантик» лаковые праздничные','9.jpg','Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва','Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан',2390,7),(10,2,2,10,'Сапоги зимние натуральная кожа','10.jpg','Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина',25000,8),(11,2,2,10,'Сапоги осенние натуральная кожа','11.jpg','Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР',15000,8),(12,2,2,11,'Сапоги трубы демисезонные замшевые','12.jpg','Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль','Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина',17000,8),(13,2,3,12,'Босоножки «Песчаный берег» коричневые','13.jpg','Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа',7500,9),(14,2,3,13,'Женские босоножки «Черный кофе» со скульптурным каблуком','14.jpg','Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка','Верх — кожа собственного производства, подкладка — кожа; подошва: резина',5600,10),(15,2,3,14,'Босоножки женские «Летний бриз»',NULL,'Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома','Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа',7130,9),(16,2,4,14,'Демисезонные туфли натуральная кожа','16.jpg','Комфортные лаконичные лодочки, классический дизайн с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома','Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина',12340,8),(17,2,4,13,'Туфли женские натуральная кожа с металлическими вставками','17.jpg','Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка','Верх — натуральная телячья кожа, металлическая пряжка, подкладка и стелька — натуральная овечья кожа, подошва — резина',7757,9),(18,2,4,12,'Туфли классические лодочки натуральная кожа','18.jpg','Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит',7550,11),(19,2,1,2,'Кроссовки белые с оранжевым и красным','19.jpg','Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина',9450,12),(20,2,1,2,'Кроссовки летние кожаные','20.jpg','Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик',8565,12),(21,2,1,12,'Кроссовки кожаные','21.jpg','Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан',8765,11),(22,2,1,12,'Кроссовки «Стиль и комфорт»','22.jpg','Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ',7795,12),(23,3,1,15,'Кроссовки для бега «Драйв»','23.jpg','Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург','Верх — сетка, подкладка — текстиль, подошва — резина',6550,13),(24,3,1,15,'Кроссовки «Азимут Бег»','24.jpg','Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург','Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина',7890,15),(25,3,1,2,'Кроссовки','25.jpg','Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина',9567,15),(26,3,4,10,'Черные туфли в классическом стиле — база для деловых образов','26.jpg','Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина',24569,16),(27,3,4,16,'Туфли мужские светлые классика демисезонные','27.jpg','Туфли на низком каблуке кожаные','Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП',10155,17),(28,3,4,16,'Туфли из натуральной кожи','28.jpg','Модель выполнена из натуральной кожи, на резиновой подошве, поддерживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва','Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина',25625,15),(29,3,5,10,'Ботинки мужские демисезонные','29.jpg','Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва','Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал',21500,18),(30,3,5,13,'Ботинки черные из натуральной кожи','30.jpg','Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка','Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит',14567,18),(31,3,5,10,'Ботинки зимние классические','31.jpg','Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП',15670,18),(32,1,1,1,'qweryt',NULL,'qweryuosd','asdfg',123456,NULL),(33,3,4,15,'yuiop[','31fba313-1c0e-43d9-b73c-9a185919c3bf.jpg','qweqrtreyer','hkjsdf;',4654654,NULL);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productstock`
--

DROP TABLE IF EXISTS `productstock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productstock` (
  `Product_id` int NOT NULL,
  `Size_value` decimal(4,1) NOT NULL,
  `Quantity` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Product_id`,`Size_value`),
  CONSTRAINT `fk_stock_product` FOREIGN KEY (`Product_id`) REFERENCES `products` (`Product_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productstock`
--

LOCK TABLES `productstock` WRITE;
/*!40000 ALTER TABLE `productstock` DISABLE KEYS */;
INSERT INTO `productstock` VALUES (1,20.0,20),(1,21.0,20),(1,22.0,20),(1,23.0,20),(1,24.0,20),(1,25.0,20),(1,26.0,20),(1,27.0,20),(1,28.0,20),(1,29.0,20),(1,30.0,20),(1,31.0,20),(2,33.0,1),(2,34.0,1),(3,19.0,30),(3,20.0,30),(3,25.0,30),(3,26.0,30),(4,19.0,15),(4,20.0,15),(4,26.0,15),(4,30.0,15),(4,32.0,15),(5,21.0,5),(5,26.0,5),(6,27.0,4),(6,28.0,4),(6,29.0,4),(7,21.0,3),(7,22.0,3),(7,23.0,3),(7,24.0,3),(8,27.0,7),(8,28.0,7),(8,29.0,7),(8,30.0,7),(9,18.0,7),(9,19.0,7),(9,20.0,7),(9,21.0,7),(9,22.0,7),(9,23.0,7),(10,36.0,12),(10,37.0,12),(11,39.0,2),(11,40.0,2),(12,37.0,5),(12,39.0,5),(12,40.0,5),(12,41.0,5),(13,36.0,10),(13,37.0,10),(13,38.0,10),(13,39.0,10),(13,40.0,10),(14,35.0,3),(15,37.0,23),(15,39.0,23),(15,40.0,23),(16,36.0,25),(16,37.0,25),(16,38.0,25),(16,39.0,25),(16,40.0,25),(16,41.0,25),(17,36.0,2),(17,38.0,2),(17,39.0,2),(17,40.0,2),(18,35.0,9),(18,36.0,9),(18,39.0,9),(19,35.0,3),(19,36.0,3),(20,37.0,5),(20,37.5,5),(20,38.0,5),(20,38.5,5),(21,35.0,16),(21,36.0,16),(21,37.0,16),(21,38.0,16),(21,39.0,16),(21,40.0,16),(22,35.0,3),(22,38.0,3),(23,41.5,18),(23,42.0,18),(23,42.5,18),(23,43.0,18),(23,44.0,18),(23,45.0,18),(24,35.0,50),(24,36.0,50),(24,36.5,50),(24,37.0,50),(24,37.5,50),(24,38.0,50),(24,38.5,50),(24,39.0,50),(24,39.5,50),(24,40.0,50),(24,41.0,50),(24,42.0,50),(24,43.0,50),(24,44.0,50),(24,45.0,50),(25,41.0,1),(25,42.0,1),(25,44.0,1),(26,40.0,23),(26,41.0,23),(26,42.0,23),(26,43.0,23),(26,44.0,23),(26,45.0,23),(27,42.0,15),(27,43.0,15),(27,44.0,15),(28,44.0,2),(29,41.0,3),(29,42.0,3),(30,40.0,20),(30,42.0,20),(30,44.0,20),(31,42.0,30),(31,44.0,30),(31,45.0,30);
/*!40000 ALTER TABLE `productstock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `Role_id` int NOT NULL,
  `Role_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Администратор'),(2,'Менеджер'),(3,'Авторизованный пользователь');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sizevalue`
--

DROP TABLE IF EXISTS `sizevalue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sizevalue` (
  `Size_id` int NOT NULL,
  `Size_value` decimal(4,1) NOT NULL,
  PRIMARY KEY (`Size_id`,`Size_value`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sizevalue`
--

LOCK TABLES `sizevalue` WRITE;
/*!40000 ALTER TABLE `sizevalue` DISABLE KEYS */;
INSERT INTO `sizevalue` VALUES (1,20.0),(1,21.0),(1,22.0),(1,23.0),(1,24.0),(1,25.0),(1,26.0),(1,27.0),(1,28.0),(1,29.0),(1,30.0),(1,31.0),(2,22.0),(2,23.0),(2,24.0),(2,25.0),(2,26.0),(2,27.0),(2,28.0),(2,29.0),(2,30.0),(2,31.0),(2,32.0),(2,33.0),(2,34.0),(3,19.0),(3,20.0),(3,21.0),(3,22.0),(3,23.0),(3,24.0),(3,25.0),(3,26.0),(3,27.0),(3,28.0),(3,29.0),(3,30.0),(4,19.0),(4,20.0),(4,21.0),(4,22.0),(4,23.0),(4,24.0),(4,25.0),(4,26.0),(4,27.0),(4,28.0),(4,29.0),(4,30.0),(4,32.0),(5,21.0),(5,22.0),(5,23.0),(5,24.0),(5,25.0),(5,26.0),(5,27.0),(5,28.0),(5,29.0),(5,30.0),(5,32.0),(5,33.0),(6,18.0),(6,19.0),(6,20.0),(6,21.0),(6,22.0),(6,23.0),(6,24.0),(6,25.0),(6,26.0),(6,27.0),(6,28.0),(6,29.0),(7,18.0),(7,19.0),(7,20.0),(7,21.0),(7,22.0),(7,23.0),(7,24.0),(7,25.0),(7,26.0),(7,27.0),(7,28.0),(8,36.0),(8,37.0),(8,38.0),(8,39.0),(8,40.0),(8,41.0),(9,36.0),(9,37.0),(9,38.0),(9,39.0),(9,40.0),(10,35.0),(10,36.0),(10,37.0),(10,38.0),(10,39.0),(11,35.0),(11,36.0),(11,37.0),(11,38.0),(11,39.0),(11,40.0),(12,35.0),(12,36.0),(12,36.5),(12,37.0),(12,37.5),(12,38.0),(12,38.5),(12,39.0),(12,39.5),(12,40.0),(13,39.0),(13,39.5),(13,40.0),(13,40.5),(13,41.0),(13,41.5),(13,42.0),(13,42.5),(13,43.0),(13,44.0),(13,45.0),(14,35.0),(14,36.0),(14,36.5),(14,37.0),(14,37.5),(14,38.0),(14,38.5),(14,39.0),(14,39.5),(14,40.0),(14,41.0),(14,42.0),(14,43.0),(14,44.0),(14,45.0),(15,41.0),(15,42.0),(15,43.0),(15,44.0),(16,40.0),(16,41.0),(16,42.0),(16,43.0),(16,44.0),(16,45.0),(17,40.0),(17,41.0),(17,42.0),(17,43.0),(17,44.0),(18,39.0),(18,40.0),(18,41.0),(18,42.0),(18,43.0),(18,44.0),(18,45.0);
/*!40000 ALTER TABLE `sizevalue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subcategory`
--

DROP TABLE IF EXISTS `subcategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subcategory` (
  `Subcategory_id` int NOT NULL,
  `Subcategory_name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`Subcategory_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subcategory`
--

LOCK TABLES `subcategory` WRITE;
/*!40000 ALTER TABLE `subcategory` DISABLE KEYS */;
INSERT INTO `subcategory` VALUES (1,'Крассовки'),(2,'Сапоги'),(3,'Басоножки'),(4,'Туфли'),(5,'Ботинки');
/*!40000 ALTER TABLE `subcategory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `User_id` int NOT NULL,
  `Login` varchar(255) DEFAULT NULL,
  `Password` varchar(255) DEFAULT NULL,
  `Fisrt_name` varchar(255) DEFAULT NULL,
  `Last_name` varchar(255) DEFAULT NULL,
  `Middle_name` varchar(255) DEFAULT NULL,
  `Role_id` int DEFAULT NULL,
  PRIMARY KEY (`User_id`),
  KEY `fk_user_role` (`Role_id`),
  CONSTRAINT `fk_user_role` FOREIGN KEY (`Role_id`) REFERENCES `roles` (`Role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'isivanov','1','Иван','Иванов','Сергеевич',1),(2,'papetrov','2','Пётр','Петров','Алексеевич',2),(3,'asidorova','3','Анна','Сидорова','Дмитриевна',3),(4,'ekuznetsova','4','Екатерина','Кузнецова','Андреевна',2),(5,'dsmirnov','5','Дмитрий','Смирнов','Владимирович',3),(6,'apopov','6','Алексей','Попов','Николаевич',1),(7,'ovasileva','7','Ольга','Васильева','Игоревна',3),(8,'psokolov','8','Павел','Соколов','Викторович',2),(9,'tmikhailova','9','Татьяна','Михайлова','Юрьевна',3),(10,'nnovikova','10','Наталья','Новикова','Сергеевна',2),(11,'afedorov','11','Андрей','Фёдоров','Максимович',1),(12,'smorozov','12','Сергей','Морозов','Павлович',3),(13,'jvolkova','13','Юлия','Волкова','Александровна',2),(14,'aalekseev','14','Артём','Алексеев','Евгеньевич',3),(15,'ilebedeva','15','Ирина','Лебедева','Владимировна',3),(16,'negorov','16','Никита','Егоров','Денисович',2),(17,'epavlova','17','Елена','Павлова','Петровна',3),(18,'rkozlov','18','Роман','Козлов','Олегович',1),(19,'vstepanova','19','Виктория','Степанова','Романовна',2),(20,'vnikolaev','20','Владимир','Николаев','Иванович',3),(21,'Admin','1','Эрсан','Степанов','Владимирович',1);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-15 11:34:05
