-- Create Suppliers table
CREATE TABLE Suppliers (
    SupplierID VARCHAR(20) PRIMARY KEY,
    SupplierName VARCHAR(100),
    ContactPerson VARCHAR(100),
    PhoneNumber BIGINT,
    Email VARCHAR(100),
    Address VARCHAR(100)
);

-- Create Users table
CREATE TABLE Users (
    UserID VARCHAR(20) PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Role VARCHAR(50)
);

-- Create Products table
CREATE TABLE Products (
    ProductID VARCHAR(20) PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(100),
    Quantity INT,
    ExpireDate DATE,
    SupplierID VARCHAR(20),
    PurchaseDate DATE,
    AlertExpiring VARCHAR(50),
    Barcode INT,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

-- Create Sales table
CREATE TABLE Sales (
    SaleID VARCHAR(20) PRIMARY KEY,
    ProductID VARCHAR(20),
    ProductName VARCHAR(100),
    QuantitySold INT,
    CustomerName VARCHAR(100),
    UserID VARCHAR(20),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- Create Stock Transactions table
CREATE TABLE StockTransactions (
    TransactionID VARCHAR(20) PRIMARY KEY,
    ProductID VARCHAR(20),
    TransactionType VARCHAR(50),
    Quantity INT,
    Date DATE,
    UserID VARCHAR(20),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- Insert Suppliers
INSERT INTO Suppliers VALUES ('SUP-001', 'FreshDairy', 'Gueldon', 77291113, 'Gueldon@Dairy.dj', 'Pk13');
INSERT INTO Suppliers VALUES ('SUP-002', 'PharmaPlus', 'Saada', 77714171, 'Saada@Pharma.dj', 'Gabode');
INSERT INTO Suppliers VALUES ('SUP-003', 'GrainWorld', 'Hassan', 77811980, 'Hassan@Grain.dj', 'Gabode1');
INSERT INTO Suppliers VALUES ('SUP-004', 'DrinkCo', 'Rahma', 77456235, 'Rahma@Drinco.dj', 'Balbala');
INSERT INTO Suppliers VALUES ('SUP-005', 'CleanSupplies', 'Omar', 77844213, 'Omar@Clean.dj', 'Hodan');

-- Insert Users
INSERT INTO Users VALUES ('USER-001', 'Ibrahim Hassan', 'Ibrahimofficiel180@gmail.com', 'Admin');
INSERT INTO Users VALUES ('USER-002', 'Elabeh Hassan', 'ELA@gmail.com', 'Staff');
INSERT INTO Users VALUES ('USER-003', 'Amin Hassan', 'Amin@Dmoney.dj', 'Staff');

-- Insert Products
INSERT INTO Products VALUES ('PROD-001', 'Milk', 'Dairy', 20, '2025-09-15', 'SUP-001', '2025-08-20', 'Expiring Soon', 1);
INSERT INTO Products VALUES ('PROD-002', 'Paracetamol', 'Medicine', 50, '2025-01-10', 'SUP-002', '2025-08-10', 'Expired', 2);
INSERT INTO Products VALUES ('PROD-003', 'Rice', 'Food Grains', 100, '2026-06-01', 'SUP-003', '2025-08-01', 'Not Yet', 3);
INSERT INTO Products VALUES ('PROD-004', 'Juice', 'Beverages', 30, '2025-09-10', 'SUP-004', '2025-08-18', 'Expiring Soon', 4);
INSERT INTO Products VALUES ('PROD-005', 'Soap', 'Hygiene', 40, '2027-03-20', 'SUP-005', '2025-08-15', 'Not Yet', 5);

-- Insert Sales
INSERT INTO Sales VALUES ('SALE-001', 'PROD-001', 'Milk', 12, 'Hawa Hassan', 'USER-001');
INSERT INTO Sales VALUES ('SALE-002', 'PROD-002', 'Paracetamol', 20, 'Neima Omar', 'USER-002');
INSERT INTO Sales VALUES ('SALE-003', 'PROD-003', 'Rice', 14, 'Ali Youssouf', 'USER-003');
INSERT INTO Sales VALUES ('SALE-004', 'PROD-004', 'Juice', 9, 'Mokhtar Farhan', 'USER-001');
INSERT INTO Sales VALUES ('SALE-005', 'PROD-005', 'Soap', 17, 'Med Amin', 'USER-002');

-- Insert Stock Transactions
INSERT INTO StockTransactions VALUES ('TRANS-001', 'PROD-001', 'Stock in', 100, '2024-05-31', 'USER-001');
INSERT INTO StockTransactions VALUES ('TRANS-002', 'PROD-001', 'Stock out', 20, '2025-10-25', 'USER-002');
INSERT INTO StockTransactions VALUES ('TRANS-003', 'PROD-003', 'Stock in', 30, '2023-06-25', 'USER-003');
INSERT INTO StockTransactions VALUES ('TRANS-004', 'PROD-004', 'Stock in', 82, '2025-01-05', 'USER-002');
INSERT INTO StockTransactions VALUES ('TRANS-005', 'PROD-005', 'Stock out', 10, '2025-08-29', 'USER-001');
