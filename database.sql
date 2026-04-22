CREATE TABLE Vendors (Id INT PRIMARY KEY, Name NVARCHAR(100));
CREATE TABLE ProductTypes (Id INT PRIMARY KEY, Name NVARCHAR(100));
CREATE TABLE Category (Id INT PRIMARY KEY, Name NVARCHAR(100));
CREATE TABLE Products (
    Id INT PRIMARY KEY, 
    Price DECIMAL(18,2), 
    IdVendor INT FOREIGN KEY REFERENCES Vendors(Id),
    IdProductType INT FOREIGN KEY REFERENCES ProductTypes(Id),
    Model NVARCHAR(100),
    IdCategory INT FOREIGN KEY REFERENCES Category(Id)
);

INSERT INTO Vendors VALUES (1, 'Asus'), (2, 'Apple'), (3, 'Dell'), (4, 'HP'), (5, 'Samsung');
INSERT INTO ProductTypes VALUES (1, 'Laptop'), (2, 'Smartphone'), (3, 'Monitor'), (4, 'Tablet'), (5, 'Mouse');
INSERT INTO Category VALUES (1, 'Electronics'), (2, 'Accessories'), (3, 'Office'), (4, 'Gaming'), (5, 'Home');

INSERT INTO Products VALUES 
(1, 45000.00, 1, 1, 'ROG Strix', 4),
(2, 60000.00, 2, 2, 'iPhone 15', 1),
(3, 12000.00, 3, 3, 'UltraSharp 27', 1),
(4, 25000.00, 4, 1, 'Pavilion', 3),
(5, 3500.00, 5, 4, 'Galaxy Tab', 1);