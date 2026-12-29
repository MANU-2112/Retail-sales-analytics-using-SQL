
-- ==========================================
-- RETAIL SALES ANALYTICS DATABASE
-- ==========================================

-- Clean up existing tables
DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Stores;

-- ==========================================
-- 1. STORES
-- ==========================================

CREATE TABLE Stores (
    StoreID INT PRIMARY KEY,
    StoreName VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50)
);

INSERT INTO Stores VALUES
(1, 'Hyderabad Central', 'Hyderabad', 'Telangana'),
(2, 'Bangalore Mall', 'Bangalore', 'Karnataka'),
(3, 'Chennai Plaza', 'Chennai', 'Tamil Nadu'),
(4, 'Mumbai Outlet', 'Mumbai', 'Maharashtra');

-- ==========================================
-- 2. EMPLOYEES
-- ==========================================

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    ManagerID INT NULL,
    StoreID INT,
    Salary DECIMAL(10,2),
    HireDate DATE,
    FOREIGN KEY (StoreID) REFERENCES Stores(StoreID),
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID)
);

INSERT INTO Employees VALUES
(101, 'Rahul', NULL, 1, 85000, '2020-01-15'),
(102, 'Priya', 101, 1, 55000, '2021-03-10'),
(103, 'Arjun', 101, 1, 45000, '2022-06-20'),
(104, 'Sneha', NULL, 2, 90000, '2019-05-12'),
(105, 'Kiran', 104, 2, 60000, '2021-08-15'),
(106, 'Meera', 104, 2, 48000, '2023-01-10'),
(107, 'Vikram', NULL, 3, 80000, '2020-09-01'),
(108, 'Ananya', 107, 3, 52000, '2022-02-14'),
(109, 'Rohit', 107, 3, 46000, '2023-04-18'),
(110, 'Divya', NULL, 4, 95000, '2018-11-11'),
(111, 'Amit', 110, 4, 62000, '2021-07-22'),
(112, 'Neha', 110, 4, 50000, '2022-12-05');

-- ==========================================
-- 3. CUSTOMERS
-- ==========================================

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    RegistrationDate DATE
);

INSERT INTO Customers VALUES
(201, 'Aarav', 'Hyderabad', '2023-01-10'),
(202, 'Ishita', 'Bangalore', '2023-02-15'),
(203, 'Kabir', 'Chennai', '2023-03-20'),
(204, 'Diya', 'Mumbai', '2023-04-12'),
(205, 'Aditya', 'Hyderabad', '2023-05-25'),
(206, 'Anika', 'Bangalore', '2023-06-18'),
(207, 'Rohan', 'Chennai', '2023-07-05'),
(208, 'Saanvi', 'Mumbai', '2023-08-22'),
(209, 'Vihaan', 'Hyderabad', '2023-09-14'),
(210, 'Myra', 'Bangalore', '2023-10-30'),
(211, 'Reyansh', 'Mumbai', '2024-01-15'),
(212, 'Tara', 'Hyderabad', '2024-02-20');

-- ==========================================
-- 4. PRODUCTS
-- ==========================================

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    StockQuantity INT
);

INSERT INTO Products VALUES
(301, 'Laptop', 'Electronics', 65000, 20),
(302, 'Smartphone', 'Electronics', 30000, 35),
(303, 'Headphones', 'Electronics', 2500, 100),
(304, 'Office Chair', 'Furniture', 8000, 25),
(305, 'Study Table', 'Furniture', 12000, 15),
(306, 'Notebook', 'Stationery', 100, 500),
(307, 'Pen Set', 'Stationery', 250, 300),
(308, 'Monitor', 'Electronics', 18000, 30),
(309, 'Keyboard', 'Electronics', 1500, 75),
(310, 'Bookshelf', 'Furniture', 9500, 10);

-- ==========================================
-- 5. ORDERS
-- ==========================================

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    EmployeeID INT,
    StoreID INT,
    OrderDate DATE,
    OrderStatus VARCHAR(30),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (StoreID) REFERENCES Stores(StoreID)
);

INSERT INTO Orders VALUES
(1001, 201, 102, 1, '2024-01-05', 'Completed'),
(1002, 202, 105, 2, '2024-01-08', 'Completed'),
(1003, 203, 108, 3, '2024-01-12', 'Completed'),
(1004, 201, 103, 1, '2024-02-02', 'Completed'),
(1005, 204, 111, 4, '2024-02-10', 'Cancelled'),
(1006, 205, 102, 1, '2024-02-15', 'Completed'),
(1007, 206, 106, 2, '2024-03-01', 'Completed'),
(1008, 207, 109, 3, '2024-03-05', 'Completed'),
(1009, 208, 111, 4, '2024-03-12', 'Completed'),
(1010, 202, 105, 2, '2024-03-20', 'Completed'),
(1011, 209, 103, 1, '2024-04-02', 'Completed'),
(1012, 210, 106, 2, '2024-04-10', 'Cancelled'),
(1013, 203, 108, 3, '2024-04-15', 'Completed'),
(1014, 211, 112, 4, '2024-05-01', 'Completed'),
(1015, 201, 102, 1, '2024-05-10', 'Completed'),
(1016, 205, 103, 1, '2024-05-15', 'Completed'),
(1017, 206, 105, 2, '2024-06-01', 'Completed'),
(1018, 207, 109, 3, '2024-06-12', 'Completed'),
(1019, 212, 102, 1, '2024-06-20', 'Completed'),
(1020, 204, 111, 4, '2024-07-05', 'Completed'),
(1021, 208, 112, 4, '2024-07-12', 'Completed'),
(1022, 209, 103, 1, '2024-07-20', 'Completed'),
(1023, 210, 106, 2, '2024-08-02', 'Completed'),
(1024, 211, 112, 4, '2024-08-15', 'Cancelled'),
(1025, 212, 102, 1, '2024-08-25', 'Completed');

-- ==========================================
-- 6. ORDER DETAILS
-- ==========================================

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails VALUES
(1,1001,301,1,65000),
(2,1001,303,2,2500),
(3,1002,302,1,30000),
(4,1002,309,2,1500),
(5,1003,304,2,8000),
(6,1003,306,10,100),
(7,1004,301,1,65000),
(8,1004,308,1,18000),
(9,1005,302,1,30000),
(10,1006,305,1,12000),
(11,1006,307,5,250),
(12,1007,303,3,2500),
(13,1007,309,2,1500),
(14,1008,301,1,65000),
(15,1008,306,20,100),
(16,1009,310,2,9500),
(17,1010,302,2,30000),
(18,1010,303,2,2500),
(19,1011,308,2,18000),
(20,1011,309,3,1500),
(21,1012,304,1,8000),
(22,1013,305,2,12000),
(23,1013,307,10,250),
(24,1014,301,1,65000),
(25,1014,302,1,30000),
(26,1015,303,5,2500),
(27,1015,306,15,100),
(28,1016,308,1,18000),
(29,1016,309,4,1500),
(30,1017,302,1,30000),
(31,1017,304,1,8000),
(32,1018,301,1,65000),
(33,1018,310,1,9500),
(34,1019,306,50,100),
(35,1019,307,20,250),
(36,1020,305,1,12000),
(37,1020,304,2,8000),
(38,1021,310,1,9500),
(39,1021,308,1,18000),
(40,1022,301,1,65000),
(41,1022,303,4,2500),
(42,1023,302,1,30000),
(43,1023,309,5,1500),
(44,1024,301,1,65000),
(45,1025,308,2,18000),
(46,1025,303,3,2500);
