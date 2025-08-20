CREATE TABLE Customer(
CustomerID INT AUTO_INCREMENT PRIMARY KEY,
FirstName VARCHAR(50)  NOT NULL,
LastName VARCHAR(50)  NOT NULL,
Email VARCHAR(100) UNIQUE,
PhoneNumber VARCHAR(15),
Address Text,
CONSTRAINT chk_email CHECK (Email LIKE '% @%.%')
);


CREATE TABLE Supplier(
SupplierID INT AUTO_INCREMENT PRIMARY KEY,
SupplierFirstName VARCHAR(20) NOT NULL,
SupplierLastName VARCHAR(20) NOT NULL,
PhoneNumber VARCHAR(15),
Email VARCHAR(100) UNIQUE,
Address TEXT
);

CREATE TABLE Staff (
StaffID INT AUTO_INCREMENT PRIMARY KEY, 
FirstName VARCHAR(20) NOT NULL,
LastName VARCHAR(20) NOT NULL,
Gender VARCHAR(7),
DateofBirth DATE NOT NULL,
Position VARCHAR(50) NOT NULL,
PhoneNumber VARCHAR(15),
Email VARCHAR(100) UNIQUE,
Address TEXT,
DateHired DATE NOT NULL,
CONSTRAINT chk_email CHECK( Email LIKE '% @%.%') 
);

CREATE TABLE Product(
ProductID INT AUTO_INCREMENT PRIMARY KEY,
ProductName VARCHAR(100),
Category VARCHAR(50),
Description TEXT,
Price DECIMAL(10,2),
StockQuantity INT,
SupplierID INT
);

CREATE TABLE Category(
CategoryID INT AUTO_INCREMENT PRIMARY KEY,
ProductID INT,
CategoryName VARCHAR(50),
Description TEXT,
FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

Create Table purchase(
PurchaseID INT AUTO_INCREMENT PRIMARY KEY,
StaffID INT,
SupplierID INT,
PurchaseDate DATE, 
TotalCost DECIMAL(10,2),
FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID),
FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);


CREATE TABLE `Order`(
OrderID INT AUTO_INCREMENT PRIMARY KEY,
CustomerID INT,
OrderDate DATE NOT NULL,
TotalAmount DECIMAL(10,2),
PaymentMethod VARCHAR(20),
FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


CREATE TABLE OrderItem ( 
OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
OrderID INT,
ProductID INT,
Quantity INT,
Price DECIMAL(10,2),
TotalPrice DECIMAL(10,2),
FOREIGN KEY (OrderID) REFERENCES `Order`(OrderID),
FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

CREATE TABLE Payment(
PaymentID INT AUTO_INCREMENT PRIMARY KEY,
OrderID INT,
PaymentDate DATE, 
AmountPaid DECIMAL(10,2),
PaymentMethod VARCHAR(100),
FOREIGN KEY (OrderID) REFERENCES `Order`(OrderID) 
); 


