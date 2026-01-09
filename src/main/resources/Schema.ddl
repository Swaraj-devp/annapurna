DROP IF EXIST SCHEMA `annapurna`;
CREATE SCHEMA `annapurna`;
USE `annapurna`;
CREATE TABLE `annapurna`.`login` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(45) NOT NULL,
  `password` VARCHAR(45) NOT NULL,
  `role` VARCHAR(45) NOT NULL,
  `hotel_id` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id`, `username`, `password`, `role`, `hotel_id`));
  
  
  CREATE TABLE `annapurna`.`menus` (
  `id` int NOT NULL AUTO_INCREMENT,
  `menu_name` varchar(255) NOT NULL,
  `menu_rate` decimal(10,2) NOT NULL,
  `hotel_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `hotel_id` (`hotel_id`),
  CONSTRAINT `menus_ibfk_1` FOREIGN KEY (`hotel_id`) REFERENCES `hotel` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

  
  CREATE TABLE `annapurna`.`hotel` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `hotel_name` VARCHAR(45) NULL,
  `hotel_owner` VARCHAR(45) NULL,
  `contact_no` VARCHAR(45) NULL,
  `address` VARCHAR(45) NULL,
  PRIMARY KEY (`id`));
  ALTER TABLE `annapurna`.`hotel` 
ADD COLUMN `status` VARCHAR(45) NULL AFTER `address`;

   
CREATE TABLE `annapurna`.`employee` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `emp_name` VARCHAR(45) NOT NULL,
  `date_of_join` DATE NULL,
  `mobile_nu` VARCHAR(45) NULL,
  `address` VARCHAR(45) NULL,
  `designation` VARCHAR(45) NULL,
  `password` VARCHAR(45) NULL,
  PRIMARY KEY (`id`, `emp_name`));