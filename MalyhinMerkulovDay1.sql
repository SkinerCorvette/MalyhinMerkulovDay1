-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: cfif31.ru    Database: ISPr25-21_MalykhinID_pzimport
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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
-- Table structure for table `AdditionalConditions`
--

DROP TABLE IF EXISTS `AdditionalConditions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdditionalConditions` (
  `id_AdditionalConditions` int NOT NULL AUTO_INCREMENT,
  `Conditions` varchar(45) NOT NULL,
  `TypeOfConditionID` int NOT NULL,
  `Sum` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_AdditionalConditions`),
  KEY `from add to type_idx` (`TypeOfConditionID`),
  CONSTRAINT `from add to type` FOREIGN KEY (`TypeOfConditionID`) REFERENCES `TypeOfCondition` (`id_TypeOfCondition`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `AdditionalConditions`
--

LOCK TABLES `AdditionalConditions` WRITE;
/*!40000 ALTER TABLE `AdditionalConditions` DISABLE KEYS */;
INSERT INTO `AdditionalConditions` VALUES (1,'НДС',1,0.13),(2,'Выполнение нормы',2,1200.00),(3,'Выработка 130 часов в месяц',3,5000.00),(4,'Молодой эксперт',2,1400.00),(5,'Нетрезвый вид',4,3800.00),(6,'Новогодняя премия',3,3000.00),(7,'Обслуживание банкета',2,720.00),(8,'Пошутил смешнее директора',4,100.00),(9,'Отрицательный отзыв',4,50.00),(10,'Премия \"Приведи друга\"',3,1800.00),(11,'Премия надежности',3,3000.00),(12,'Разбитая посуда',4,150.00),(13,'Сверхнагрузка',2,350.00),(14,'Хорошие отзывы',2,620.00),(15,'Отвлек внимание от пьяного директора',2,500.00),(16,'Опоздание на смену',4,1500.00);
/*!40000 ALTER TABLE `AdditionalConditions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Advances`
--

DROP TABLE IF EXISTS `Advances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Advances` (
  `id_Advances` int NOT NULL AUTO_INCREMENT,
  `PaymentID` int NOT NULL,
  `AdvancesDate` date NOT NULL,
  `Sum` decimal(10,2) NOT NULL,
  `Percent` decimal(5,2) NOT NULL,
  PRIMARY KEY (`id_Advances`),
  KEY `id_advances_idx` (`PaymentID`),
  CONSTRAINT `from adv to pay` FOREIGN KEY (`PaymentID`) REFERENCES `Payments` (`id_Payments`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Advances`
--

LOCK TABLES `Advances` WRITE;
/*!40000 ALTER TABLE `Advances` DISABLE KEYS */;
INSERT INTO `Advances` VALUES (1,1,'2023-06-26',42037.00,0.40),(2,2,'2023-06-26',42374.00,0.50),(3,3,'2023-06-26',32286.00,0.50),(4,4,'2023-06-26',34821.00,0.50),(5,5,'2023-06-26',24378.00,0.40),(6,6,'2023-06-26',64000.00,0.40),(7,7,'2023-06-26',42173.00,0.40),(8,8,'2023-06-26',31199.00,0.40),(9,9,'2023-06-26',28845.00,0.50),(10,10,'2023-06-26',40433.00,0.35),(11,11,'2023-06-26',33440.00,0.40),(12,12,'2023-06-26',64000.00,0.35),(13,13,'2023-07-26',36032.00,0.40),(14,14,'2023-07-26',35532.00,0.40),(15,15,'2023-07-26',26335.00,0.35),(16,16,'2023-07-26',41069.00,0.35),(17,17,'2023-07-26',42612.00,0.40),(18,18,'2023-07-26',37555.00,0.35),(19,19,'2023-07-26',28517.00,0.35),(20,20,'2023-07-26',31275.00,0.50),(21,21,'2023-07-26',28828.00,0.50),(22,22,'2023-07-26',28562.00,0.50),(23,23,'2023-07-26',36709.00,0.50),(24,24,'2023-07-26',36390.00,0.35),(25,25,'2023-07-26',27083.00,0.40),(26,26,'2023-07-26',42145.00,0.40),(27,27,'2023-08-26',39199.00,0.40),(28,28,'2023-08-26',29164.00,0.40),(29,29,'2023-08-26',33305.00,0.40),(30,30,'2023-08-26',27944.00,0.40),(31,31,'2023-08-26',37070.00,0.50),(32,32,'2023-08-26',64000.00,0.50),(33,33,'2023-08-26',27029.00,0.40),(34,34,'2023-08-26',25739.00,0.40),(35,35,'2023-08-26',29908.00,0.40),(36,36,'2023-08-26',40844.00,0.40),(37,37,'2023-08-26',35840.00,0.40),(38,38,'2023-08-26',31774.00,0.35);
/*!40000 ALTER TABLE `Advances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Change`
--

DROP TABLE IF EXISTS `Change`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Change` (
  `id_Change` int NOT NULL AUTO_INCREMENT,
  `ChangeName` varchar(45) NOT NULL,
  PRIMARY KEY (`id_Change`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Change`
--

LOCK TABLES `Change` WRITE;
/*!40000 ALTER TABLE `Change` DISABLE KEYS */;
INSERT INTO `Change` VALUES (1,'8:00-12:00'),(2,'8:00-20:00'),(3,'12:00-16:00'),(4,'16:00-20:00');
/*!40000 ALTER TABLE `Change` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Payments`
--

DROP TABLE IF EXISTS `Payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Payments` (
  `id_Payments` int NOT NULL AUTO_INCREMENT,
  `StaffID` int NOT NULL,
  `ConditionID` int NOT NULL,
  PRIMARY KEY (`id_Payments`),
  KEY `id_sotrudnik_idx` (`StaffID`),
  KEY `id_conditions_idx` (`ConditionID`),
  CONSTRAINT `from payment to add` FOREIGN KEY (`ConditionID`) REFERENCES `AdditionalConditions` (`id_AdditionalConditions`),
  CONSTRAINT `from payment to staff` FOREIGN KEY (`StaffID`) REFERENCES `Staff` (`id_Staff`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Payments`
--

LOCK TABLES `Payments` WRITE;
/*!40000 ALTER TABLE `Payments` DISABLE KEYS */;
INSERT INTO `Payments` VALUES (1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10),(11,11,11),(12,12,12),(13,13,13),(14,14,14),(15,15,15),(16,16,16),(17,17,1),(18,18,2),(19,19,3),(20,20,4),(21,21,5),(22,22,6),(23,23,7),(24,24,8),(25,25,9),(26,26,10),(27,27,11),(28,28,12),(29,29,13),(30,30,14),(31,31,15),(32,32,16),(33,33,1),(34,34,2),(35,35,3),(36,36,4),(37,37,5),(38,38,6);
/*!40000 ALTER TABLE `Payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PersonalInfo`
--

DROP TABLE IF EXISTS `PersonalInfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PersonalInfo` (
  `id_PersonalInfo` int NOT NULL AUTO_INCREMENT,
  `Surname` varchar(100) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Patronymic` varchar(100) NOT NULL,
  `DateOfBirth` date NOT NULL,
  `Phone` bigint NOT NULL,
  `HealthBook` varchar(45) NOT NULL,
  PRIMARY KEY (`id_PersonalInfo`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PersonalInfo`
--

LOCK TABLES `PersonalInfo` WRITE;
/*!40000 ALTER TABLE `PersonalInfo` DISABLE KEYS */;
INSERT INTO `PersonalInfo` VALUES (1,'Корчагина ','Ольга ','Семёновна','1997-02-18',79277766654,'88375594'),(2,'Исаев ','Захар',' Константинович','1998-07-16',79279365662,'44615013'),(3,'Лапшина ',' Валерия','Константиновна','1997-01-11',79278218474,'68194452'),(4,'Козлов',' Макар ','Артёмович','1998-02-21',79271380604,'15583310'),(5,'Зайцев ','Константин','Васильевич','1996-02-05',79277103747,'60475936'),(6,'Некрасова ','Вероника',' Ивановна','1994-03-24',79277423049,'38829400'),(7,'Волков ',' Николай','Кириллович','1996-04-26',79277171812,'55666124'),(8,'Снегирев ','Даниил ','Иванович','1993-02-22',79274001055,'66662700'),(9,'Гуров ','Владимир ','Никитич','2000-07-29',79276524091,'93046838'),(10,'Литвинов ','Олег',' Артёмович','1999-05-05',79273414913,'89824391'),(11,'Пименова ','Дарья','Григорьевна','1996-06-24',79272081101,'45460136'),(12,'Калугин ','Артемий',' Демидович','1997-12-03',79271282830,'74346741'),(13,'Савельева ','Анна','Алексеевна','1993-10-20',79279399207,'25204286'),(14,'Богданов ','Фёдор','Александрович','1999-07-19',79275904041,'25826373'),(15,'Соколов ','Владимир','Мирославович','2000-03-28',79274956072,'96037771'),(16,'Соловьев ','Михаил','Максимович','2000-05-03',79270138443,'55698128'),(17,'Демина ','Аделя','Дмитриевна','1993-08-12',79277230307,'57229811'),(18,'Дружинина','Алёна','Давидовна','1996-06-26',79279830244,'49988581'),(19,'Фролова ','Виктория ','Давидовна','1997-12-10',79274024756,'69505065'),(20,'Куликов ','Владислав',' Михайловна','1999-04-12',79276050594,'87742475'),(21,'Бочарова ','Арина',' Ярославовна','1998-10-08',79271734803,'56511509'),(22,'Руднева ',' Виктория ',' Михайловна','2000-10-13',89278690136,'68594555'),(23,'Костина ','Юлия','Олеговна','1994-08-11',79274901479,'52651325'),(24,'Николаева ','Варвара','Дмитриевна','1999-01-25',79277512465,'72118879'),(25,'Анисимов ',' Владимир','Дмитриевич','2000-12-13',79273902940,'20966726'),(26,'Ильин ','Даниэль ',' Артёмович','1998-01-18',79271982358,'81787052'),(27,'Еремин ','Фёдор ','Михайлович','1995-12-07',79274998689,'85752074'),(28,'Марков ','Олег ','Сергеевич','1995-03-20',79273077723,'52855842'),(29,'Герасимова ',' Елизавета','Дмитриевна','2000-08-09',79271331839,'14142221'),(30,'Тимофеева ','Алиса','Александровна','1996-11-08',79273727204,'26245710'),(31,'Ефремов ','Владимир','Львович','1996-03-10',79270356251,'17403788'),(32,'Коротков ',' Владислав ',' Константинович','1996-01-06',79276823064,'73424939'),(33,'Федотов ',' Лев','Степанович','1993-11-02',79279748137,'61363087'),(34,'Воробьев ','Владимир ','Даниилович','1997-02-23',79271923961,'59660401'),(35,'Смирнова ',' Кира','Савельевна','1994-02-13',79270662278,'80607959'),(36,'Ананьев ',' Григорий','Максимович','1995-02-23',79276017759,'43369496'),(37,'Павлова ','Аглая',' Яковлевна','1994-01-07',79273455720,'94650516'),(38,'Малышев ','Леонид ','Маркович','1999-06-10',79271221931,'67745706'),(39,'Горшков ','Тимофей','Максимович','1993-01-24',79270822601,'15446982'),(40,'Макаров ',' Матвей',' Платонович','1994-07-17',79271298895,'32512988'),(41,'Глушкова ',' Валерия','Николаевна','1998-05-31',79273161370,'49706480'),(42,'Горшкова ','Валерия','Артуровна','1994-07-14',79279268688,'61711976'),(43,'Андреев ',' Марк','Артёмович','1996-07-15',79277104216,'64857109'),(44,'Громова ','Вера ','Львовна','2000-03-28',79273622683,'81042172'),(45,'Дьяконова',' Мария ','Семёновна','1996-03-09',89279013718,'21837919'),(46,'Лосева ','Анастасия ','Тимофеевна','1999-06-15',79274561358,'66634148'),(47,'Виноградов',' Александр',' Ильич','1996-07-20',79276858012,'59999710'),(48,'Белоусов ','Никита ','Евгеньевич','1993-04-05',79278454395,'38210394'),(49,'Павлов ',' Пётр','Даниэльевич','1998-05-09',89270668845,'85195861'),(50,'Кузнецова ',' Екатерина ',' Кирилловна','1995-07-21',79279253744,'76072961'),(51,'Климова ','Ксения ','Артёмовна','1997-09-27',79273923147,'43936767'),(52,'Золотова ',' Вера','Ярославовна','1998-05-27',79279342295,'62165835'),(53,'Чернова ','Варвара ','Владимировна','1998-07-18',79276225679,'11629237'),(54,'Воробьева ','Кристина',' Романовна','1995-11-15',79270487921,'23728012'),(55,'Сорокин ',' Степан','Владиславович','1993-01-04',79272353733,'88479090'),(56,'Смирнова ',' Таисия ','Денисовна','1998-06-30',79276808862,'84125388'),(57,'Попова ','София ',' Саввична','1998-01-02',79278404209,'11064436'),(58,'Иванов ','Владислав','Иванович','1998-01-31',79274804116,'37406343'),(59,'Кольцов ',' Даниил','Тихонович','1997-10-26',79274262599,'53322744'),(60,'Ковалева ','Полина','Александровна','2000-12-01',79277906530,'73004201'),(61,'Никифоров ',' Савелий ','Артёмович','2000-04-12',79277180172,'45379119'),(62,'Родионова ',' Ника','Артёмовна','1996-03-08',79276207470,'44179501'),(63,'Аксенов ','Роман','Матвеевич','1999-01-16',79279605606,'75293504'),(64,'Большаков ','Данила','Ярославович','1999-06-25',79279705018,'34109736'),(65,'Калинин ',' Кирилл','Матвеевич','1997-04-15',79273684411,'48523940'),(66,'Павловский ',' Вячеслав ','Фёдорович','1998-07-28',89274188987,'18875608'),(67,'Вешнякова ',' Полина','Максимовна','1993-03-27',79275732706,'68462982'),(68,'Кочетов ','Тимофей','Альбертович','1995-09-30',79278629817,'55520473'),(69,'Шульгин ','Давид','Олегович','1999-07-23',79278662774,'77868986'),(70,'Семенова ','Дарина','Ярославовна','1996-10-15',79279208177,'56552409'),(71,'Колесова ',' Арина','Максимовна','1997-03-28',79275182240,'98884446'),(72,'Гончарова ','Юлия','Кирилловна','1994-01-30',79271290371,'94871568'),(73,'Новиков ','Тимофей','Иванович','1995-02-19',89273850592,'56022688'),(74,'Кузнецова ','Мария ','Георгиевна','1993-03-31',79271332019,'28998887'),(75,'Цветкова  ','Василиса','Никитична','1998-07-07',79272784285,'21971358');
/*!40000 ALTER TABLE `PersonalInfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Post`
--

DROP TABLE IF EXISTS `Post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Post` (
  `id_Post` int NOT NULL AUTO_INCREMENT,
  `PostName` varchar(45) NOT NULL,
  PRIMARY KEY (`id_Post`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Post`
--

LOCK TABLES `Post` WRITE;
/*!40000 ALTER TABLE `Post` DISABLE KEYS */;
INSERT INTO `Post` VALUES (1,'Гардеробщик'),(2,'Директор'),(3,'Техник'),(4,'Хостес'),(5,'Официант'),(6,'Повар'),(7,'Бармен'),(8,'Грузчик'),(9,'Директор зала'),(10,'Уборщик'),(11,'Посудомойщик'),(12,'Музыкант'),(13,'Менеджер смены');
/*!40000 ALTER TABLE `Post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Salary`
--

DROP TABLE IF EXISTS `Salary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Salary` (
  `id_Salary` int NOT NULL AUTO_INCREMENT,
  `PaymentID` int NOT NULL,
  `SalaryDate` date NOT NULL,
  `Sum` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_Salary`),
  KEY `id_payments_idx` (`PaymentID`),
  CONSTRAINT `from salary to pay` FOREIGN KEY (`PaymentID`) REFERENCES `Payments` (`id_Payments`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Salary`
--

LOCK TABLES `Salary` WRITE;
/*!40000 ALTER TABLE `Salary` DISABLE KEYS */;
INSERT INTO `Salary` VALUES (1,1,'2023-07-11',42037.00),(2,2,'2023-07-11',42374.00),(3,3,'2023-07-11',32286.00),(4,4,'2023-07-11',34821.00),(5,5,'2023-07-11',24378.00),(6,6,'2023-07-11',64000.00),(7,7,'2023-07-11',42173.00),(8,8,'2023-07-11',31199.00),(9,9,'2023-07-11',28845.00),(10,10,'2023-07-11',40433.00),(11,11,'2023-07-11',33440.00),(12,12,'2023-07-11',64000.00),(13,13,'2023-08-11',36032.00),(14,14,'2023-08-11',35532.00),(15,15,'2023-08-11',26335.00),(16,16,'2023-08-11',41069.00),(17,17,'2023-08-11',42612.00),(18,18,'2023-08-11',37555.00),(19,19,'2023-08-11',28517.00),(20,20,'2023-08-11',31275.00),(21,21,'2023-08-11',28828.00),(22,22,'2023-08-11',28562.00),(23,23,'2023-08-11',36709.00),(24,24,'2023-08-11',36390.00),(25,25,'2023-08-11',27083.00),(26,26,'2023-08-11',42145.00),(27,27,'2023-09-11',39199.00),(28,28,'2023-09-11',29164.00),(29,29,'2023-09-11',33305.00),(30,30,'2023-09-11',27944.00),(31,31,'2023-09-11',37070.00),(32,32,'2023-09-11',64000.00),(33,33,'2023-09-11',27029.00),(34,34,'2023-09-11',25739.00),(35,35,'2023-09-11',29908.00),(36,36,'2023-09-11',40844.00),(37,37,'2023-09-11',35840.00),(38,38,'2023-09-11',31774.00);
/*!40000 ALTER TABLE `Salary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Staff`
--

DROP TABLE IF EXISTS `Staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Staff` (
  `id_Staff` int NOT NULL AUTO_INCREMENT,
  `PersonalInfoID` int NOT NULL,
  `ZoneActivityID` int NOT NULL,
  `ChangeID` int NOT NULL,
  `Bet` decimal(10,2) NOT NULL,
  `TypeBetID` int NOT NULL,
  `PostID` int NOT NULL,
  PRIMARY KEY (`id_Staff`),
  KEY `id_personal_info_idx` (`PersonalInfoID`),
  KEY `id_post_idx` (`PostID`),
  KEY `id_zona_idx` (`ZoneActivityID`),
  KEY `id_change_idx` (`ChangeID`),
  KEY `from staff to type_idx` (`TypeBetID`),
  CONSTRAINT `from staff to change` FOREIGN KEY (`ChangeID`) REFERENCES `Change` (`id_Change`),
  CONSTRAINT `from staff to personal` FOREIGN KEY (`PersonalInfoID`) REFERENCES `PersonalInfo` (`id_PersonalInfo`),
  CONSTRAINT `from staff to post` FOREIGN KEY (`PostID`) REFERENCES `Post` (`id_Post`),
  CONSTRAINT `from staff to type` FOREIGN KEY (`TypeBetID`) REFERENCES `TypeBet` (`id_TypeBet`),
  CONSTRAINT `from staff to zone` FOREIGN KEY (`ZoneActivityID`) REFERENCES `ZoneActivity` (`id_ZoneActivity`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Staff`
--

LOCK TABLES `Staff` WRITE;
/*!40000 ALTER TABLE `Staff` DISABLE KEYS */;
INSERT INTO `Staff` VALUES (1,1,1,1,177.00,1,1),(2,2,2,2,75000.00,2,2),(3,3,3,3,151.00,1,3),(4,4,4,3,221.00,1,4),(5,5,4,3,179.00,1,5),(6,6,5,3,155.00,1,6),(7,7,4,1,167.00,1,7),(8,8,6,1,145.00,1,8),(9,9,4,2,64000.00,2,9),(10,10,4,1,154.00,1,5),(11,11,4,1,204.00,1,5),(12,12,1,1,189.00,1,1),(13,13,3,3,223.00,1,3),(14,14,7,3,263.00,1,6),(15,15,4,3,250.00,1,5),(16,16,4,3,202.00,1,5),(17,17,4,3,152.00,1,5),(18,18,4,1,223.00,1,10),(19,19,8,3,198.00,1,6),(20,20,9,3,267.00,1,11),(21,21,4,2,64000.00,2,9),(22,22,1,3,212.00,1,1),(23,23,4,3,160.00,1,12),(24,24,4,3,224.00,1,7),(25,25,2,2,42000.00,2,13),(26,26,9,3,135.00,1,11),(27,27,10,1,152.00,1,6),(28,28,4,4,252.00,1,12),(29,29,3,4,242.00,1,3),(30,30,2,4,39000.00,2,13),(31,31,11,4,133.00,1,6),(32,32,4,4,240.00,1,12),(33,33,4,4,213.00,1,5),(34,34,4,1,204.00,1,5),(35,35,11,4,158.00,1,6),(36,36,6,3,175.00,1,8),(37,37,9,3,144.00,1,11),(38,38,5,3,163.00,1,6),(39,39,4,3,240.00,1,5),(40,40,4,3,196.00,1,5),(41,41,5,4,245.00,1,6),(42,42,4,4,144.00,1,4),(43,43,6,2,174.00,1,8),(44,44,1,3,215.00,1,1),(45,45,4,3,186.00,1,12),(46,46,4,3,209.00,1,7),(47,47,4,3,206.00,1,12),(48,48,4,3,171.00,1,5),(49,49,4,3,144.00,1,12),(50,50,11,1,206.00,1,6),(51,51,4,4,257.00,1,12),(52,52,3,4,238.00,1,3),(53,53,11,4,256.00,1,6),(54,54,5,4,194.00,1,6),(55,55,4,1,172.00,1,12),(56,56,11,4,228.00,1,6),(57,57,3,4,192.00,1,3),(58,58,1,1,206.00,1,1),(59,59,8,4,168.00,1,6),(60,60,1,1,133.00,1,1),(61,61,4,1,233.00,1,5),(62,62,4,3,232.00,1,5),(63,63,4,3,270.00,1,5),(64,64,4,3,147.00,1,12),(65,65,4,3,250.00,1,5),(66,66,6,2,135.00,1,8),(67,67,4,4,241.00,1,5),(68,68,4,3,144.00,1,5),(69,69,7,3,167.00,1,6),(70,70,8,3,198.00,1,6),(71,71,5,3,262.00,1,6),(72,72,8,3,215.00,1,6),(73,73,7,3,226.00,1,6),(74,74,4,4,213.00,1,12),(75,75,1,4,248.00,1,1);
/*!40000 ALTER TABLE `Staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `TypeBet`
--

DROP TABLE IF EXISTS `TypeBet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TypeBet` (
  `id_TypeBet` int NOT NULL AUTO_INCREMENT,
  `TypeName` varchar(45) NOT NULL,
  PRIMARY KEY (`id_TypeBet`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TypeBet`
--

LOCK TABLES `TypeBet` WRITE;
/*!40000 ALTER TABLE `TypeBet` DISABLE KEYS */;
INSERT INTO `TypeBet` VALUES (1,'Почасовая'),(2,'Оклад');
/*!40000 ALTER TABLE `TypeBet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `TypeOfCondition`
--

DROP TABLE IF EXISTS `TypeOfCondition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TypeOfCondition` (
  `id_TypeOfCondition` int NOT NULL AUTO_INCREMENT,
  `TypeName` varchar(45) NOT NULL,
  PRIMARY KEY (`id_TypeOfCondition`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TypeOfCondition`
--

LOCK TABLES `TypeOfCondition` WRITE;
/*!40000 ALTER TABLE `TypeOfCondition` DISABLE KEYS */;
INSERT INTO `TypeOfCondition` VALUES (1,'Налоговый вычет'),(2,'Стимулирующая выплата'),(3,'Премия'),(4,'Штраф');
/*!40000 ALTER TABLE `TypeOfCondition` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ZoneActivity`
--

DROP TABLE IF EXISTS `ZoneActivity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ZoneActivity` (
  `id_ZoneActivity` int NOT NULL AUTO_INCREMENT,
  `ZoneName` varchar(45) NOT NULL,
  PRIMARY KEY (`id_ZoneActivity`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ZoneActivity`
--

LOCK TABLES `ZoneActivity` WRITE;
/*!40000 ALTER TABLE `ZoneActivity` DISABLE KEYS */;
INSERT INTO `ZoneActivity` VALUES (1,'Гардероб'),(2,'Ресторан'),(3,'Кабинет тех. эксперта'),(4,'Зал'),(5,'Холодный цех'),(6,'Склад'),(7,'Рыбный цех'),(8,'Мясной цех'),(9,'Кухня'),(10,'Цех по заготовкам'),(11,'Кондитерский цех');
/*!40000 ALTER TABLE `ZoneActivity` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-26 17:45:30
