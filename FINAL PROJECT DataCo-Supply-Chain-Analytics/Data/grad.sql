CREATE DATABASE DataCoDB;
USE DataCoDB;

SELECT*
FROM dbo.DataCoSupplyChainDataset;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'DataCoSupplyChainDataset';

SELECT COUNT(DISTINCT Customer_Id) AS Customers
FROM dbo.DataCoSupplyChainDataset;

SELECT COUNT(DISTINCT Order_Id) AS Orders
FROM dbo.DataCoSupplyChainDataset;

SELECT COUNT(DISTINCT Product_Card_Id) AS Products
FROM dbo.DataCoSupplyChainDataset;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT Order_Item_Id) AS DistinctOrderItems
FROM dbo.DataCoSupplyChainDataset; 
Order_Item_Id = Primary Key

SELECT DISTINCT
       Customer_Id,
       Customer_Fname,
       Customer_Lname,
       Customer_Email,
       Customer_Segment,
       Customer_City,
       Customer_State,
       Customer_Country
INTO Customers
FROM dbo.DataCoSupplyChainDataset;

SELECT DISTINCT
       Product_Card_Id,
       Product_Name,
       Product_Category_Id,
       Product_Price,
       Product_Status
INTO Products
FROM dbo.DataCoSupplyChainDataset;


SELECT DISTINCT
       Category_Id,
       Category_Name,
       Department_Id
INTO Categories
FROM dbo.DataCoSupplyChainDataset;


SELECT DISTINCT
       Department_Id,
       Department_Name
INTO Departments
FROM dbo.DataCoSupplyChainDataset;


SELECT DISTINCT
       Order_Id,
       Order_Customer_Id,
       order_date_DateOrders,
       Order_Status,
       Market,
       Order_Region,
       Order_City,
       Order_State,
       Order_Country
INTO Orders
FROM dbo.DataCoSupplyChainDataset;


SELECT
       Order_Item_Id,
       Order_Id,
       Order_Item_Cardprod_Id,
       Order_Item_Quantity,
       Order_Item_Product_Price,
       Order_Item_Discount,
       Order_Item_Discount_Rate,
       Order_Item_Total,
       Sales
INTO Order_Items
FROM dbo.DataCoSupplyChainDataset;


SELECT DISTINCT
       Order_Id,
       shipping_date_DateOrders,
       Shipping_Mode,
       Delivery_Status,
       Days_for_shipping_real,
       Days_for_shipment_scheduled,
       Late_delivery_risk
INTO Shipping
FROM dbo.DataCoSupplyChainDataset;


SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;

SELECT COUNT(*) AS CustomersCount FROM Customers;
SELECT COUNT(*) AS ProductsCount FROM Products;
SELECT COUNT(*) AS OrdersCount FROM Orders;
SELECT COUNT(*) AS OrderItemsCount FROM Order_Items;
SELECT COUNT(*) AS ShippingCount FROM Shipping;

ALTER TABLE Customers
ADD CONSTRAINT PK_Customers
PRIMARY KEY (Customer_Id);

ALTER TABLE Products
ADD CONSTRAINT PK_Products
PRIMARY KEY (Product_Card_Id);

ALTER TABLE Orders
ADD CONSTRAINT PK_Orders
PRIMARY KEY (Order_Id);

ALTER TABLE Order_Items
ADD CONSTRAINT PK_OrderItems
PRIMARY KEY (Order_Item_Id);

ALTER TABLE Shipping
ADD CONSTRAINT PK_Shipping
PRIMARY KEY (Order_Id);

ALTER TABLE Orders
ADD CONSTRAINT FK_Orders_Customers
FOREIGN KEY (Order_Customer_Id)
REFERENCES Customers(Customer_Id);

ALTER TABLE Order_Items
ADD CONSTRAINT FK_OrderItems_Orders
FOREIGN KEY (Order_Id)
REFERENCES Orders(Order_Id);

ALTER TABLE Order_Items
ADD CONSTRAINT FK_OrderItems_Products
FOREIGN KEY (Order_Item_Cardprod_Id)
REFERENCES Products(Product_Card_Id);

ALTER TABLE Shipping
ADD CONSTRAINT FK_Shipping_Orders
FOREIGN KEY (Order_Id)
REFERENCES Orders(Order_Id);


ALTER TABLE Departments
ADD CONSTRAINT PK_Departments
PRIMARY KEY (Department_Id);

ALTER TABLE Categories
ADD CONSTRAINT FK_Categories_Departments
FOREIGN KEY (Department_Id)
REFERENCES Departments(Department_Id);

ALTER TABLE Categories
ADD CONSTRAINT PK_Categories
PRIMARY KEY (Category_Id);

ALTER TABLE Products
ADD CONSTRAINT FK_Products_Categories
FOREIGN KEY (Product_Category_Id)
REFERENCES Categories(Category_Id);



ALTER TABLE Order_Items
add Order_Profit_Per_Order FLOAT;


SELECT * 
FROM Order_Items

UPDATE OI
SET OI.Order_Profit_Per_Order = D.Order_Profit_Per_Order
FROM Order_Items OI
JOIN DataCoSupplyChainDataset D
    ON OI.Order_Item_Id = D.Order_Item_Id;

    SELECT *
FROM Order_Items;

UPDATE Shipping
SET Late_delivery_risk =
    CASE
        WHEN Late_delivery_risk = 'True' THEN '1'
        WHEN Late_delivery_risk = 'False' THEN '0'
    END;

Select * from Shipping

ALTER TABLE Order_Items
add Order_Item_Profit_Ratio FLOAT;
UPDATE Order_Items
SET Order_Item_Profit_Ratio =
    Order_Profit_Per_Order / Sales;
  
select Top 10 * from Order_Items


select * from DataCoSupplyChainDataset

ALTER TABLE Orders
add Order_Item_Profit_Ratio FLOAT;


    Select * from Orders

    ALTER TABLE Orders
ADD
    Latitude FLOAT,
    Longitude FLOAT,
    Type VARCHAR(50);

    UPDATE o
SET
    o.Latitude = d.Latitude,
    o.Longitude = d.Longitude,
    o.Type = d.Type
FROM Orders o
INNER JOIN DataCoSupplyChainDataset d
    ON o.Order_Id = d.Order_Id;

ALTER TABLE Orders
ALTER COLUMN order_date_DateOrders DATE;

select * from Orders

ALTER TABLE shipping
ALTER COLUMN shipping_date_DateOrders DATE;

select * from shipping

