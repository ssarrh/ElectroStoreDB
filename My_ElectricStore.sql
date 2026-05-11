create database My_ElectricStore;
use My_ElectricStore;
create table Customer (
CustomerID INT Primary key,
CustomerName VARCHAR(50) not null,
Phone VARCHAR(15)unique,
Email VARCHAR(50)unique,
Address_City VARCHAR(50)
);
create table Supplier (
SupplierID INT Primary key,
SupplierName VARCHAR(50),
Phone VARCHAR(15)not null,
Address_City VARCHAR(50)
);
create table Category (
CategoryID INT Primary key,
CategoryName VARCHAR(50)
);
create table Product (
ProductID INT Primary key,
ProductName VARCHAR(50),
Price DECIMAL(10,2),
Quantity INT,
WarrantyPeriod INT,
SupplierID INT,
CategoryID INT,
constraint chk_quantity check(quantity>=0),
constraint chk_price check(price>0),
foreign key(SupplierID)references Supplier(SupplierID),
foreign key(CategoryID)references Category(CategoryID)
);
create table Orders (
OrderID INT Primary key,
OrderDate DATE not null,
CustomerID INT,
foreign key(CustomerID)references Customer(CustomerID)
);
create table OrderDetails (
OrderDetailsID INT Primary key,
OrderID INT,
ProductID INT,
Quantity INT,
TotalPrice DECIMAL(10,2),
constraint chk_order_quantity check(quantity > 0),
foreign key(OrderID)references Orders(OrderID),
foreign key(ProductID)references Product(ProductID)
);
create table Warranty (
WarrantyID INT Primary key,
ProductID INT,
OrderID INT,
PurchaseDate DATE,
WarrantyEndDate DATE,
constraint chk_warranty_date check (WarrantyEndDate > PurchaseDate),
foreign key(ProductID)references Product(ProductID),
foreign key(OrderID)references Orders (OrderID)
);
insert into Customer values
(1,'Renad','0501111111','renad@gmail.com','Jeddah'),
(2,'Sara','0502222222','sara@gmail.com','Makkah'),
(3,'Jana','0503333333','Jana@gmail.com','Riyadh'),
(4,'norah','0504444444','norah@gmail.com','Jeddah'),
(5,'Lina','0505555555','lina@gmail.com','Taif');
insert into Supplier values
(1,'Samsung saudi home','0501115678','Jeddah'),
(2,'LG middle east','0502228643','Riyadh'),
(3,'Apple gulf','0503331234','Taif'),
(4,'Toshiba agent jeddah','0504440731','Jeddah'),
(5,'Hawawi','0505554598','Makkah');
insert into Category values
(1,'smart Refrigerator'),
(2,'Washing Machine'),
(3,'smart Tv'),
(4,'Microwave'),
(5,'split air conditioner');
insert into Product values
(1,'Samsung Fridge',3000,10,2,1,1),
(2,'LG Washer',2500,8,2,2,2),
(3,'Smart TV',2000,5,3,1,3),
(4,'Microwave',800,6,1,3,4),
(5,'AC Unit',3500,4,2,4,5);
insert into Orders values
(1,'2026-4-1',1),
(2,'2026-4-5',2),
(3,'2026-4-10',3),
(4,'2026-4-15',4),
(5,'2026-4-25',5);
insert into OrderDetails values
(1,1,1,1,3000),
(2,1,3,1,2000),
(3,2,2,1,2500),
(4,3,5,1,3500),
(5,4,4,1,800);

insert into Warranty values
(1,1,1,'2024-4-8','2026-5-12'),
(2,2,3,'2025-1-15','2029-11-15'),
(3,3,2,'2024-6-20','2027-5-23'),
(4,3,5,'2026-4-10','2028-12-10'),
(5,5,2,'2024-4-25','2027-5-23');


select ProductName, Quantity
from Product
where Quantity > 0;

select ProductName, Quantity
from Product
where Quantity < 5;

select CustomerName, Orders.OrderID, ProductName, OrderDetails.Quantity
from Customer
join Orders on Customer.CustomerID = Orders.CustomerID
join OrderDetails on Orders.OrderID = OrderDetails.OrderID
join Product on OrderDetails.ProductID = Product.ProductID;

select ProductName
from Product
where CategoryID = 1;

select *
from Customer;

select ProductName, sum(OrderDetails.Quantity)
from OrderDetails
join Product on OrderDetails.ProductID = Product.ProductID
group by ProductName;

select *
from Warranty
where WarrantyEndDate <='2026-6-1';
