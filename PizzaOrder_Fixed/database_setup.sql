-- ============================================================
--  PIZZA ORDER SYSTEM  –  MySQL 8 Setup Script
--  Run this in MySQL Workbench before starting the project
-- ============================================================

-- 1. Create & use the database
-- !! Change 'pizza_db' if you use a different schema name !!
-- !! and update the same name in hibernate.cfg.xml         !!
CREATE DATABASE IF NOT EXISTS pizza_db;
USE pizza_db;

-- ============================================================
--  TABLE 1: User Profile
-- ============================================================
CREATE TABLE IF NOT EXISTS POS_TBL_User_Profile (
    userId       VARCHAR(10)  PRIMARY KEY,
    firstName    VARCHAR(50)  NOT NULL,
    lastName     VARCHAR(50),
    dateOfBirth  DATE,
    gender       CHAR(1),
    addressLine1 VARCHAR(100),
    addressLine2 VARCHAR(100),
    city         VARCHAR(50),
    state        VARCHAR(50),
    zipCode      VARCHAR(10),
    email        VARCHAR(100) UNIQUE,
    phoneNumber  VARCHAR(15)
);

-- ============================================================
--  TABLE 2: User Credentials
-- ============================================================
CREATE TABLE IF NOT EXISTS POS_TBL_User_Credentials (
    userId      VARCHAR(10) PRIMARY KEY,
    password    VARCHAR(100) NOT NULL,
    userType    CHAR(1),          -- A=Admin  C=Customer
    loginStatus TINYINT DEFAULT 0 -- 0=out  1=in
);

-- ============================================================
--  TABLE 3: Pizza Stores
-- ============================================================
CREATE TABLE IF NOT EXISTS POS_TBL_PizzaStore (
    storeId      VARCHAR(10)  PRIMARY KEY,
    storeName    VARCHAR(100) NOT NULL,
    addressLine1 VARCHAR(100),
    addressLine2 VARCHAR(100),
    city         VARCHAR(50),
    state        VARCHAR(50),
    zipCode      VARCHAR(10)
);

-- ============================================================
--  TABLE 4: Food Items (Menu)
-- ============================================================
CREATE TABLE IF NOT EXISTS POS_TBL_Food (
    foodId   VARCHAR(10)  PRIMARY KEY,
    foodName VARCHAR(100) NOT NULL,
    foodType VARCHAR(10),        -- Veg / Non-Veg
    foodSize VARCHAR(10),        -- Small / Medium / Large
    quantity INT  DEFAULT 0,
    price    DECIMAL(10,2)
);

-- ============================================================
--  TABLE 5: Shopping Cart
-- ============================================================
CREATE TABLE IF NOT EXISTS POS_TBL_Cart (
    cartId   INT          PRIMARY KEY AUTO_INCREMENT,
    userId   VARCHAR(10),
    foodId   VARCHAR(10),
    quantity INT,
    cost     DECIMAL(10,2)
);

-- ============================================================
--  TABLE 6: Orders
-- ============================================================
CREATE TABLE IF NOT EXISTS POS_TBL_Order (
    orderId         VARCHAR(10)   PRIMARY KEY,
    userId          VARCHAR(10),
    storeId         VARCHAR(10),
    totalPrice      DECIMAL(10,2),
    orderStatus     VARCHAR(20) DEFAULT 'Pending',
    shippingAddress VARCHAR(200),
    shippingCity    VARCHAR(50),
    shippingZip     VARCHAR(10),
    creditCardNumber VARCHAR(20)
);

-- ============================================================
--  TABLE 7: Credit Cards
-- ============================================================
CREATE TABLE IF NOT EXISTS POS_TBL_CreditCard (
    creditCardNumber VARCHAR(20) PRIMARY KEY,
    validFrom        VARCHAR(7),   -- MM/YYYY
    validTo          VARCHAR(7),
    balance          DECIMAL(12,2) DEFAULT 0.00,
    userId           VARCHAR(10)
);

-- ============================================================
--  SEED DATA
-- ============================================================

-- Admin user  (login: AD0001 / admin123)
INSERT IGNORE INTO POS_TBL_User_Profile (userId,firstName,lastName,gender,city,state,email)
VALUES ('AD0001','Admin','User','M','New York','NY','admin@pizza.com');

INSERT IGNORE INTO POS_TBL_User_Credentials (userId,password,userType,loginStatus)
VALUES ('AD0001','admin123','A',0);

-- Sample customer  (login: JO0001 / pass123)
INSERT IGNORE INTO POS_TBL_User_Profile (userId,firstName,lastName,gender,addressLine1,city,state,zipCode,email,phoneNumber)
VALUES ('JO0001','John','Oliver','M','123 Main St','Chicago','IL','60601','john@email.com','9876543210');

INSERT IGNORE INTO POS_TBL_User_Credentials (userId,password,userType,loginStatus)
VALUES ('JO0001','pass123','C',0);

-- Pizza stores
INSERT IGNORE INTO POS_TBL_PizzaStore VALUES
('ST0001','Downtown Pizza Hub','101 Main St',NULL,'New York','NY','10001'),
('ST0002','Westside Slice','200 West Ave',NULL,'Los Angeles','CA','90001'),
('ST0003','Chicago Deep Dish','300 Lake Shore Dr',NULL,'Chicago','IL','60601');

-- Food menu
INSERT IGNORE INTO POS_TBL_Food VALUES
('FD0001','Margherita Classic','Veg','Medium',50,299.00),
('FD0002','BBQ Chicken Pizza','Non-Veg','Large',30,499.00),
('FD0003','Paneer Tikka Pizza','Veg','Large',40,449.00),
('FD0004','Pepperoni Special','Non-Veg','Medium',35,399.00),
('FD0005','Veggie Supreme','Veg','Small',60,199.00),
('FD0006','Mushroom Delight','Veg','Medium',45,349.00),
('FD0007','Chicken Tikka Pizza','Non-Veg','Large',25,549.00),
('FD0008','Four Cheese Pizza','Veg','Large',20,599.00);

-- Credit cards linked to customer JO0001
INSERT IGNORE INTO POS_TBL_CreditCard VALUES
('4111111111111111','01/2024','01/2027',50000.00,'JO0001'),
('5500005555555559','06/2023','06/2026',30000.00,'JO0001'),
('340000000000009', '03/2024','03/2028',75000.00,'JO0001');

-- ============================================================
--  Verify tables created
-- ============================================================
SHOW TABLES;
SELECT 'Database setup complete!' AS message;
