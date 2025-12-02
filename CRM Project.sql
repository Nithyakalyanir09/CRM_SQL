create database customer_Relationship_Management;
use customer_Relationship_Management;
-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    city VARCHAR(50),
    join_date DATE
);

-- Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- OrderDetails Table
CREATE TABLE OrderDetails (
    detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- SupportTickets Table
CREATE TABLE SupportTickets (
    ticket_id INT PRIMARY KEY,
    customer_id INT,
    ticket_date DATE,
    status VARCHAR(20),
    issue_type VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Feedback Table
CREATE TABLE Feedback (
    feedback_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comments VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Customers VALUES (1, 'Customer_1', 'customer1@mail.com', '+918746317213', 'Bangalore', '2015-04-13');
INSERT INTO Customers VALUES (2, 'Customer_2', 'customer2@mail.com', '+919184935163', 'Mumbai', '2017-09-30');
INSERT INTO Customers VALUES (3, 'Customer_3', 'customer3@mail.com', '+916958682846', 'Chennai', '2016-02-24');
INSERT INTO Customers VALUES (4, 'Customer_4', 'customer4@mail.com', '+918906402157', 'Hyderabad', '2015-12-23');
INSERT INTO Customers VALUES (5, 'Customer_5', 'customer5@mail.com', '+918536146025', 'Delhi', '2015-05-11');
INSERT INTO Customers VALUES (6, 'Customer_6', 'customer6@mail.com', '+916127978094', 'Bangalore', '2017-06-14');
INSERT INTO Customers VALUES (7, 'Customer_7', 'customer7@mail.com', '+916999270936', 'Hyderabad', '2021-10-01');
INSERT INTO Customers VALUES (8, 'Customer_8', 'customer8@mail.com', '+916113971123', 'Hyderabad', '2017-03-25');
INSERT INTO Customers VALUES (9, 'Customer_9', 'customer9@mail.com', '+919075280817', 'Hyderabad', '2019-09-15');
INSERT INTO Customers VALUES (10, 'Customer_10', 'customer10@mail.com', '+916946785248', 'Delhi', '2021-08-10');
INSERT INTO Customers VALUES (11, 'Customer_11', 'customer11@mail.com', '+917194819984', 'Bangalore', '2016-10-15');
INSERT INTO Customers VALUES (12, 'Customer_12', 'customer12@mail.com', '+918998485882', 'Delhi', '2018-10-25');
INSERT INTO Customers VALUES (13, 'Customer_13', 'customer13@mail.com', '+917193448329', 'Chennai', '2017-05-31');
INSERT INTO Customers VALUES (14, 'Customer_14', 'customer14@mail.com', '+919279182318', 'Mumbai', '2016-02-23');
INSERT INTO Customers VALUES (15, 'Customer_15', 'customer15@mail.com', '+916398340369', 'Delhi', '2016-02-01');
INSERT INTO Customers VALUES (16, 'Customer_16', 'customer16@mail.com', '+917541804686', 'Mumbai', '2021-10-08');
INSERT INTO Customers VALUES (17, 'Customer_17', 'customer17@mail.com', '+917136108454', 'Bangalore', '2020-02-25');
INSERT INTO Customers VALUES (18, 'Customer_18', 'customer18@mail.com', '+918303082117', 'Bangalore', '2019-03-31');
INSERT INTO Customers VALUES (19, 'Customer_19', 'customer19@mail.com', '+916338444264', 'Hyderabad', '2018-04-15');
INSERT INTO Customers VALUES (20, 'Customer_20', 'customer20@mail.com', '+919562265906', 'Hyderabad', '2019-01-21');
INSERT INTO Customers VALUES (21, 'Customer_21', 'customer21@mail.com', '+918479708607', 'Chennai', '2022-11-25');
INSERT INTO Customers VALUES (22, 'Customer_22', 'customer22@mail.com', '+916298737106', 'Bangalore', '2022-06-01');
INSERT INTO Customers VALUES (23, 'Customer_23', 'customer23@mail.com', '+916978815630', 'Mumbai', '2015-11-23');
INSERT INTO Customers VALUES (24, 'Customer_24', 'customer24@mail.com', '+919673561638', 'Chennai', '2016-02-18');
INSERT INTO Customers VALUES (25, 'Customer_25', 'customer25@mail.com', '+917632629719', 'Mumbai', '2020-02-01');
INSERT INTO Customers VALUES (26, 'Customer_26', 'customer26@mail.com', '+918730243887', 'Mumbai', '2016-10-28');
INSERT INTO Customers VALUES (27, 'Customer_27', 'customer27@mail.com', '+917589915144', 'Mumbai', '2017-05-08');
INSERT INTO Customers VALUES (28, 'Customer_28', 'customer28@mail.com', '+918878380452', 'Mumbai', '2022-11-14');
INSERT INTO Customers VALUES (29, 'Customer_29', 'customer29@mail.com', '+918935814872', 'Bangalore', '2021-10-31');
INSERT INTO Customers VALUES (30, 'Customer_30', 'customer30@mail.com', '+918727210979', 'Chennai', '2020-12-27');
INSERT INTO Customers VALUES (31, 'Customer_31', 'customer31@mail.com', '+919131575764', 'Chennai', '2016-10-31');
INSERT INTO Customers VALUES (32, 'Customer_32', 'customer32@mail.com', '+917985392498', 'Delhi', '2018-01-10');
INSERT INTO Customers VALUES (33, 'Customer_33', 'customer33@mail.com', '+919974524834', 'Hyderabad', '2017-06-18');
INSERT INTO Customers VALUES (34, 'Customer_34', 'customer34@mail.com', '+918940395823', 'Mumbai', '2015-08-18');
INSERT INTO Customers VALUES (35, 'Customer_35', 'customer35@mail.com', '+916983753977', 'Bangalore', '2018-07-16');
INSERT INTO Customers VALUES (36, 'Customer_36', 'customer36@mail.com', '+917722989659', 'Mumbai', '2015-09-29');
INSERT INTO Customers VALUES (37, 'Customer_37', 'customer37@mail.com', '+916906164396', 'Hyderabad', '2018-07-12');
INSERT INTO Customers VALUES (38, 'Customer_38', 'customer38@mail.com', '+916913224047', 'Delhi', '2019-06-09');
INSERT INTO Customers VALUES (39, 'Customer_39', 'customer39@mail.com', '+919799685197', 'Delhi', '2016-08-08');
INSERT INTO Customers VALUES (40, 'Customer_40', 'customer40@mail.com', '+917137651678', 'Chennai', '2017-10-07');
INSERT INTO Customers VALUES (41, 'Customer_41', 'customer41@mail.com', '+919199703321', 'Hyderabad', '2021-01-16');
INSERT INTO Customers VALUES (42, 'Customer_42', 'customer42@mail.com', '+917128466620', 'Hyderabad', '2019-10-21');
INSERT INTO Customers VALUES (43, 'Customer_43', 'customer43@mail.com', '+919856119925', 'Hyderabad', '2019-06-24');
INSERT INTO Customers VALUES (44, 'Customer_44', 'customer44@mail.com', '+917554762903', 'Chennai', '2016-07-20');
INSERT INTO Customers VALUES (45, 'Customer_45', 'customer45@mail.com', '+918188398760', 'Delhi', '2016-01-08');
INSERT INTO Customers VALUES (46, 'Customer_46', 'customer46@mail.com', '+919246059658', 'Bangalore', '2016-03-25');
INSERT INTO Customers VALUES (47, 'Customer_47', 'customer47@mail.com', '+916656448479', 'Chennai', '2022-08-19');
INSERT INTO Customers VALUES (48, 'Customer_48', 'customer48@mail.com', '+917813163240', 'Hyderabad', '2015-09-18');
INSERT INTO Customers VALUES (49, 'Customer_49', 'customer49@mail.com', '+917652563013', 'Delhi', '2021-09-06');
INSERT INTO Customers VALUES (50, 'Customer_50', 'customer50@mail.com', '+918010258946', 'Hyderabad', '2017-10-26');

INSERT INTO Products VALUES (1, 'Product_1', 'Furniture', 4317.82);
INSERT INTO Products VALUES (2, 'Product_2', 'Electronics', 3433.39);
INSERT INTO Products VALUES (3, 'Product_3', 'Electronics', 3440.38);
INSERT INTO Products VALUES (4, 'Product_4', 'Furniture', 3779.3);
INSERT INTO Products VALUES (5, 'Product_5', 'Groceries', 646.61);
INSERT INTO Products VALUES (6, 'Product_6', 'Books', 874.97);
INSERT INTO Products VALUES (7, 'Product_7', 'Electronics', 4773.7);
INSERT INTO Products VALUES (8, 'Product_8', 'Groceries', 4862.25);
INSERT INTO Products VALUES (9, 'Product_9', 'Clothing', 2587.64);
INSERT INTO Products VALUES (10, 'Product_10', 'Electronics', 4365.54);
INSERT INTO Products VALUES (11, 'Product_11', 'Groceries', 4224.18);
INSERT INTO Products VALUES (12, 'Product_12', 'Furniture', 3083.95);
INSERT INTO Products VALUES (13, 'Product_13', 'Clothing', 1932.18);
INSERT INTO Products VALUES (14, 'Product_14', 'Clothing', 2742.96);
INSERT INTO Products VALUES (15, 'Product_15', 'Furniture', 4600.62);
INSERT INTO Products VALUES (16, 'Product_16', 'Furniture', 1688.36);
INSERT INTO Products VALUES (17, 'Product_17', 'Electronics', 648.15);
INSERT INTO Products VALUES (18, 'Product_18', 'Groceries', 4405.74);
INSERT INTO Products VALUES (19, 'Product_19', 'Groceries', 1273.32);
INSERT INTO Products VALUES (20, 'Product_20', 'Clothing', 4402.25);

INSERT INTO Orders VALUES (1, 6, '2020-06-24', 'Cancelled');
INSERT INTO Orders VALUES (2, 5, '2022-12-26', 'Shipped');
INSERT INTO Orders VALUES (3, 9, '2022-08-31', 'Shipped');
INSERT INTO Orders VALUES (4, 17, '2022-12-16', 'Cancelled');
INSERT INTO Orders VALUES (5, 14, '2023-01-09', 'Shipped');
INSERT INTO Orders VALUES (6, 46, '2021-09-30', 'Cancelled');
INSERT INTO Orders VALUES (7, 43, '2023-08-23', 'Delivered');
INSERT INTO Orders VALUES (8, 29, '2022-11-25', 'Cancelled');
INSERT INTO Orders VALUES (9, 8, '2021-05-22', 'Shipped');
INSERT INTO Orders VALUES (10, 5, '2021-11-23', 'Pending');
INSERT INTO Orders VALUES (11, 38, '2023-02-08', 'Shipped');
INSERT INTO Orders VALUES (12, 38, '2021-03-27', 'Pending');
INSERT INTO Orders VALUES (13, 5, '2023-07-16', 'Pending');
INSERT INTO Orders VALUES (14, 15, '2020-05-18', 'Pending');
INSERT INTO Orders VALUES (15, 22, '2020-05-25', 'Shipped');
INSERT INTO Orders VALUES (16, 18, '2022-09-21', 'Shipped');
INSERT INTO Orders VALUES (17, 35, '2020-09-27', 'Cancelled');
INSERT INTO Orders VALUES (18, 16, '2022-08-26', 'Cancelled');
INSERT INTO Orders VALUES (19, 13, '2020-07-12', 'Pending');
INSERT INTO Orders VALUES (20, 43, '2022-06-01', 'Delivered');
INSERT INTO Orders VALUES (21, 28, '2022-04-21', 'Cancelled');
INSERT INTO Orders VALUES (22, 47, '2020-04-20', 'Pending');
INSERT INTO Orders VALUES (23, 4, '2022-04-04', 'Delivered');
INSERT INTO Orders VALUES (24, 7, '2021-05-24', 'Shipped');
INSERT INTO Orders VALUES (25, 13, '2023-01-03', 'Cancelled');
INSERT INTO Orders VALUES (26, 9, '2022-05-14', 'Shipped');
INSERT INTO Orders VALUES (27, 18, '2022-08-05', 'Shipped');
INSERT INTO Orders VALUES (28, 5, '2022-06-26', 'Pending');
INSERT INTO Orders VALUES (29, 4, '2023-08-28', 'Pending');
INSERT INTO Orders VALUES (30, 6, '2021-04-29', 'Shipped');
INSERT INTO Orders VALUES (31, 27, '2022-09-21', 'Cancelled');
INSERT INTO Orders VALUES (32, 14, '2022-04-01', 'Pending');
INSERT INTO Orders VALUES (33, 11, '2022-02-15', 'Pending');
INSERT INTO Orders VALUES (34, 25, '2021-06-27', 'Cancelled');
INSERT INTO Orders VALUES (35, 19, '2022-05-16', 'Cancelled');
INSERT INTO Orders VALUES (36, 10, '2021-01-23', 'Delivered');
INSERT INTO Orders VALUES (37, 14, '2020-04-29', 'Pending');
INSERT INTO Orders VALUES (38, 48, '2021-10-04', 'Pending');
INSERT INTO Orders VALUES (39, 4, '2023-04-11', 'Cancelled');
INSERT INTO Orders VALUES (40, 33, '2022-12-23', 'Shipped');
INSERT INTO Orders VALUES (41, 4, '2022-11-06', 'Pending');
INSERT INTO Orders VALUES (42, 12, '2020-05-20', 'Pending');
INSERT INTO Orders VALUES (43, 44, '2021-04-26', 'Cancelled');
INSERT INTO Orders VALUES (44, 8, '2023-03-12', 'Shipped');
INSERT INTO Orders VALUES (45, 38, '2023-05-02', 'Pending');
INSERT INTO Orders VALUES (46, 40, '2020-06-16', 'Cancelled');
INSERT INTO Orders VALUES (47, 43, '2023-04-10', 'Delivered');
INSERT INTO Orders VALUES (48, 17, '2021-02-22', 'Delivered');
INSERT INTO Orders VALUES (49, 16, '2021-06-27', 'Cancelled');
INSERT INTO Orders VALUES (50, 9, '2023-08-14', 'Delivered');
INSERT INTO Orders VALUES (51, 30, '2021-10-09', 'Pending');
INSERT INTO Orders VALUES (52, 1, '2022-07-27', 'Pending');
INSERT INTO Orders VALUES (53, 5, '2023-01-06', 'Shipped');
INSERT INTO Orders VALUES (54, 33, '2021-06-27', 'Shipped');
INSERT INTO Orders VALUES (55, 23, '2020-05-20', 'Shipped');
INSERT INTO Orders VALUES (56, 24, '2021-08-06', 'Shipped');
INSERT INTO Orders VALUES (57, 29, '2023-01-17', 'Delivered');
INSERT INTO Orders VALUES (58, 40, '2023-09-01', 'Pending');
INSERT INTO Orders VALUES (59, 43, '2023-02-09', 'Delivered');
INSERT INTO Orders VALUES (60, 43, '2020-07-31', 'Shipped');
INSERT INTO Orders VALUES (61, 17, '2020-08-24', 'Pending');
INSERT INTO Orders VALUES (62, 48, '2023-02-07', 'Shipped');
INSERT INTO Orders VALUES (63, 18, '2021-07-31', 'Shipped');
INSERT INTO Orders VALUES (64, 46, '2021-12-03', 'Shipped');
INSERT INTO Orders VALUES (65, 44, '2023-07-22', 'Delivered');
INSERT INTO Orders VALUES (66, 33, '2022-09-27', 'Delivered');
INSERT INTO Orders VALUES (67, 4, '2020-07-08', 'Cancelled');
INSERT INTO Orders VALUES (68, 18, '2020-03-31', 'Pending');
INSERT INTO Orders VALUES (69, 22, '2020-09-24', 'Delivered');
INSERT INTO Orders VALUES (70, 11, '2022-06-23', 'Cancelled');
INSERT INTO Orders VALUES (71, 36, '2020-01-20', 'Pending');
INSERT INTO Orders VALUES (72, 5, '2020-11-01', 'Pending');
INSERT INTO Orders VALUES (73, 24, '2023-04-07', 'Shipped');
INSERT INTO Orders VALUES (74, 28, '2020-09-18', 'Pending');
INSERT INTO Orders VALUES (75, 20, '2022-01-16', 'Pending');
INSERT INTO Orders VALUES (76, 23, '2021-03-06', 'Shipped');
INSERT INTO Orders VALUES (77, 43, '2020-07-29', 'Delivered');
INSERT INTO Orders VALUES (78, 50, '2023-02-20', 'Cancelled');
INSERT INTO Orders VALUES (79, 40, '2020-11-12', 'Shipped');
INSERT INTO Orders VALUES (80, 11, '2020-12-28', 'Cancelled');
INSERT INTO Orders VALUES (81, 2, '2021-01-02', 'Delivered');
INSERT INTO Orders VALUES (82, 27, '2021-05-23', 'Delivered');
INSERT INTO Orders VALUES (83, 11, '2020-08-09', 'Cancelled');
INSERT INTO Orders VALUES (84, 3, '2022-08-21', 'Shipped');
INSERT INTO Orders VALUES (85, 13, '2022-07-31', 'Delivered');
INSERT INTO Orders VALUES (86, 20, '2021-04-11', 'Shipped');
INSERT INTO Orders VALUES (87, 2, '2021-01-30', 'Cancelled');
INSERT INTO Orders VALUES (88, 22, '2021-07-24', 'Pending');
INSERT INTO Orders VALUES (89, 50, '2021-07-25', 'Delivered');
INSERT INTO Orders VALUES (90, 42, '2022-11-09', 'Cancelled');
INSERT INTO Orders VALUES (91, 44, '2023-01-03', 'Delivered');
INSERT INTO Orders VALUES (92, 2, '2020-08-24', 'Delivered');
INSERT INTO Orders VALUES (93, 12, '2023-04-04', 'Delivered');
INSERT INTO Orders VALUES (94, 3, '2020-08-10', 'Cancelled');
INSERT INTO Orders VALUES (95, 23, '2021-10-04', 'Cancelled');
INSERT INTO Orders VALUES (96, 39, '2022-11-13', 'Pending');
INSERT INTO Orders VALUES (97, 25, '2023-03-26', 'Shipped');
INSERT INTO Orders VALUES (98, 17, '2020-03-31', 'Cancelled');
INSERT INTO Orders VALUES (99, 1, '2022-11-30', 'Shipped');
INSERT INTO Orders VALUES (100, 24, '2022-06-02', 'Pending');

INSERT INTO OrderDetails VALUES (1, 86, 11, 5);
INSERT INTO OrderDetails VALUES (2, 41, 4, 3);
INSERT INTO OrderDetails VALUES (3, 65, 10, 4);
INSERT INTO OrderDetails VALUES (4, 42, 13, 3);
INSERT INTO OrderDetails VALUES (5, 71, 5, 2);
INSERT INTO OrderDetails VALUES (6, 54, 13, 2);
INSERT INTO OrderDetails VALUES (7, 79, 19, 3);
INSERT INTO OrderDetails VALUES (8, 52, 18, 1);
INSERT INTO OrderDetails VALUES (9, 39, 10, 2);
INSERT INTO OrderDetails VALUES (10, 56, 19, 5);
INSERT INTO OrderDetails VALUES (11, 84, 11, 4);
INSERT INTO OrderDetails VALUES (12, 57, 15, 2);
INSERT INTO OrderDetails VALUES (13, 66, 16, 2);
INSERT INTO OrderDetails VALUES (14, 85, 3, 3);
INSERT INTO OrderDetails VALUES (15, 66, 20, 3);
INSERT INTO OrderDetails VALUES (16, 12, 8, 3);
INSERT INTO OrderDetails VALUES (17, 29, 7, 2);
INSERT INTO OrderDetails VALUES (18, 4, 2, 2);
INSERT INTO OrderDetails VALUES (19, 61, 20, 1);
INSERT INTO OrderDetails VALUES (20, 59, 14, 5);
INSERT INTO OrderDetails VALUES (21, 25, 13, 4);
INSERT INTO OrderDetails VALUES (22, 52, 8, 2);
INSERT INTO OrderDetails VALUES (23, 84, 1, 1);
INSERT INTO OrderDetails VALUES (24, 100, 14, 2);
INSERT INTO OrderDetails VALUES (25, 23, 17, 4);
INSERT INTO OrderDetails VALUES (26, 7, 18, 2);
INSERT INTO OrderDetails VALUES (27, 16, 15, 2);
INSERT INTO OrderDetails VALUES (28, 60, 17, 5);
INSERT INTO OrderDetails VALUES (29, 77, 11, 4);
INSERT INTO OrderDetails VALUES (30, 79, 17, 4);
INSERT INTO OrderDetails VALUES (31, 71, 15, 2);
INSERT INTO OrderDetails VALUES (32, 96, 16, 4);
INSERT INTO OrderDetails VALUES (33, 34, 8, 3);
INSERT INTO OrderDetails VALUES (34, 99, 17, 4);
INSERT INTO OrderDetails VALUES (35, 81, 8, 3);
INSERT INTO OrderDetails VALUES (36, 57, 3, 3);
INSERT INTO OrderDetails VALUES (37, 31, 9, 3);
INSERT INTO OrderDetails VALUES (38, 41, 18, 1);
INSERT INTO OrderDetails VALUES (39, 18, 5, 2);
INSERT INTO OrderDetails VALUES (40, 50, 5, 2);
INSERT INTO OrderDetails VALUES (41, 9, 14, 4);
INSERT INTO OrderDetails VALUES (42, 43, 18, 4);
INSERT INTO OrderDetails VALUES (43, 54, 2, 2);
INSERT INTO OrderDetails VALUES (44, 54, 13, 5);
INSERT INTO OrderDetails VALUES (45, 90, 1, 5);
INSERT INTO OrderDetails VALUES (46, 49, 16, 1);
INSERT INTO OrderDetails VALUES (47, 46, 10, 4);
INSERT INTO OrderDetails VALUES (48, 54, 18, 5);
INSERT INTO OrderDetails VALUES (49, 78, 8, 4);
INSERT INTO OrderDetails VALUES (50, 29, 9, 4);
INSERT INTO OrderDetails VALUES (51, 63, 1, 4);
INSERT INTO OrderDetails VALUES (52, 44, 13, 2);
INSERT INTO OrderDetails VALUES (53, 60, 5, 5);
INSERT INTO OrderDetails VALUES (54, 69, 1, 4);
INSERT INTO OrderDetails VALUES (55, 76, 19, 1);
INSERT INTO OrderDetails VALUES (56, 11, 14, 2);
INSERT INTO OrderDetails VALUES (57, 60, 6, 1);
INSERT INTO OrderDetails VALUES (58, 34, 13, 3);
INSERT INTO OrderDetails VALUES (59, 28, 15, 3);
INSERT INTO OrderDetails VALUES (60, 44, 13, 3);
INSERT INTO OrderDetails VALUES (61, 97, 14, 3);
INSERT INTO OrderDetails VALUES (62, 11, 16, 1);
INSERT INTO OrderDetails VALUES (63, 96, 18, 1);
INSERT INTO OrderDetails VALUES (64, 45, 8, 1);
INSERT INTO OrderDetails VALUES (65, 100, 2, 1);
INSERT INTO OrderDetails VALUES (66, 32, 7, 1);
INSERT INTO OrderDetails VALUES (67, 80, 5, 2);
INSERT INTO OrderDetails VALUES (68, 17, 16, 1);
INSERT INTO OrderDetails VALUES (69, 73, 7, 4);
INSERT INTO OrderDetails VALUES (70, 90, 9, 3);
INSERT INTO OrderDetails VALUES (71, 22, 20, 5);
INSERT INTO OrderDetails VALUES (72, 96, 4, 2);
INSERT INTO OrderDetails VALUES (73, 40, 4, 5);
INSERT INTO OrderDetails VALUES (74, 4, 10, 5);
INSERT INTO OrderDetails VALUES (75, 87, 13, 4);
INSERT INTO OrderDetails VALUES (76, 92, 7, 1);
INSERT INTO OrderDetails VALUES (77, 76, 8, 1);
INSERT INTO OrderDetails VALUES (78, 90, 10, 5);
INSERT INTO OrderDetails VALUES (79, 16, 19, 1);
INSERT INTO OrderDetails VALUES (80, 45, 18, 4);
INSERT INTO OrderDetails VALUES (81, 85, 12, 1);
INSERT INTO OrderDetails VALUES (82, 65, 11, 1);
INSERT INTO OrderDetails VALUES (83, 54, 16, 1);
INSERT INTO OrderDetails VALUES (84, 56, 12, 4);
INSERT INTO OrderDetails VALUES (85, 91, 5, 4);
INSERT INTO OrderDetails VALUES (86, 23, 17, 3);
INSERT INTO OrderDetails VALUES (87, 79, 18, 4);
INSERT INTO OrderDetails VALUES (88, 60, 14, 5);
INSERT INTO OrderDetails VALUES (89, 35, 11, 2);
INSERT INTO OrderDetails VALUES (90, 12, 9, 4);
INSERT INTO OrderDetails VALUES (91, 32, 15, 5);
INSERT INTO OrderDetails VALUES (92, 79, 13, 3);
INSERT INTO OrderDetails VALUES (93, 4, 16, 3);
INSERT INTO OrderDetails VALUES (94, 24, 16, 2);
INSERT INTO OrderDetails VALUES (95, 46, 9, 3);
INSERT INTO OrderDetails VALUES (96, 36, 20, 3);
INSERT INTO OrderDetails VALUES (97, 72, 1, 5);
INSERT INTO OrderDetails VALUES (98, 25, 3, 2);
INSERT INTO OrderDetails VALUES (99, 93, 14, 4);
INSERT INTO OrderDetails VALUES (100, 72, 8, 4);
INSERT INTO OrderDetails VALUES (101, 83, 16, 4);
INSERT INTO OrderDetails VALUES (102, 3, 3, 3);
INSERT INTO OrderDetails VALUES (103, 29, 13, 2);
INSERT INTO OrderDetails VALUES (104, 40, 19, 3);
INSERT INTO OrderDetails VALUES (105, 61, 18, 5);
INSERT INTO OrderDetails VALUES (106, 45, 14, 5);
INSERT INTO OrderDetails VALUES (107, 43, 12, 4);
INSERT INTO OrderDetails VALUES (108, 35, 10, 3);
INSERT INTO OrderDetails VALUES (109, 30, 4, 2);
INSERT INTO OrderDetails VALUES (110, 41, 4, 5);
INSERT INTO OrderDetails VALUES (111, 98, 6, 2);
INSERT INTO OrderDetails VALUES (112, 28, 16, 3);
INSERT INTO OrderDetails VALUES (113, 93, 19, 5);
INSERT INTO OrderDetails VALUES (114, 77, 10, 1);
INSERT INTO OrderDetails VALUES (115, 25, 10, 2);
INSERT INTO OrderDetails VALUES (116, 47, 6, 3);
INSERT INTO OrderDetails VALUES (117, 2, 18, 2);
INSERT INTO OrderDetails VALUES (118, 36, 2, 1);
INSERT INTO OrderDetails VALUES (119, 71, 10, 2);
INSERT INTO OrderDetails VALUES (120, 82, 16, 1);
INSERT INTO OrderDetails VALUES (121, 2, 19, 3);
INSERT INTO OrderDetails VALUES (122, 61, 16, 4);
INSERT INTO OrderDetails VALUES (123, 44, 6, 1);
INSERT INTO OrderDetails VALUES (124, 33, 16, 1);
INSERT INTO OrderDetails VALUES (125, 9, 13, 4);
INSERT INTO OrderDetails VALUES (126, 10, 19, 1);
INSERT INTO OrderDetails VALUES (127, 20, 5, 5);
INSERT INTO OrderDetails VALUES (128, 39, 3, 2);
INSERT INTO OrderDetails VALUES (129, 16, 18, 4);
INSERT INTO OrderDetails VALUES (130, 78, 20, 5);
INSERT INTO OrderDetails VALUES (131, 29, 17, 4);
INSERT INTO OrderDetails VALUES (132, 58, 15, 3);
INSERT INTO OrderDetails VALUES (133, 76, 14, 3);
INSERT INTO OrderDetails VALUES (134, 73, 20, 1);
INSERT INTO OrderDetails VALUES (135, 79, 4, 2);
INSERT INTO OrderDetails VALUES (136, 81, 7, 3);
INSERT INTO OrderDetails VALUES (137, 85, 3, 2);
INSERT INTO OrderDetails VALUES (138, 31, 6, 5);
INSERT INTO OrderDetails VALUES (139, 10, 6, 1);
INSERT INTO OrderDetails VALUES (140, 53, 15, 5);
INSERT INTO OrderDetails VALUES (141, 61, 10, 1);
INSERT INTO OrderDetails VALUES (142, 30, 10, 3);
INSERT INTO OrderDetails VALUES (143, 90, 15, 1);
INSERT INTO OrderDetails VALUES (144, 88, 8, 3);
INSERT INTO OrderDetails VALUES (145, 81, 19, 2);
INSERT INTO OrderDetails VALUES (146, 55, 4, 5);
INSERT INTO OrderDetails VALUES (147, 29, 5, 3);
INSERT INTO OrderDetails VALUES (148, 19, 3, 1);
INSERT INTO OrderDetails VALUES (149, 22, 10, 5);
INSERT INTO OrderDetails VALUES (150, 96, 19, 3);
INSERT INTO OrderDetails VALUES (151, 57, 4, 4);
INSERT INTO OrderDetails VALUES (152, 89, 10, 4);
INSERT INTO OrderDetails VALUES (153, 35, 17, 5);
INSERT INTO OrderDetails VALUES (154, 64, 15, 1);
INSERT INTO OrderDetails VALUES (155, 77, 2, 4);
INSERT INTO OrderDetails VALUES (156, 95, 11, 5);
INSERT INTO OrderDetails VALUES (157, 33, 1, 1);
INSERT INTO OrderDetails VALUES (158, 30, 19, 5);
INSERT INTO OrderDetails VALUES (159, 3, 9, 5);
INSERT INTO OrderDetails VALUES (160, 6, 6, 4);
INSERT INTO OrderDetails VALUES (161, 67, 15, 3);
INSERT INTO OrderDetails VALUES (162, 24, 19, 4);
INSERT INTO OrderDetails VALUES (163, 82, 16, 1);
INSERT INTO OrderDetails VALUES (164, 61, 12, 4);
INSERT INTO OrderDetails VALUES (165, 43, 11, 1);
INSERT INTO OrderDetails VALUES (166, 21, 11, 4);
INSERT INTO OrderDetails VALUES (167, 89, 16, 3);
INSERT INTO OrderDetails VALUES (168, 85, 13, 5);
INSERT INTO OrderDetails VALUES (169, 5, 15, 1);
INSERT INTO OrderDetails VALUES (170, 41, 9, 3);
INSERT INTO OrderDetails VALUES (171, 15, 13, 5);
INSERT INTO OrderDetails VALUES (172, 1, 18, 4);
INSERT INTO OrderDetails VALUES (173, 53, 2, 2);
INSERT INTO OrderDetails VALUES (174, 67, 12, 5);
INSERT INTO OrderDetails VALUES (175, 97, 16, 4);
INSERT INTO OrderDetails VALUES (176, 98, 2, 2);
INSERT INTO OrderDetails VALUES (177, 35, 18, 2);
INSERT INTO OrderDetails VALUES (178, 37, 15, 4);
INSERT INTO OrderDetails VALUES (179, 16, 1, 5);
INSERT INTO OrderDetails VALUES (180, 31, 6, 3);
INSERT INTO OrderDetails VALUES (181, 71, 1, 5);
INSERT INTO OrderDetails VALUES (182, 53, 3, 2);
INSERT INTO OrderDetails VALUES (183, 15, 15, 1);
INSERT INTO OrderDetails VALUES (184, 83, 5, 4);
INSERT INTO OrderDetails VALUES (185, 92, 10, 5);
INSERT INTO OrderDetails VALUES (186, 91, 9, 4);
INSERT INTO OrderDetails VALUES (187, 62, 16, 2);
INSERT INTO OrderDetails VALUES (188, 59, 18, 2);
INSERT INTO OrderDetails VALUES (189, 50, 7, 5);
INSERT INTO OrderDetails VALUES (190, 66, 5, 1);
INSERT INTO OrderDetails VALUES (191, 36, 14, 3);
INSERT INTO OrderDetails VALUES (192, 65, 9, 1);
INSERT INTO OrderDetails VALUES (193, 37, 10, 5);
INSERT INTO OrderDetails VALUES (194, 75, 16, 2);
INSERT INTO OrderDetails VALUES (195, 58, 18, 4);
INSERT INTO OrderDetails VALUES (196, 45, 11, 5);
INSERT INTO OrderDetails VALUES (197, 98, 18, 4);
INSERT INTO OrderDetails VALUES (198, 59, 11, 2);
INSERT INTO OrderDetails VALUES (199, 90, 8, 5);
INSERT INTO OrderDetails VALUES (200, 50, 8, 4);

INSERT INTO SupportTickets VALUES (1, 3, '2021-10-13', 'Closed', 'Return Request');
INSERT INTO SupportTickets VALUES (2, 46, '2022-02-19', 'In Progress', 'Delivery Delay');
INSERT INTO SupportTickets VALUES (3, 32, '2020-03-16', 'Open', 'Product Defect');
INSERT INTO SupportTickets VALUES (4, 7, '2022-06-20', 'Open', 'Return Request');
INSERT INTO SupportTickets VALUES (5, 1, '2020-10-22', 'In Progress', 'Delivery Delay');
INSERT INTO SupportTickets VALUES (6, 5, '2022-08-19', 'In Progress', 'Product Defect');
INSERT INTO SupportTickets VALUES (7, 40, '2022-03-25', 'Closed', 'Payment Issue');
INSERT INTO SupportTickets VALUES (8, 22, '2022-12-28', 'In Progress', 'Product Defect');
INSERT INTO SupportTickets VALUES (9, 41, '2022-09-26', 'Closed', 'Payment Issue');
INSERT INTO SupportTickets VALUES (10, 40, '2020-05-20', 'Open', 'Product Defect');
INSERT INTO SupportTickets VALUES (11, 15, '2020-07-04', 'In Progress', 'Payment Issue');
INSERT INTO SupportTickets VALUES (12, 49, '2023-07-21', 'Closed', 'Payment Issue');
INSERT INTO SupportTickets VALUES (13, 29, '2020-12-06', 'Closed', 'Product Defect');
INSERT INTO SupportTickets VALUES (14, 2, '2020-04-04', 'In Progress', 'Payment Issue');
INSERT INTO SupportTickets VALUES (15, 19, '2022-01-04', 'In Progress', 'Return Request');
INSERT INTO SupportTickets VALUES (16, 10, '2021-05-15', 'Closed', 'Return Request');
INSERT INTO SupportTickets VALUES (17, 37, '2021-01-03', 'Open', 'Delivery Delay');
INSERT INTO SupportTickets VALUES (18, 6, '2023-06-02', 'In Progress', 'Delivery Delay');
INSERT INTO SupportTickets VALUES (19, 32, '2023-04-09', 'Open', 'Delivery Delay');
INSERT INTO SupportTickets VALUES (20, 30, '2023-07-30', 'In Progress', 'Return Request');
INSERT INTO SupportTickets VALUES (21, 17, '2020-01-20', 'In Progress', 'Product Defect');
INSERT INTO SupportTickets VALUES (22, 44, '2023-01-24', 'Open', 'Payment Issue');
INSERT INTO SupportTickets VALUES (23, 29, '2021-12-08', 'Closed', 'Product Defect');
INSERT INTO SupportTickets VALUES (24, 41, '2022-05-18', 'Closed', 'Product Defect');
INSERT INTO SupportTickets VALUES (25, 30, '2021-09-10', 'Open', 'Return Request');
INSERT INTO SupportTickets VALUES (26, 31, '2020-08-06', 'Open', 'Return Request');
INSERT INTO SupportTickets VALUES (27, 37, '2022-01-05', 'Closed', 'Product Defect');
INSERT INTO SupportTickets VALUES (28, 45, '2021-08-27', 'Open', 'Return Request');
INSERT INTO SupportTickets VALUES (29, 18, '2020-01-17', 'Closed', 'Payment Issue');
INSERT INTO SupportTickets VALUES (30, 39, '2022-10-14', 'In Progress', 'Delivery Delay');
INSERT INTO SupportTickets VALUES (31, 39, '2021-12-22', 'Open', 'Delivery Delay');
INSERT INTO SupportTickets VALUES (32, 40, '2021-05-28', 'Closed', 'Delivery Delay');
INSERT INTO SupportTickets VALUES (33, 41, '2020-07-17', 'Closed', 'Payment Issue');
INSERT INTO SupportTickets VALUES (34, 20, '2022-06-21', 'Open', 'Product Defect');
INSERT INTO SupportTickets VALUES (35, 47, '2020-09-26', 'Open', 'Product Defect');
INSERT INTO SupportTickets VALUES (36, 21, '2022-04-30', 'Open', 'Delivery Delay');
INSERT INTO SupportTickets VALUES (37, 9, '2023-01-09', 'In Progress', 'Product Defect');
INSERT INTO SupportTickets VALUES (38, 11, '2021-06-10', 'In Progress', 'Product Defect');
INSERT INTO SupportTickets VALUES (39, 48, '2021-11-24', 'Open', 'Return Request');
INSERT INTO SupportTickets VALUES (40, 5, '2020-10-15', 'Open', 'Return Request');
INSERT INTO SupportTickets VALUES (41, 36, '2022-01-19', 'Open', 'Return Request');
INSERT INTO SupportTickets VALUES (42, 1, '2021-06-25', 'Closed', 'Payment Issue');
INSERT INTO SupportTickets VALUES (43, 30, '2022-01-24', 'Closed', 'Product Defect');
INSERT INTO SupportTickets VALUES (44, 38, '2022-02-19', 'Closed', 'Product Defect');
INSERT INTO SupportTickets VALUES (45, 7, '2021-04-23', 'In Progress', 'Payment Issue');
INSERT INTO SupportTickets VALUES (46, 40, '2023-02-23', 'In Progress', 'Delivery Delay');
INSERT INTO SupportTickets VALUES (47, 42, '2020-05-09', 'Closed', 'Return Request');
INSERT INTO SupportTickets VALUES (48, 45, '2021-09-10', 'Closed', 'Return Request');
INSERT INTO SupportTickets VALUES (49, 8, '2020-10-13', 'Open', 'Payment Issue');
INSERT INTO SupportTickets VALUES (50, 20, '2022-10-05', 'Open', 'Payment Issue');

INSERT INTO Feedback VALUES (1, 16, 18, 2, 'Poor');
INSERT INTO Feedback VALUES (2, 30, 12, 5, 'Poor');
INSERT INTO Feedback VALUES (3, 38, 5, 4, 'Excellent');
INSERT INTO Feedback VALUES (4, 32, 20, 4, 'Average');
INSERT INTO Feedback VALUES (5, 3, 12, 2, 'Poor');
INSERT INTO Feedback VALUES (6, 29, 8, 3, 'Excellent');
INSERT INTO Feedback VALUES (7, 44, 12, 5, 'Average');
INSERT INTO Feedback VALUES (8, 4, 13, 3, 'Good');
INSERT INTO Feedback VALUES (9, 8, 15, 1, 'Good');
INSERT INTO Feedback VALUES (10, 42, 20, 1, 'Excellent');
INSERT INTO Feedback VALUES (11, 22, 8, 2, 'Good');
INSERT INTO Feedback VALUES (12, 5, 18, 2, 'Good');
INSERT INTO Feedback VALUES (13, 15, 11, 2, 'Excellent');
INSERT INTO Feedback VALUES (14, 18, 5, 2, 'Average');
INSERT INTO Feedback VALUES (15, 12, 4, 1, 'Good');
INSERT INTO Feedback VALUES (16, 1, 12, 2, 'Average');
INSERT INTO Feedback VALUES (17, 2, 6, 3, 'Excellent');
INSERT INTO Feedback VALUES (18, 9, 14, 5, 'Excellent');
INSERT INTO Feedback VALUES (19, 48, 3, 4, 'Poor');
INSERT INTO Feedback VALUES (20, 50, 12, 5, 'Excellent');
INSERT INTO Feedback VALUES (21, 29, 17, 2, 'Excellent');
INSERT INTO Feedback VALUES (22, 47, 17, 3, 'Poor');
INSERT INTO Feedback VALUES (23, 42, 1, 1, 'Poor');
INSERT INTO Feedback VALUES (24, 26, 14, 1, 'Poor');
INSERT INTO Feedback VALUES (25, 46, 15, 1, 'Excellent');
INSERT INTO Feedback VALUES (26, 21, 20, 2, 'Excellent');
INSERT INTO Feedback VALUES (27, 9, 9, 5, 'Average');
INSERT INTO Feedback VALUES (28, 25, 20, 5, 'Average');
INSERT INTO Feedback VALUES (29, 30, 17, 5, 'Poor');
INSERT INTO Feedback VALUES (30, 7, 4, 5, 'Good');
INSERT INTO Feedback VALUES (31, 28, 15, 2, 'Poor');
INSERT INTO Feedback VALUES (32, 22, 15, 4, 'Poor');
INSERT INTO Feedback VALUES (33, 47, 4, 3, 'Poor');
INSERT INTO Feedback VALUES (34, 21, 9, 3, 'Good');
INSERT INTO Feedback VALUES (35, 44, 16, 1, 'Excellent');
INSERT INTO Feedback VALUES (36, 6, 3, 4, 'Excellent');
INSERT INTO Feedback VALUES (37, 48, 12, 2, 'Excellent');
INSERT INTO Feedback VALUES (38, 38, 18, 5, 'Average');
INSERT INTO Feedback VALUES (39, 43, 4, 4, 'Average');
INSERT INTO Feedback VALUES (40, 43, 14, 1, 'Average');
INSERT INTO Feedback VALUES (41, 39, 10, 3, 'Excellent');
INSERT INTO Feedback VALUES (42, 37, 17, 2, 'Good');
INSERT INTO Feedback VALUES (43, 43, 16, 2, 'Excellent');
INSERT INTO Feedback VALUES (44, 23, 18, 3, 'Excellent');
INSERT INTO Feedback VALUES (45, 49, 9, 5, 'Good');
INSERT INTO Feedback VALUES (46, 28, 18, 5, 'Excellent');
INSERT INTO Feedback VALUES (47, 39, 9, 1, 'Good');
INSERT INTO Feedback VALUES (48, 18, 10, 3, 'Average');
INSERT INTO Feedback VALUES (49, 1, 6, 2, 'Poor');
INSERT INTO Feedback VALUES (50, 5, 5, 1, 'Excellent');
INSERT INTO Feedback VALUES (51, 48, 17, 2, 'Poor');
INSERT INTO Feedback VALUES (52, 27, 15, 3, 'Good');
INSERT INTO Feedback VALUES (53, 24, 10, 3, 'Excellent');
INSERT INTO Feedback VALUES (54, 4, 5, 2, 'Excellent');
INSERT INTO Feedback VALUES (55, 44, 3, 3, 'Poor');
INSERT INTO Feedback VALUES (56, 43, 14, 4, 'Poor');
INSERT INTO Feedback VALUES (57, 27, 9, 2, 'Excellent');
INSERT INTO Feedback VALUES (58, 23, 14, 1, 'Average');
INSERT INTO Feedback VALUES (59, 44, 19, 4, 'Average');
INSERT INTO Feedback VALUES (60, 3, 8, 4, 'Excellent');
INSERT INTO Feedback VALUES (61, 1, 7, 3, 'Good');
INSERT INTO Feedback VALUES (62, 50, 5, 3, 'Average');
INSERT INTO Feedback VALUES (63, 21, 4, 1, 'Poor');
INSERT INTO Feedback VALUES (64, 48, 14, 2, 'Good');
INSERT INTO Feedback VALUES (65, 25, 18, 2, 'Average');
INSERT INTO Feedback VALUES (66, 5, 13, 1, 'Poor');
INSERT INTO Feedback VALUES (67, 2, 15, 1, 'Average');
INSERT INTO Feedback VALUES (68, 37, 14, 5, 'Poor');
INSERT INTO Feedback VALUES (69, 46, 14, 3, 'Excellent');
INSERT INTO Feedback VALUES (70, 26, 1, 3, 'Good');
INSERT INTO Feedback VALUES (71, 40, 15, 3, 'Excellent');
INSERT INTO Feedback VALUES (72, 28, 4, 2, 'Poor');
INSERT INTO Feedback VALUES (73, 38, 13, 5, 'Excellent');
INSERT INTO Feedback VALUES (74, 26, 10, 3, 'Good');
INSERT INTO Feedback VALUES (75, 22, 6, 1, 'Excellent');
INSERT INTO Feedback VALUES (76, 34, 17, 2, 'Average');
INSERT INTO Feedback VALUES (77, 23, 5, 2, 'Excellent');
INSERT INTO Feedback VALUES (78, 10, 9, 2, 'Good');
INSERT INTO Feedback VALUES (79, 39, 5, 1, 'Good');
INSERT INTO Feedback VALUES (80, 50, 16, 4, 'Poor');
INSERT INTO Feedback VALUES (81, 44, 19, 5, 'Average');
INSERT INTO Feedback VALUES (82, 41, 11, 2, 'Poor');
INSERT INTO Feedback VALUES (83, 5, 16, 4, 'Average');
INSERT INTO Feedback VALUES (84, 18, 19, 1, 'Average');
INSERT INTO Feedback VALUES (85, 33, 3, 3, 'Poor');
INSERT INTO Feedback VALUES (86, 29, 2, 1, 'Average');
INSERT INTO Feedback VALUES (87, 19, 3, 1, 'Poor');
INSERT INTO Feedback VALUES (88, 30, 19, 5, 'Excellent');
INSERT INTO Feedback VALUES (89, 29, 19, 2, 'Average');
INSERT INTO Feedback VALUES (90, 39, 16, 5, 'Good');
INSERT INTO Feedback VALUES (91, 4, 15, 1, 'Average');
INSERT INTO Feedback VALUES (92, 46, 3, 5, 'Good');
INSERT INTO Feedback VALUES (93, 3, 8, 4, 'Poor');
INSERT INTO Feedback VALUES (94, 34, 17, 5, 'Good');
INSERT INTO Feedback VALUES (95, 24, 12, 3, 'Poor');
INSERT INTO Feedback VALUES (96, 27, 11, 5, 'Excellent');
INSERT INTO Feedback VALUES (97, 41, 11, 1, 'Average');
INSERT INTO Feedback VALUES (98, 7, 18, 4, 'Average');
INSERT INTO Feedback VALUES (99, 17, 20, 2, 'Average');
INSERT INTO Feedback VALUES (100, 6, 19, 2, 'Average');
select*from customers;
select*from customers,feedback;
-- List all customers who joined after 2020.
select * from customers where year(join_date)>2020;
-- Find all products with a price greater than 1000.
select * from products where price > 1000; 
-- Show all support tickets with status = 'Open'.
select * from supporttickets where status ='open';
 -- Get all orders which are still 'Pending'.
 select * from orders where status ='pending';
-- Retrieve top 5 most expensive products.
select product_id,product_name,price from products order by price desc limit 5;
-- Show customer names and their orders (customer_id, name, order_id, order_date).
select c.customer_id, c.name, o.order_id, o.order_date from customers c left join orders o on c.customer_id = o.customer_id;
-- List all orders with product details (order_id, product_name, quantity).
SELECT o.order_id, p.product_name, oo.quantity
FROM Orders o
LEFT JOIN OrderDetails oo
    ON o.order_id = oo.order_id
LEFT JOIN Products p
    ON p.product_id = oo.product_id;
-- Show customers who have raised at least one support ticket.
select customer_id from supporttickets group by customer_id having count(*)=1;
-- Get feedback comments along with customer name and product name.
select c.name,p.product_name,f.comments from feedback f left join customers c on f.customer_id = c.customer_id 
left join products p on f.product_id = p.product_id;
-- Find orders where total quantity > 5 items.
select oo.order_id,oo.product_id,p.product_name,sum(quantity) as  totalquantity from orderdetails oo left join products p on  oo.product_id=p.product_id group by oo.order_id,oo.product_id,p.product_name having totalquantity > 5 ;
-- Count total number of customers in each city.
select name,count(city) from customers group by name;
-- Find the total sales (sum of price × quantity) for each product.
select o.order_id,p.product_name,sum(p.price*o.quantity) from products p join orderdetails o on p.product_id=o.product_id group by o.order_id,p.product_name;
-- Show the number of orders placed by each customer.
select c.customer_id,c.name,count(o.order_id) from customers c left join orders o on c.customer_id = o.customer_id group by  c.customer_id,c.name;
-- List the top 3 customers with the highest total order value.
select c.customer_id,c.name,count(distinct o.order_id) as totalorders from customers c left join orders o on c.customer_id = o.customer_id group by  c.customer_id,c.name order by totalorders desc limit 3;
-- Find customers who have never placed an order.
select customer_id,name,city, phone from customers where customer_id not in (select customer_id from orders);
-- Find products that never received feedback.
select product_id,product_name from products where product_id not in (select product_id from feedback);
-- Get the customer(s) with the maximum number of support tickets.
SELECT customer_id, name FROM customers where customer_id= (SELECT customer_id from feedback where feedback_id = (select MAX(feedback_id) FROM feedback));
-- Find orders containing the most expensive product.
select o.order_id,o.product_id,p.product_name from orderdetails o join products p on o.product_id = p.product_id where o.product_id in (select product_id from products where price= (select max(price) from products))
