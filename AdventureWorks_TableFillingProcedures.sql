
-- 0. DropAllInsertsProcedure
-- 1. InsertIntoPerson Procedure
-- 2. InsertIntoSalesPerson Procedure
-- 3. InsertIntoCustomer Procedure
-- 4. InsertIntoCustomerAddresses Procedure
-- 5. InsertIntoProduct Procedure
-- 6. InsertIntoSale Procedure
-- 7. InsertIntoSaleDetails Procedure
-- 8. RunAllInsertsProcedure




-- 0. DropAllInsertsProcedure
CREATE PROCEDURE DropAllInserts
AS
BEGIN

    DROP PROCEDURE IF EXISTS InsertIntoPerson;
    DROP PROCEDURE IF EXISTS InsertIntoSalesPerson;
    DROP PROCEDURE IF EXISTS InsertIntoCustomer;
    DROP PROCEDURE IF EXISTS InsertIntoCustomerAddresses;
    DROP PROCEDURE IF EXISTS InsertIntoProduct;
    DROP PROCEDURE IF EXISTS InsertIntoSale;
    DROP PROCEDURE IF EXISTS InsertIntoSaleDetails;
    DROP PROCEDURE IF EXISTS RunAllInserts;

END;


-- 1. InsertIntoPerson Procedure
CREATE PROCEDURE InsertIntoPerson
AS
BEGIN
    INSERT INTO Person (Title, FirstName, LastName)
    SELECT
        MAX(Title) AS Title,
        FirstName,
        LastName
    FROM
    (
        -- Customers
        SELECT
            CustomerTitle       AS Title,
            CustomerFirstName   AS FirstName,
            CustomerLastName    AS LastName
        FROM AdventureWorks

        UNION ALL

        -- SalesPersons
        SELECT
            SalesPersonTitle       AS Title,
            SalesPersonFirstName   AS FirstName,
            SalesPersonLastName    AS LastName
        FROM AdventureWorks
    ) AS AllPersons
    GROUP BY
        FirstName,
        LastName;
END;




-- 2. InsertIntoSalesPerson Procedure
CREATE PROCEDURE InsertIntoSalesPerson
AS
BEGIN
    INSERT INTO SalesPerson (SalesPersonID, SalesPersonHourlyRate, SalesPersonBonus)
    SELECT DISTINCT
        p.PersonID,
        a.SalesPersonHourlyRate,
        a.SalesPersonBonus
    FROM AdventureWorks a
    INNER JOIN Person p
        ON a.SalesPersonFirstName = p.FirstName
       AND a.SalesPersonLastName  = p.LastName;
END;




-- 3. InsertIntoCustomer Procedure
CREATE PROCEDURE InsertIntoCustomer
AS
BEGIN
    INSERT INTO Customer (CustomerID, CustomerAccountNumber)
    SELECT DISTINCT
        p.PersonID,
        a.CustomerAccountNumber
    FROM AdventureWorks a
    INNER JOIN Person p
        ON a.CustomerTitle = p.Title
       AND a.CustomerFirstName = p.FirstName
       AND a.CustomerLastName = p.LastName
   -- WHERE a.CustomerAccountNumber IS NOT NULL;
END;


-- 4. InsertIntoCustomerAddresses Procedure
CREATE PROCEDURE InsertIntoCustomerAddresses
AS
BEGIN
    INSERT INTO CustomerAddresses (CustomerID, CustomerAddress)
    SELECT DISTINCT
        p.PersonID,
        a.CustomerAddress
    FROM AdventureWorks a
    INNER JOIN Person p
        ON a.CustomerTitle = p.Title
       AND a.CustomerFirstName = p.FirstName
       AND a.CustomerLastName = p.LastName
   -- WHERE a.CustomerAccountNumber IS NOT NULL
      --AND a.CustomerAddress IS NOT NULL;
END;




-- 5. InsertIntoProduct Procedure
CREATE PROCEDURE InsertIntoProduct
AS
BEGIN
    INSERT INTO Product (ProductName, ProductColor, ProductSize, ProductClass, ProductStandardCost)
    SELECT DISTINCT
        ProductName,
        ProductColor,
        ProductSize,
        ProductClass,
        ProductStandardCost
    FROM AdventureWorks
    --WHERE ProductName IS NOT NULL;
END;



-- 6. InsertIntoSale Procedure
CREATE PROCEDURE InsertIntoSale
AS
BEGIN   

    INSERT INTO Sale (
        SalesOrderID,
        OrderDate,
        ShipDate,
        OrderStatus,
        OrderTotalDue,
        CustomerID,
        SalesPersonID
    )
    SELECT DISTINCT
        aw.SalesOrderID,
        aw.OrderDate,
        aw.ShipDate,
        aw.OrderStatus,
        aw.OrderTotalDue,
        c.CustomerID,
        sp.SalesPersonID
    FROM AdventureWorks aw
    JOIN Customer c
        ON aw.CustomerAccountNumber = c.CustomerAccountNumber
    JOIN Person p
        ON aw.SalesPersonFirstName = p.FirstName
       AND aw.SalesPersonLastName  = p.LastName
    JOIN SalesPerson sp
        ON sp.SalesPersonID = p.PersonID
    WHERE NOT EXISTS (
        SELECT 1
        FROM dbo.Sale s
        WHERE s.SalesOrderID = aw.SalesOrderID
    );
END;


-- 7. InsertIntoSaleDetails Procedure
CREATE PROCEDURE InsertIntoSaleDetails
AS
BEGIN
    INSERT INTO SaleDetails (SalesOrderID, ProductName, OrderQuantity, ProductUnitPrice)
    SELECT DISTINCT
        SalesOrderID,
        ProductName,
        OrderQuatity,      
        ProductUnitPrice
    FROM AdventureWorks
    --WHERE SalesOrderID IS NOT NULL
     -- AND ProductName IS NOT NULL;
END;




-- 8. RunAllInsertsProcedure
CREATE PROCEDURE RunAllInserts
AS
BEGIN
    EXEC InsertIntoPerson;
    EXEC InsertIntoSalesPerson;
    EXEC InsertIntoCustomer;
    EXEC InsertIntoCustomerAddresses;
    EXEC InsertIntoProduct;
    EXEC InsertIntoSale;
    EXEC InsertIntoSaleDetails;
END;

EXEC RunAllInserts
EXEC CreateTables
