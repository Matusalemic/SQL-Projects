CREATE PROCEDURE CreateTables 
AS
BEGIN


	DROP TABLE IF EXISTS SaleDetails
	DROP TABLE IF EXISTS Product
	DROP TABLE IF EXISTS CustomerAddresses
	DROP TABLE IF EXISTS Sale
	DROP TABLE IF EXISTS Customer
	DROP TABLE IF EXISTS SalesPerson
	DROP TABLE IF EXISTS Person



CREATE TABLE Sale (
	SalesOrderID VARCHAR(10) NOT NULL,
	OrderDate DATETIME2 NOT NULL,
	ShipDate  DATETIME2 NULL,
	OrderStatus TINYINT NOT NULL,
	OrderTotalDue DECIMAL(10,4) NOT NULL,
	CustomerID INT NOT NULL,
	SalesPersonID INT NULL
)



CREATE TABLE SaleDetails (
	SalesOrderID VARCHAR(10) NOT NULL, 
	ProductName VARCHAR(50) NOT NULL,
	OrderQuantity TINYINT NOT NULL,
	ProductUnitPrice DECIMAL(10,4) NOT NULL
)



CREATE TABLE Product (
	ProductName VARCHAR(50) NOT NULL,
	ProductColor VARCHAR(20) NULL,
	ProductSize  VARCHAR(5) NULL,
	ProductClass VARCHAR(2) NULL,
	ProductStandardCost DECIMAL(10,4) NOT NULL,
)



CREATE TABLE Person (
	PersonID INT IDENTITY(1,1) NOT NULL,
	Title VARCHAR(5) NULL,
	FirstName VARCHAR(30) NOT NULL,
	LastName VARCHAR(30) NOT NULL
)



CREATE TABLE Customer (
	CustomerAccountNumber VARCHAR(10)  NOT NULL,
	CustomerID INT NOT NULL,
)



CREATE TABLE SalesPerson (
	SalesPersonID INT NOT NULL,
	SalesPersonHourlyRate DECIMAL(10,4) NOT NULL,
	SalesPersonBonus DECIMAL(10,4) NOT NULL
)



CREATE TABLE CustomerAddresses (
	CustomerAddress VARCHAR(50) NOT NULL,
	CustomerID INT NOT NULL
)




--	PRIMARY KEYS

ALTER TABLE Sale 
	ADD PRIMARY KEY (SalesOrderID);

ALTER TABLE SaleDetails
	ADD PRIMARY KEY (SalesOrderID, ProductName)

ALTER TABLE Product
	ADD PRIMARY KEY (ProductName)

ALTER TABLE Person
	ADD PRIMARY KEY (PersonID)

ALTER TABLE Customer
	ADD PRIMARY KEY (CustomerID)

ALTER TABLE SalesPerson
	ADD PRIMARY KEY (SalesPersonID)

ALTER TABLE CustomerAddresses
	ADD PRIMARY KEY (CustomerAddress, CustomerID)




-- FOREIGN KEYS

ALTER TABLE SaleDetails
	ADD FOREIGN KEY (SalesOrderID) REFERENCES Sale(SalesOrderID)

ALTER TABLE SaleDetails
	ADD FOREIGN KEY (ProductName) REFERENCES Product(ProductName)

ALTER TABLE Customer
	ADD FOREIGN KEY (CustomerID) REFERENCES Person(PersonID)

ALTER TABLE CustomerAddresses
	ADD FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)

ALTER TABLE SalesPerson
	ADD FOREIGN KEY (SalesPersonID) REFERENCES Person(PersonID)

ALTER TABLE Sale
	ADD FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)

ALTER TABLE Sale
	ADD FOREIGN KEY (SalesPersonID) REFERENCES SalesPerson(SalesPersonID)




-- ADD DEFAULT
ALTER TABLE Sale
	ADD CONSTRAINT DF_Sale_OrderStatus DEFAULT 1 FOR OrderStatus




-- ADD UNIQUE
ALTER TABLE Sale
	ADD CONSTRAINT UQ_Sale_SalesOrderID UNIQUE (SalesOrderID)




-- ADD CHECK
ALTER TABLE Sale
	ADD CHECK (ShipDate IS NULL OR ShipDate > OrderDate)

ALTER TABLE Sale
	ADD CHECK (OrderTotalDue > 0)

ALTER TABLE SaleDetails
	ADD CHECK (OrderQuantity > 0)

ALTER TABLE Product
	ADD CHECK (ProductStandardCost >= 0)

ALTER TABLE SaleDetails
	ADD CHECK (ProductUnitPrice > 0)

ALTER TABLE SalesPerson
	ADD CHECK (SalesPersonHourlyRate > 0)

ALTER TABLE SalesPerson
	ADD CHECK (SalesPersonBonus >= 0)

END;