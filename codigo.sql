-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`Tiendas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Tiendas` (
  `id_tiendas` INT NOT NULL,
  `nombre` VARCHAR(100) NULL,
  `direccion` VARCHAR(255) NULL,
  `telefono` VARCHAR(20) NULL,
  `Tiendascol` VARCHAR(45) NULL,
  PRIMARY KEY (`id_tiendas`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Categorias`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Categorias` (
  `id_categorias` INT NOT NULL,
  `nombre` VARCHAR(50) NULL,
  `Categoriascol` VARCHAR(45) NULL,
  PRIMARY KEY (`id_categorias`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Productos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Productos` (
  `id_productos` INT NOT NULL,
  `nombre` VARCHAR(100) NULL,
  `descripcion` TEXT NULL,
  `precio` DECIMAL(10,2) NULL,
  `id_categoria` INT NULL,
  `Categorias_id_categorias` INT NOT NULL,
  PRIMARY KEY (`id_productos`),
  INDEX `fk_Productos_Categorias_idx` (`Categorias_id_categorias` ASC) VISIBLE,
  CONSTRAINT `fk_Productos_Categorias`
    FOREIGN KEY (`Categorias_id_categorias`)
    REFERENCES `mydb`.`Categorias` (`id_categorias`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Inventarios`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Inventarios` (
  `id_inventarios` INT NOT NULL,
  `id_tienda` INT NULL DEFAULT fk,
  `cantidad_stock` INT NULL,
  `Tiendas_id_tiendas` INT NOT NULL,
  `Productos_id_productos` INT NOT NULL,
  PRIMARY KEY (`id_inventarios`),
  INDEX `fk_Inventarios_Tiendas1_idx` (`Tiendas_id_tiendas` ASC) VISIBLE,
  INDEX `fk_Inventarios_Productos1_idx` (`Productos_id_productos` ASC) VISIBLE,
  CONSTRAINT `fk_Inventarios_Tiendas1`
    FOREIGN KEY (`Tiendas_id_tiendas`)
    REFERENCES `mydb`.`Tiendas` (`id_tiendas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Inventarios_Productos1`
    FOREIGN KEY (`Productos_id_productos`)
    REFERENCES `mydb`.`Productos` (`id_productos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Proveedores`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Proveedores` (
  `id_preveedores` INT NOT NULL,
  `nombre` VARCHAR(100) NULL,
  `direccion` VARCHAR(255) NULL,
  `telefono` VARCHAR(20) NULL,
  PRIMARY KEY (`id_preveedores`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Pedidos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Pedidos` (
  `id_pedidos` INT NOT NULL,
  `id_proveedor` INT NULL,
  `fecha_pedido` DATE NULL,
  `estado_pedido` VARCHAR(50) NULL,
  `Pedidoscol` VARCHAR(45) NULL,
  `Proveedores_id_preveedores` INT NOT NULL,
  PRIMARY KEY (`id_pedidos`),
  INDEX `fk_Pedidos_Proveedores1_idx` (`Proveedores_id_preveedores` ASC) VISIBLE,
  CONSTRAINT `fk_Pedidos_Proveedores1`
    FOREIGN KEY (`Proveedores_id_preveedores`)
    REFERENCES `mydb`.`Proveedores` (`id_preveedores`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
