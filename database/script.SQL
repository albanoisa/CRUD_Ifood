-- MySQL Workbench Synchronization
-- Generated: 2026-08-28 11:37
-- Model: New Model
-- Version: 1.0
-- Project: Name of the project
-- Author: isabela_albano

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

CREATE SCHEMA IF NOT EXISTS `CRUD_Ifood` DEFAULT CHARACTER SET utf8 ;

CREATE TABLE IF NOT EXISTS `CRUD_Ifood`.`Cliente` (
  `id_Cliente` INT(11) NOT NULL,
  `id_Clientecol` VARCHAR(45) NOT NULL,
  `nome_Cliente` VARCHAR(45) NOT NULL,
  `email_Clliente` VARCHAR(45) NOT NULL,
  `telefone_Cliente` VARCHAR(45) NOT NULL,
  `endereço_Cliente` VARCHAR(45) NOT NULL,
  `Pedidos_idid_Pedidos` INT(11) NOT NULL,
  PRIMARY KEY (`id_Cliente`),
  INDEX `fk_Cliente_Pedidos_idx` (`Pedidos_idid_Pedidos` ASC) VISIBLE,
  CONSTRAINT `fk_Cliente_Pedidos`
    FOREIGN KEY (`Pedidos_idid_Pedidos`)
    REFERENCES `CRUD_Ifood`.`Pedidos` (`idid_Pedidos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `CRUD_Ifood`.`Restaurante` (
  `id_Restaurante` INT(11) NOT NULL,
  `id_Restaurantecol` VARCHAR(45) NOT NULL,
  `nome_Restaurante` VARCHAR(45) NOT NULL,
  `categoria_Restaurante` VARCHAR(45) NOT NULL,
  `telefone_Restaurante` VARCHAR(45) NOT NULL,
  `endereço_Restaurante` VARCHAR(45) NOT NULL,
  `Pedidos_idid_Pedidos` INT(11) NOT NULL,
  PRIMARY KEY (`id_Restaurante`),
  INDEX `fk_Restaurante_Pedidos1_idx` (`Pedidos_idid_Pedidos` ASC) VISIBLE,
  CONSTRAINT `fk_Restaurante_Pedidos1`
    FOREIGN KEY (`Pedidos_idid_Pedidos`)
    REFERENCES `CRUD_Ifood`.`Pedidos` (`idid_Pedidos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `CRUD_Ifood`.`Pedidos` (
  `idid_Pedidos` INT(11) NOT NULL,
  `id_Pedidoscol` VARCHAR(45) NOT NULL,
  `Cliente_id` VARCHAR(45) NOT NULL,
  `Restaurante_id` VARCHAR(45) NOT NULL,
  `data_pedido` VARCHAR(45) NOT NULL,
  `valor_Pedidos` VARCHAR(45) NOT NULL,
  `status_Pedido` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idid_Pedidos`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;


-- -----------------------------------------------------
-- Placeholder table for view `CRUD_Ifood`.`view1`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CRUD_Ifood`.`view1` (`id` INT);


USE `CRUD_Ifood`;

-- -----------------------------------------------------
-- View `CRUD_Ifood`.`view1`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `CRUD_Ifood`.`view1`;
USE `CRUD_Ifood`;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
