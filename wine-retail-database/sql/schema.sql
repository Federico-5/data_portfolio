-- Wine Retail Database: MySQL schema
-- Generated from Winery_Project.mwb (MySQL Workbench model)

CREATE DATABASE IF NOT EXISTS wine_retail;
USE wine_retail;

CREATE TABLE `Country` (
  `country_id` INT NOT NULL,
  `country_name` VARCHAR(45),
  PRIMARY KEY (`country_id`)
) ENGINE=InnoDB;

CREATE TABLE `City` (
  `city_id` INT NOT NULL,
  `city_name` VARCHAR(45),
  `country_id` INT NOT NULL,
  PRIMARY KEY (`city_id`),
  CONSTRAINT `fk_City_Country1` FOREIGN KEY (`country_id`) REFERENCES `Country` (`country_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `ZipCode` (
  `zip_code_id` INT NOT NULL,
  `zip_code` VARCHAR(45),
  `city_id` INT NOT NULL,
  PRIMARY KEY (`zip_code_id`),
  CONSTRAINT `fk_ZipCode_City1` FOREIGN KEY (`city_id`) REFERENCES `City` (`city_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Address` (
  `address_id` INT NOT NULL,
  `address` VARCHAR(45),
  `zip_code_id` INT NOT NULL,
  PRIMARY KEY (`address_id`),
  CONSTRAINT `fk_Address_ZipCode1` FOREIGN KEY (`zip_code_id`) REFERENCES `ZipCode` (`zip_code_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Customer` (
  `customer_id` INT NOT NULL,
  `first_name` VARCHAR(45),
  `last_name` VARCHAR(45),
  `email` VARCHAR(45),
  `phone` VARCHAR(45),
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB;

CREATE TABLE `CustomerAddress` (
  `customer_id` INT NOT NULL,
  `address_id` INT NOT NULL,
  `address_type` VARCHAR(45),
  PRIMARY KEY (`customer_id`, `address_id`),
  CONSTRAINT `fk_Address_has_Customer_Address1` FOREIGN KEY (`address_id`) REFERENCES `Address` (`address_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Address_has_Customer_Customer1` FOREIGN KEY (`customer_id`) REFERENCES `Customer` (`customer_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `SubscriptionPlan` (
  `subscription_plan_id` INT NOT NULL,
  `plan_name` VARCHAR(45),
  `plan_status` VARCHAR(45),
  `valid_from` DATE,
  `valid_through` DATE,
  `pricing` DECIMAL(8,2),
  `pricing_schedule` VARCHAR(45),
  `description` VARCHAR(200),
  PRIMARY KEY (`subscription_plan_id`)
) ENGINE=InnoDB;

CREATE TABLE `CustomerSubscriptionPlan` (
  `customer_subscription_id` INT NOT NULL,
  `subscription_plan_id` INT NOT NULL,
  `customer_id` INT NOT NULL,
  `status` VARCHAR(45),
  `start_date` DATE,
  `end_date` DATE,
  PRIMARY KEY (`customer_subscription_id`),
  CONSTRAINT `fk_SubscriptionPlan_has_Customer_SubscriptionPlan1` FOREIGN KEY (`subscription_plan_id`) REFERENCES `SubscriptionPlan` (`subscription_plan_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_SubscriptionPlan_has_Customer_Customer1` FOREIGN KEY (`customer_id`) REFERENCES `Customer` (`customer_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Discount` (
  `discount_id` INT NOT NULL,
  `code` VARCHAR(45),
  `type` VARCHAR(45),
  `valid_from` DATE,
  `valid_to` DATE,
  `max_uses` INT,
  PRIMARY KEY (`discount_id`)
) ENGINE=InnoDB;

CREATE TABLE `Store` (
  `store_id` INT NOT NULL,
  `email` VARCHAR(45),
  `phone` VARCHAR(45),
  `address_id` INT NOT NULL,
  PRIMARY KEY (`store_id`),
  CONSTRAINT `fk_Store_Address1` FOREIGN KEY (`address_id`) REFERENCES `Address` (`address_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Employee` (
  `employee_id` INT NOT NULL,
  `first_name` VARCHAR(45),
  `last_name` VARCHAR(45),
  `email` VARCHAR(45),
  `role` VARCHAR(45),
  `hire_date` DATE,
  `ssn` VARCHAR(45),
  `phone` VARCHAR(45),
  `store_id` INT NOT NULL,
  `address_id` INT NOT NULL,
  PRIMARY KEY (`employee_id`),
  CONSTRAINT `fk_Employee_Store1` FOREIGN KEY (`store_id`) REFERENCES `Store` (`store_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Employee_Address1` FOREIGN KEY (`address_id`) REFERENCES `Address` (`address_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Sale` (
  `order_id` INT NOT NULL,
  `customer_id` INT NOT NULL,
  `sale_date` DATE,
  `subtotal` DECIMAL(10,2),
  `tax_amount` DECIMAL(8,2),
  `status` VARCHAR(45),
  `channel` VARCHAR(45) NOT NULL,
  `employee_id` INT NOT NULL,
  `store_id` INT NOT NULL,
  PRIMARY KEY (`order_id`),
  CONSTRAINT `fk_Sale_Customer1` FOREIGN KEY (`customer_id`) REFERENCES `Customer` (`customer_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Sale_Employee1` FOREIGN KEY (`employee_id`) REFERENCES `Employee` (`employee_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Sale_Store1` FOREIGN KEY (`store_id`) REFERENCES `Store` (`store_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `DiscountSale` (
  `order_id` INT NOT NULL,
  `discount_id` INT NOT NULL,
  PRIMARY KEY (`order_id`, `discount_id`),
  CONSTRAINT `fk_Discount_has_Sale_Discount1` FOREIGN KEY (`order_id`) REFERENCES `Discount` (`discount_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Discount_has_Sale_Sale1` FOREIGN KEY (`discount_id`) REFERENCES `Sale` (`order_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Region` (
  `region_id` INT NOT NULL,
  `region_name` VARCHAR(45),
  `country_id` INT NOT NULL,
  PRIMARY KEY (`region_id`),
  CONSTRAINT `fk_Region_Country` FOREIGN KEY (`country_id`) REFERENCES `Country` (`country_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `WineCategory` (
  `wine_category_id` INT NOT NULL,
  `category_name` VARCHAR(45),
  `description` VARCHAR(200),
  PRIMARY KEY (`wine_category_id`)
) ENGINE=InnoDB;

CREATE TABLE `Wine` (
  `wine_id` INT NOT NULL,
  `producer` VARCHAR(45),
  `vintage` YEAR,
  `variety_Type` VARCHAR(45),
  `abv` DECIMAL(4,1),
  `price` DECIMAL(8,2),
  `description` VARCHAR(200),
  `region_id` INT NOT NULL,
  `wine_category_id` INT NOT NULL,
  PRIMARY KEY (`wine_id`),
  CONSTRAINT `fk_Wine_Region1` FOREIGN KEY (`region_id`) REFERENCES `Region` (`region_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Wine_WineCategory1` FOREIGN KEY (`wine_category_id`) REFERENCES `WineCategory` (`wine_category_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Inventory` (
  `inventory_id` INT NOT NULL,
  `quantity_on_hand` DECIMAL(8,0),
  `quantity_threshold` DECIMAL(8,0),
  `reorder_quantity` DECIMAL(8,0),
  `last_updated` DATE,
  `wine_id` INT NOT NULL,
  `store_id` INT NOT NULL,
  PRIMARY KEY (`inventory_id`),
  CONSTRAINT `fk_Inventory_Store1` FOREIGN KEY (`store_id`) REFERENCES `Store` (`store_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Inventory_Wine1` FOREIGN KEY (`wine_id`) REFERENCES `Wine` (`wine_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `PaymentMethod` (
  `payment_method_id` INT NOT NULL,
  `payment_type` VARCHAR(45),
  PRIMARY KEY (`payment_method_id`)
) ENGINE=InnoDB;

CREATE TABLE `Payment` (
  `payment_id` INT NOT NULL,
  `amount` DECIMAL(10,2),
  `payment_date` DATE,
  `payment_time` TIMESTAMP,
  `payment_method_id` INT NOT NULL,
  `order_id` INT NOT NULL,
  PRIMARY KEY (`payment_id`),
  CONSTRAINT `fk_Payment_PaymentMethod1` FOREIGN KEY (`payment_method_id`) REFERENCES `PaymentMethod` (`payment_method_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Payment_Sale1` FOREIGN KEY (`order_id`) REFERENCES `Sale` (`order_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Purchase` (
  `purchase_id` INT NOT NULL,
  `order_date` DATE,
  `employee_id` INT NOT NULL,
  `store_id` INT NOT NULL,
  PRIMARY KEY (`purchase_id`),
  CONSTRAINT `fk_Purchase_Employee1` FOREIGN KEY (`employee_id`) REFERENCES `Employee` (`employee_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Purchase_Store1` FOREIGN KEY (`store_id`) REFERENCES `Store` (`store_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `PurchaseLineItem` (
  `purchase_line_id` INT NOT NULL,
  `purchase_id` INT NOT NULL,
  `wine_id` INT NOT NULL,
  `quantity` DECIMAL(5,0),
  `unit_price` DECIMAL(8,2),
  PRIMARY KEY (`purchase_line_id`),
  CONSTRAINT `fk_PurchaseLineItem_Purchase1` FOREIGN KEY (`purchase_id`) REFERENCES `Purchase` (`purchase_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_PurchaseLineItem_Wine1` FOREIGN KEY (`wine_id`) REFERENCES `Wine` (`wine_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Return` (
  `return_id` INT NOT NULL,
  `return_date` DATE,
  `reason` VARCHAR(45),
  `refund_amount` DECIMAL(10,2),
  `order_id` INT NOT NULL,
  `employee_id` INT NOT NULL,
  PRIMARY KEY (`return_id`),
  CONSTRAINT `fk_Return_Sale1` FOREIGN KEY (`order_id`) REFERENCES `Sale` (`order_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Return_Employee1` FOREIGN KEY (`employee_id`) REFERENCES `Employee` (`employee_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Review` (
  `review_id` INT NOT NULL,
  `rating` DECIMAL(3,1),
  `comment` VARCHAR(200),
  `review_date` DATE,
  `wine_id` INT NOT NULL,
  PRIMARY KEY (`review_id`),
  CONSTRAINT `fk_Review_Wine1` FOREIGN KEY (`wine_id`) REFERENCES `Wine` (`wine_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `Supplier` (
  `supplier_id` INT NOT NULL,
  `company` VARCHAR(45),
  `portal_link` VARCHAR(45),
  `rep_name` VARCHAR(45),
  `rep_email` VARCHAR(45),
  `phone` VARCHAR(45),
  `address_id` INT NOT NULL,
  PRIMARY KEY (`supplier_id`),
  CONSTRAINT `fk_Supplier_Address1` FOREIGN KEY (`address_id`) REFERENCES `Address` (`address_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `SupplierPurchase` (
  `supplier_id` INT NOT NULL,
  `purchase_id` INT NOT NULL,
  PRIMARY KEY (`supplier_id`, `purchase_id`),
  CONSTRAINT `fk_Supplier_has_Purchase_Supplier1` FOREIGN KEY (`supplier_id`) REFERENCES `Supplier` (`supplier_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Supplier_has_Purchase_Purchase1` FOREIGN KEY (`purchase_id`) REFERENCES `Purchase` (`purchase_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

CREATE TABLE `WineSale` (
  `order_id` INT NOT NULL,
  `wine_id` INT NOT NULL,
  `quantity` DECIMAL(5,0),
  `unit_price` DECIMAL(8,2),
  PRIMARY KEY (`order_id`, `wine_id`),
  CONSTRAINT `fk_Sale_has_Wine_Sale1` FOREIGN KEY (`order_id`) REFERENCES `Sale` (`order_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Sale_has_Wine_Wine1` FOREIGN KEY (`wine_id`) REFERENCES `Wine` (`wine_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;
