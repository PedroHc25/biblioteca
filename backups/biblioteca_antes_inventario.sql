-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: biblioteca
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `autores`
--

DROP TABLE IF EXISTS `autores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autores` (
  `id` int NOT NULL AUTO_INCREMENT,
  `estado` varchar(255) NOT NULL,
  `nacionalidad` varchar(255) DEFAULT NULL,
  `nombre_completo` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKlabo2suhjpynskdfx0lfkxlq5` (`nombre_completo`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autores`
--

LOCK TABLES `autores` WRITE;
/*!40000 ALTER TABLE `autores` DISABLE KEYS */;
INSERT INTO `autores` VALUES (1,'Activo','Peruana','Mario Vargas Llosa'),(2,'Activo','Peruana','José María Arguedas'),(3,'Activo','Peruana','César Vallejo'),(4,'Activo','Peruana','Ricardo Palma'),(5,'Activo','Peruana','Abraham Valdelomar'),(6,'Activo','Peruana','Ciro Alegría'),(7,'Activo','Peruana','Manuel Scorza'),(8,'Activo','Peruana','Julio Ramón Ribeyro'),(9,'Activo','Peruana','Blanca Varela'),(10,'Activo','Peruana','José Santos Chocano'),(11,'Activo','Peruana','José Watanabe'),(12,'Activo','Peruana','Clorinda Matto de Turner');
/*!40000 ALTER TABLE `autores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id` int NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(255) DEFAULT NULL,
  `estado` varchar(255) DEFAULT NULL,
  `nombre` varchar(255) NOT NULL,
  `tipo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Categoría literaria que agrupa obras narrativas de ficción, con personajes, acontecimientos y una trama desarrollada.','Activa','Novela','Literatura'),(2,'Relatos literarios breves que narran hechos reales o ficticios, con personajes y una trama.','Activa','Cuento','Literatura'),(3,'Obras literarias que expresan sentimientos, emociones e ideas mediante versos, ritmo y lenguaje artístico.','Activa','Poesía','Literatura'),(4,'Obras narrativas que desarrollan historias basadas en avances científicos, tecnología, viajes espaciales o futuros imaginarios.','Activa','Ciencia ficción','Ficción'),(5,'Obras narrativas que presentan mundos imaginarios, magia, criaturas extraordinarias y acontecimientos sobrenaturales.','Activa','Fantasía','Ficción'),(6,'Libros que estudian y narran acontecimientos del pasado, civilizaciones, culturas y procesos históricos.','Activa','Historia','Ciencias sociales'),(7,'Libros que relatan la vida, trayectoria, experiencias y logros de personas destacadas.','Activa','Biografía','No ficción'),(8,'Libros que exploran el conocimiento, la existencia, la ética, el pensamiento y las grandes preguntas sobre la vida.','Activa','Filosofía','Humanidades'),(9,'Libros sobre descubrimientos científicos, innovación tecnológica, informática, ingeniería e investigación.','Activa','Ciencia y tecnología','Ciencias'),(10,'Libros y materiales orientados al aprendizaje, la enseñanza, la formación académica y el desarrollo de conocimientos.','Activa','Educación','Académico'),(11,'Libros que estudian el comportamiento humano, los procesos mentales, las emociones y el desarrollo personal.','Activa','Psicología','Ciencias sociales'),(12,'Libros y relatos dirigidos a niños, diseñados para fomentar la imaginación, la lectura, el aprendizaje y los valores.','Activa','Literatura infantil','Literatura');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `libros`
--

DROP TABLE IF EXISTS `libros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `libros` (
  `anio` int NOT NULL,
  `autor_id` int NOT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  `categoria` varchar(255) NOT NULL,
  `estado` varchar(255) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKspm6r4x8iif19d9gjsrvwev65` (`autor_id`),
  CONSTRAINT `FKspm6r4x8iif19d9gjsrvwev65` FOREIGN KEY (`autor_id`) REFERENCES `autores` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `libros`
--

LOCK TABLES `libros` WRITE;
/*!40000 ALTER TABLE `libros` DISABLE KEYS */;
INSERT INTO `libros` VALUES (1963,1,1,'Novela','Prestado','La ciudad y los perros'),(1958,2,2,'Novela','Disponible','Los ríos profundos'),(1919,3,3,'Poesía','Disponible','Los heraldos negros'),(1872,4,4,'Cuento','Disponible','Tradiciones peruanas'),(1913,5,5,'Cuento','Disponible','El caballero Carmelo'),(1938,6,6,'Novela','Disponible','Los perros hambrientos'),(1970,7,7,'Novela','Disponible','Redoble por Rancas'),(1973,8,8,'Cuento','Disponible','La palabra del mudo'),(1959,9,9,'Poesía','Disponible','Ese puerto existe'),(1906,10,10,'Poesía','Disponible','Alma América'),(2002,11,11,'Poesía','Disponible','El huso de la palabra'),(1889,12,12,'Novela','Disponible','Aves sin nido');
/*!40000 ALTER TABLE `libros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prestamos`
--

DROP TABLE IF EXISTS `prestamos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prestamos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `libro_id` int DEFAULT NULL,
  `usuario_id` int DEFAULT NULL,
  `estado` varchar(255) DEFAULT NULL,
  `fecha_devolucion` varchar(255) DEFAULT NULL,
  `fecha_prestamo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prestamos`
--

LOCK TABLES `prestamos` WRITE;
/*!40000 ALTER TABLE `prestamos` DISABLE KEYS */;
INSERT INTO `prestamos` VALUES (1,1,1,'Pendiente','2026-11-18','2026-11-17');
/*!40000 ALTER TABLE `prestamos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `apellido` varchar(255) DEFAULT NULL,
  `correo` varchar(255) NOT NULL,
  `dni` varchar(255) NOT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `rol` varchar(255) NOT NULL,
  `telefono` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKcdmw5hxlfj78uf4997i3qyyw5` (`correo`),
  UNIQUE KEY `UKggd9d47p8x7m0ajavk1ayuyqs` (`dni`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Huayanay','Pedro@gmail.com','48344966','Pedro','$2a$10$5rdYE8c3Gv6hsZpLgNZvFeKsIZX.tfMkD.2Kj53n7I1HgPKdzPzjS','USER','994281665');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'biblioteca'
--

--
-- Dumping routines for database 'biblioteca'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 14:58:00
