-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema newTestDB
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema newTestDB
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `newTestDB` ;
USE `newTestDB` ;

-- -----------------------------------------------------
-- Table `newTestDB`.`users`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `newTestDB`.`users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `fio` VARCHAR(255) NOT NULL,
  `login` VARCHAR(255) NULL,
  `userscol` VARCHAR(45) NULL,
  `password` VARCHAR(255) NULL,
  `email` VARCHAR(255) NULL,
  `type` VARCHAR(45) NULL,
  PRIMARY KEY (`id`, `fio`),
  UNIQUE INDEX `id_UNIQUE` (`id` ASC) VISIBLE,
  UNIQUE INDEX `login_UNIQUE` (`login` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `newTestDB`.`settings`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `newTestDB`.`settings` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `host` VARCHAR(45) NULL,
  `db` VARCHAR(45) NULL,
  `user` VARCHAR(45) NULL,
  `password` VARCHAR(45) NULL,
  UNIQUE INDEX `id_UNIQUE` (`id` ASC) VISIBLE,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `newTestDB`.`shops`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `newTestDB`.`shops` (
  `id` INT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NULL,
  `address` VARCHAR(255) NULL,
  `tel` VARCHAR(100) NULL,
  `site` VARCHAR(100) NULL,
  `email` VARCHAR(100) NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `id_UNIQUE` (`id` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `newTestDB`.`product_type`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `newTestDB`.`product_type` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `id_UNIQUE` (`id` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `newTestDB`.`products`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `newTestDB`.`products` (
  `id` INT NULL AUTO_INCREMENT,
  `shopID` INT NULL,
  `typeID` INT NOT NULL,
  `brand` VARCHAR(255) NULL,
  `model` VARCHAR(255) NULL,
  `data` TINYTEXT NULL,
  `img` VARCHAR(255) NULL,
  `price` VARCHAR(45) NULL,
  `warranty` VARCHAR(45) NULL,
  PRIMARY KEY (`id`, `shopID`, `typeID`),
  UNIQUE INDEX `id_UNIQUE` (`id` ASC) VISIBLE,
  UNIQUE INDEX `shopID_UNIQUE` (`shopID` ASC) VISIBLE,
  UNIQUE INDEX `typeID_UNIQUE` (`typeID` ASC) VISIBLE,
  CONSTRAINT `prod_to_type`
    FOREIGN KEY (`typeID`)
    REFERENCES `newTestDB`.`product_type` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `prod_to_shop`
    FOREIGN KEY (`shopID`)
    REFERENCES `newTestDB`.`shops` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `newTestDB`.`orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `newTestDB`.`orders` (
  `id` INT NULL AUTO_INCREMENT,
  `shopID` INT NULL,
  `productID` INT NULL,
  `fio` INT NULL,
  `address` VARCHAR(255) NULL,
  `time` VARCHAR(255) NULL,
  `date` DATE NULL,
  `confirm` TINYINT NULL,
  PRIMARY KEY (`id`, `shopID`, `productID`, `fio`),
  UNIQUE INDEX `id_UNIQUE` (`id` ASC) VISIBLE,
  UNIQUE INDEX `shopID_UNIQUE` (`shopID` ASC) VISIBLE,
  UNIQUE INDEX `productID_UNIQUE` (`productID` ASC) VISIBLE,
  INDEX `ord_to_usr_idx` (`fio` ASC) VISIBLE,
  CONSTRAINT `ord_to_prod`
    FOREIGN KEY (`productID`)
    REFERENCES `newTestDB`.`products` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `ord_to_shop`
    FOREIGN KEY (`shopID`)
    REFERENCES `newTestDB`.`shops` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `ord_to_usr`
    FOREIGN KEY (`fio`)
    REFERENCES `newTestDB`.`users` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `newTestDB`.`deliveries`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `newTestDB`.`deliveries` (
  `orderID` INT NULL AUTO_INCREMENT,
  `fio` INT NULL,
  `address` VARCHAR(255) NULL,
  `time` VARCHAR(255) NULL,
  `date` DATE NULL,
  `confirm` TINYINT NULL,
  PRIMARY KEY (`orderID`, `fio`),
  UNIQUE INDEX `orderID_UNIQUE` (`orderID` ASC) VISIBLE,
  UNIQUE INDEX `fio_UNIQUE` (`fio` ASC) VISIBLE,
  CONSTRAINT `del_to_ord`
    FOREIGN KEY (`orderID`)
    REFERENCES `newTestDB`.`orders` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `del_to_usr`
    FOREIGN KEY (`fio`)
    REFERENCES `newTestDB`.`orders` (`fio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
