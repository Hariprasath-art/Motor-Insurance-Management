create database motor_insurance_db;
use motor_insurance_db;
CREATE TABLE MI_USERS (
    user_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    mobile VARCHAR(15),
    user_type VARCHAR(20),
    status VARCHAR(20)
);
CREATE TABLE MI_LOGIN (
    login_id INT PRIMARY KEY,
    user_id INT,
    username VARCHAR(50),
    password VARCHAR(100),
    last_login DATETIME,
    status VARCHAR(20),
    added_on DATE,
    FOREIGN KEY (user_id) REFERENCES MI_USERS(user_id)
);
CREATE TABLE MI_BROKER (
    broker_id INT PRIMARY KEY,
    broker_name VARCHAR(100),
    organization_name VARCHAR(100),
    contact_no VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(150),
    status VARCHAR(20)
);
CREATE TABLE MI_CUSTOMER (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dob DATE,
    gender VARCHAR(10),
    national_id VARCHAR(20),
    mobile VARCHAR(15)
);
CREATE TABLE MI_VEHICLE_MAKE (
    make_id INT PRIMARY KEY,
    make_name VARCHAR(50),
    country VARCHAR(50),
    status VARCHAR(20),
    added_on DATE,
    added_by VARCHAR(50),
    remarks VARCHAR(100)
);
CREATE TABLE MI_VEHICLE_MODEL (
    model_id INT PRIMARY KEY,
    make_id INT,
    model_name VARCHAR(50),
    body_type VARCHAR(30),
    fuel_type VARCHAR(30),
    status VARCHAR(20),
    added_on DATE,
    FOREIGN KEY (make_id) REFERENCES MI_VEHICLE_MAKE(make_id)
);
CREATE TABLE MI_VEHICLE (
    vehicle_id INT PRIMARY KEY,
    customer_id INT,
    make_id INT,
    model_id INT,
    registration_no VARCHAR(20),
    manufacture_year INT,
    color VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES MI_CUSTOMER(customer_id),
    FOREIGN KEY (make_id) REFERENCES MI_VEHICLE_MAKE(make_id),
    FOREIGN KEY (model_id) REFERENCES MI_VEHICLE_MODEL(model_id)
);
CREATE TABLE MI_QUOTE (
    quote_id INT PRIMARY KEY,
    customer_id INT,
    vehicle_id INT,
    quote_date DATE,
    cover_type VARCHAR(30),
    premium_amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES MI_CUSTOMER(customer_id),
    FOREIGN KEY (vehicle_id) REFERENCES MI_VEHICLE(vehicle_id)
);
CREATE TABLE MI_POLICY (
    policy_id INT PRIMARY KEY,
    quote_id INT,
    policy_number VARCHAR(30),
    issue_date DATE,
    expiry_date DATE,
    total_premium DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (quote_id) REFERENCES MI_QUOTE(quote_id)
);
CREATE TABLE MI_PAYMENT (
    payment_id INT PRIMARY KEY,
    policy_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    currency VARCHAR(10),
    payment_mode VARCHAR(30),
    payment_status VARCHAR(20),
    FOREIGN KEY (policy_id) REFERENCES MI_POLICY(policy_id)
);
CREATE TABLE MI_PREMIUM_RATE (
    rate_id INT PRIMARY KEY,
    vehicle_category VARCHAR(50),
    cover_type VARCHAR(30),
    base_rate DECIMAL(10,2),
    tax_rate DECIMAL(5,2),
    effective_date DATE,
    status VARCHAR(20)
);
CREATE TABLE MI_ADDON_COVER (
    addon_id INT PRIMARY KEY,
    addon_name VARCHAR(100),
    description VARCHAR(150),
    addon_cost DECIMAL(10,2),
    tax_amount DECIMAL(10,2),
    status VARCHAR(20),
    added_on DATE
);
CREATE TABLE MI_POLICY_ADDON (
    policy_addon_id INT PRIMARY KEY,
    policy_id INT,
    addon_id INT,
    addon_amount DECIMAL(10,2),
    tax DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (policy_id) REFERENCES MI_POLICY(policy_id),
    FOREIGN KEY (addon_id) REFERENCES MI_ADDON_COVER(addon_id)
);
CREATE TABLE MI_CLAIM (
    claim_id INT PRIMARY KEY,
    policy_id INT,
    claim_date DATE,
    claim_amount DECIMAL(10,2),
    claim_status VARCHAR(20),
    approved_by VARCHAR(50),
    remarks VARCHAR(150),
    FOREIGN KEY (policy_id) REFERENCES MI_POLICY(policy_id)
);
CREATE TABLE MI_LOV (
    lov_id INT PRIMARY KEY,
    lov_type VARCHAR(50),
    lov_code VARCHAR(30),
    lov_value VARCHAR(100),
    display_order INT,
    status VARCHAR(20),
    added_on DATE
);

INSERT INTO MI_USERS (user_id, first_name, last_name, email, mobile, user_type, status)
VALUES (1,'Arun','Kumar','arun@gmail.com','9876543201','CUSTOMER','ACTIVE');

INSERT INTO MI_USERS VALUES (2,'Priya','Sharma','priya@gmail.com','9876543202','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (3,'Rahul','Verma','rahul@gmail.com','9876543203','BROKER','ACTIVE');
INSERT INTO MI_USERS VALUES (4,'Sneha','Reddy','sneha@gmail.com','9876543204','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (5,'Karthik','Raj','karthik@gmail.com','9876543205','ADMIN','ACTIVE');
INSERT INTO MI_USERS VALUES (6,'Divya','Nair','divya@gmail.com','9876543206','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (7,'Vijay','Kumar','vijay@gmail.com','9876543207','BROKER','ACTIVE');
INSERT INTO MI_USERS VALUES (8,'Meena','Lakshmi','meena@gmail.com','9876543208','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (9,'Suresh','Babu','suresh@gmail.com','9876543209','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (10,'Anitha','Devi','anitha@gmail.com','9876543210','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (11,'Ramesh','Kannan','ramesh@gmail.com','9876543211','ADMIN','ACTIVE');
INSERT INTO MI_USERS VALUES (12,'Kavitha','Rani','kavitha@gmail.com','9876543212','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (13,'Manoj','Kumar','manoj@gmail.com','9876543213','BROKER','ACTIVE');
INSERT INTO MI_USERS VALUES (14,'Keerthi','Raj','keerthi@gmail.com','9876543214','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (15,'Ashok','Kumar','ashok@gmail.com','9876543215','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (16,'Nisha','Mary','nisha@gmail.com','9876543216','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (17,'Praveen','Kumar','praveen@gmail.com','9876543217','BROKER','ACTIVE');
INSERT INTO MI_USERS VALUES (18,'Aarthi','Priya','aarthi@gmail.com','9876543218','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (19,'Hari','Prasad','hari@gmail.com','9876543219','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (20,'Pooja','Singh','pooja@gmail.com','9876543220','ADMIN','ACTIVE');
INSERT INTO MI_USERS VALUES (21,'Naveen','Raj','naveen@gmail.com','9876543221','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (22,'Lakshmi','Priya','lakshmi@gmail.com','9876543222','BROKER','ACTIVE');
INSERT INTO MI_USERS VALUES (23,'Vinoth','Kumar','vinoth@gmail.com','9876543223','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (24,'Deepa','Rani','deepa@gmail.com','9876543224','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (25,'Ajith','Kumar','ajith@gmail.com','9876543225','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (26,'Revathi','Devi','revathi@gmail.com','9876543226','BROKER','ACTIVE');
INSERT INTO MI_USERS VALUES (27,'Bharath','Raj','bharath@gmail.com','9876543227','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (28,'Swathi','Kumar','swathi@gmail.com','9876543228','CUSTOMER','ACTIVE');
INSERT INTO MI_USERS VALUES (29,'Surya','Prakash','surya@gmail.com','9876543229','ADMIN','ACTIVE');
INSERT INTO MI_USERS VALUES (30,'Nandhini','Ravi','nandhini@gmail.com','9876543230','CUSTOMER','ACTIVE');

INSERT INTO MI_LOGIN (login_id, user_id, username, password, last_login, status, added_on) VALUES
(1,1,'arun01','Pass@123','2026-01-01 09:00:00','ACTIVE','2026-01-01'),
(2,2,'priya02','Pass@123','2026-01-02 09:15:00','ACTIVE','2026-01-02'),
(3,3,'rahul03','Pass@123','2026-01-03 10:00:00','ACTIVE','2026-01-03'),
(4,4,'sneha04','Pass@123','2026-01-04 10:20:00','ACTIVE','2026-01-04'),
(5,5,'karthik05','Pass@123','2026-01-05 11:00:00','ACTIVE','2026-01-05'),
(6,6,'divya06','Pass@123','2026-01-06 09:45:00','ACTIVE','2026-01-06'),
(7,7,'vijay07','Pass@123','2026-01-07 08:30:00','ACTIVE','2026-01-07'),
(8,8,'meena08','Pass@123','2026-01-08 09:10:00','ACTIVE','2026-01-08'),
(9,9,'suresh09','Pass@123','2026-01-09 10:15:00','ACTIVE','2026-01-09'),
(10,10,'anitha10','Pass@123','2026-01-10 11:25:00','ACTIVE','2026-01-10'),
(11,11,'ramesh11','Pass@123','2026-01-11 09:35:00','ACTIVE','2026-01-11'),
(12,12,'kavitha12','Pass@123','2026-01-12 08:55:00','ACTIVE','2026-01-12'),
(13,13,'manoj13','Pass@123','2026-01-13 10:45:00','ACTIVE','2026-01-13'),
(14,14,'keerthi14','Pass@123','2026-01-14 09:05:00','ACTIVE','2026-01-14'),
(15,15,'ashok15','Pass@123','2026-01-15 11:15:00','ACTIVE','2026-01-15'),
(16,16,'nisha16','Pass@123','2026-01-16 08:40:00','ACTIVE','2026-01-16'),
(17,17,'praveen17','Pass@123','2026-01-17 09:50:00','ACTIVE','2026-01-17'),
(18,18,'aarthi18','Pass@123','2026-01-18 10:30:00','ACTIVE','2026-01-18'),
(19,19,'hari19','Pass@123','2026-01-19 09:20:00','ACTIVE','2026-01-19'),
(20,20,'pooja20','Pass@123','2026-01-20 11:05:00','ACTIVE','2026-01-20'),
(21,21,'naveen21','Pass@123','2026-01-21 08:50:00','ACTIVE','2026-01-21'),
(22,22,'lakshmi22','Pass@123','2026-01-22 09:30:00','ACTIVE','2026-01-22'),
(23,23,'vinoth23','Pass@123','2026-01-23 10:40:00','ACTIVE','2026-01-23'),
(24,24,'deepa24','Pass@123','2026-01-24 09:25:00','ACTIVE','2026-01-24'),
(25,25,'ajith25','Pass@123','2026-01-25 08:45:00','ACTIVE','2026-01-25'),
(26,26,'revathi26','Pass@123','2026-01-26 10:10:00','ACTIVE','2026-01-26'),
(27,27,'bharath27','Pass@123','2026-01-27 11:20:00','ACTIVE','2026-01-27'),
(28,28,'swathi28','Pass@123','2026-01-28 09:40:00','ACTIVE','2026-01-28'),
(29,29,'surya29','Pass@123','2026-01-29 10:50:00','ACTIVE','2026-01-29'),
(30,30,'nandhini30','Pass@123','2026-01-30 09:00:00','ACTIVE','2026-01-30');

INSERT INTO MI_BROKER (broker_id, broker_name, organization_name, contact_no, email, address, status) VALUES
(1,'Arun Kumar','ABC Insurance Brokers','9876543201','arun@abcbrokers.com','Chennai','ACTIVE'),
(2,'Priya Sharma','SecureLife Brokers','9876543202','priya@securelife.com','Coimbatore','ACTIVE'),
(3,'Rahul Verma','Prime Insurance','9876543203','rahul@primeins.com','Madurai','ACTIVE'),
(4,'Sneha Reddy','SafeWay Brokers','9876543204','sneha@safeway.com','Salem','ACTIVE'),
(5,'Karthik Raj','Trust Insurance','9876543205','karthik@trustins.com','Trichy','ACTIVE'),
(6,'Divya Nair','Star Brokers','9876543206','divya@starbrokers.com','Erode','ACTIVE'),
(7,'Vijay Kumar','Elite Insurance','9876543207','vijay@eliteins.com','Vellore','ACTIVE'),
(8,'Meena Lakshmi','Global Brokers','9876543208','meena@globalbrokers.com','Tirunelveli','ACTIVE'),
(9,'Suresh Babu','Royal Insurance','9876543209','suresh@royalins.com','Thoothukudi','ACTIVE'),
(10,'Anitha Devi','Future Brokers','9876543210','anitha@futurebrokers.com','Karur','ACTIVE'),
(11,'Ramesh Kannan','SafeLife Insurance','9876543211','ramesh@safelife.com','Namakkal','ACTIVE'),
(12,'Kavitha Rani','City Brokers','9876543212','kavitha@citybrokers.com','Dindigul','ACTIVE'),
(13,'Manoj Kumar','Unity Insurance','9876543213','manoj@unityins.com','Thanjavur','ACTIVE'),
(14,'Keerthi Raj','National Brokers','9876543214','keerthi@national.com','Kanchipuram','ACTIVE'),
(15,'Ashok Kumar','Smart Insurance','9876543215','ashok@smartins.com','Cuddalore','ACTIVE'),
(16,'Nisha Mary','Victory Brokers','9876543216','nisha@victory.com','Nagapattinam','ACTIVE'),
(17,'Praveen Kumar','Premium Insurance','9876543217','praveen@premium.com','Villupuram','ACTIVE'),
(18,'Aarthi Priya','Galaxy Brokers','9876543218','aarthi@galaxy.com','Dharmapuri','ACTIVE'),
(19,'Hari Prasad','Universal Insurance','9876543219','hari@universal.com','Krishnagiri','ACTIVE'),
(20,'Pooja Singh','Reliable Brokers','9876543220','pooja@reliable.com','Tiruppur','ACTIVE'),
(21,'Naveen Raj','Value Insurance','9876543221','naveen@valueins.com','Sivagangai','ACTIVE'),
(22,'Lakshmi Priya','Golden Brokers','9876543222','lakshmi@golden.com','Ramanathapuram','ACTIVE'),
(23,'Vinoth Kumar','People Insurance','9876543223','vinoth@peopleins.com','Perambalur','ACTIVE'),
(24,'Deepa Rani','Shield Brokers','9876543224','deepa@shield.com','Ariyalur','ACTIVE'),
(25,'Ajith Kumar','Capital Insurance','9876543225','ajith@capitalins.com','Virudhunagar','ACTIVE'),
(26,'Revathi Devi','Supreme Brokers','9876543226','revathi@supreme.com','Mayiladuthurai','ACTIVE'),
(27,'Bharath Raj','TrustOne Insurance','9876543227','bharath@trustone.com','Tenkasi','ACTIVE'),
(28,'Swathi Kumar','Metro Brokers','9876543228','swathi@metro.com','Kallakurichi','ACTIVE'),
(29,'Surya Prakash','Infinity Insurance','9876543229','surya@infinity.com','Nilgiris','ACTIVE'),
(30,'Nandhini Ravi','Pioneer Brokers','9876543230','nandhini@pioneer.com','Chengalpattu','ACTIVE');

INSERT INTO MI_CUSTOMER (customer_id, first_name, last_name, dob, gender, national_id, mobile) VALUES
(1,'Arun','Kumar','1995-01-15','Male','AAD100001','9876543201'),
(2,'Priya','Sharma','1996-02-20','Female','AAD100002','9876543202'),
(3,'Rahul','Verma','1994-03-10','Male','AAD100003','9876543203'),
(4,'Sneha','Reddy','1997-04-05','Female','AAD100004','9876543204'),
(5,'Karthik','Raj','1993-05-12','Male','AAD100005','9876543205'),
(6,'Divya','Nair','1998-06-18','Female','AAD100006','9876543206'),
(7,'Vijay','Kumar','1992-07-25','Male','AAD100007','9876543207'),
(8,'Meena','Lakshmi','1995-08-30','Female','AAD100008','9876543208'),
(9,'Suresh','Babu','1991-09-14','Male','AAD100009','9876543209'),
(10,'Anitha','Devi','1996-10-22','Female','AAD100010','9876543210'),
(11,'Ramesh','Kannan','1990-11-09','Male','AAD100011','9876543211'),
(12,'Kavitha','Rani','1997-12-16','Female','AAD100012','9876543212'),
(13,'Manoj','Kumar','1994-01-27','Male','AAD100013','9876543213'),
(14,'Keerthi','Raj','1998-02-11','Female','AAD100014','9876543214'),
(15,'Ashok','Kumar','1993-03-19','Male','AAD100015','9876543215'),
(16,'Nisha','Mary','1995-04-08','Female','AAD100016','9876543216'),
(17,'Praveen','Kumar','1992-05-26','Male','AAD100017','9876543217'),
(18,'Aarthi','Priya','1996-06-15','Female','AAD100018','9876543218'),
(19,'Hari','Prasad','1991-07-20','Male','AAD100019','9876543219'),
(20,'Pooja','Singh','1997-08-17','Female','AAD100020','9876543220'),
(21,'Naveen','Raj','1994-09-09','Male','AAD100021','9876543221'),
(22,'Lakshmi','Priya','1998-10-28','Female','AAD100022','9876543222'),
(23,'Vinoth','Kumar','1993-11-06','Male','AAD100023','9876543223'),
(24,'Deepa','Rani','1995-12-13','Female','AAD100024','9876543224'),
(25,'Ajith','Kumar','1992-01-31','Male','AAD100025','9876543225'),
(26,'Revathi','Devi','1996-02-24','Female','AAD100026','9876543226'),
(27,'Bharath','Raj','1991-03-18','Male','AAD100027','9876543227'),
(28,'Swathi','Kumar','1997-04-27','Female','AAD100028','9876543228'),
(29,'Surya','Prakash','1994-05-14','Male','AAD100029','9876543229'),
(30,'Nandhini','Ravi','1998-06-21','Female','AAD100030','9876543230');


INSERT INTO MI_VEHICLE_MAKE (make_id, make_name, country, status, added_on, added_by, remarks) VALUES
(1,'Maruti Suzuki','India','ACTIVE','2026-01-01','Admin','Popular brand'),
(2,'Hyundai','South Korea','ACTIVE','2026-01-02','Admin','Passenger vehicles'),
(3,'Tata','India','ACTIVE','2026-01-03','Admin','Commercial and passenger'),
(4,'Mahindra','India','ACTIVE','2026-01-04','Admin','SUV specialist'),
(5,'Honda','Japan','ACTIVE','2026-01-05','Admin','Reliable vehicles'),
(6,'Toyota','Japan','ACTIVE','2026-01-06','Admin','Premium quality'),
(7,'Ford','USA','ACTIVE','2026-01-07','Admin','Global manufacturer'),
(8,'Renault','France','ACTIVE','2026-01-08','Admin','Compact cars'),
(9,'Nissan','Japan','ACTIVE','2026-01-09','Admin','Affordable models'),
(10,'Volkswagen','Germany','ACTIVE','2026-01-10','Admin','German engineering'),
(11,'Skoda','Czech Republic','ACTIVE','2026-01-11','Admin','Sedan specialist'),
(12,'Kia','South Korea','ACTIVE','2026-01-12','Admin','Modern vehicles'),
(13,'MG','United Kingdom','ACTIVE','2026-01-13','Admin','Electric vehicles'),
(14,'Jeep','USA','ACTIVE','2026-01-14','Admin','Off-road vehicles'),
(15,'BMW','Germany','ACTIVE','2026-01-15','Admin','Luxury cars'),
(16,'Mercedes-Benz','Germany','ACTIVE','2026-01-16','Admin','Luxury vehicles'),
(17,'Audi','Germany','ACTIVE','2026-01-17','Admin','Premium cars'),
(18,'Volvo','Sweden','ACTIVE','2026-01-18','Admin','Safety focused'),
(19,'Jaguar','United Kingdom','ACTIVE','2026-01-19','Admin','Luxury performance'),
(20,'Land Rover','United Kingdom','ACTIVE','2026-01-20','Admin','Premium SUVs'),
(21,'Chevrolet','USA','ACTIVE','2026-01-21','Admin','Global automobile'),
(22,'Fiat','Italy','ACTIVE','2026-01-22','Admin','Compact vehicles'),
(23,'Mitsubishi','Japan','ACTIVE','2026-01-23','Admin','SUV and pickup'),
(24,'Isuzu','Japan','ACTIVE','2026-01-24','Admin','Commercial vehicles'),
(25,'Force Motors','India','ACTIVE','2026-01-25','Admin','Utility vehicles'),
(26,'Ashok Leyland','India','ACTIVE','2026-01-26','Admin','Heavy vehicles'),
(27,'Eicher','India','ACTIVE','2026-01-27','Admin','Commercial vehicles'),
(28,'BYD','China','ACTIVE','2026-01-28','Admin','Electric vehicle maker'),
(29,'Tesla','USA','ACTIVE','2026-01-29','Admin','Electric luxury cars'),
(30,'Lexus','Japan','ACTIVE','2026-01-30','Admin','Luxury division of Toyota');

INSERT INTO MI_VEHICLE_MODEL (model_id, make_id, model_name, body_type, fuel_type, status, added_on) VALUES
(1,1,'Swift','Hatchback','Petrol','ACTIVE','2026-01-01'),
(2,2,'i20','Hatchback','Petrol','ACTIVE','2026-01-02'),
(3,3,'Nexon','SUV','Diesel','ACTIVE','2026-01-03'),
(4,4,'Scorpio','SUV','Diesel','ACTIVE','2026-01-04'),
(5,5,'City','Sedan','Petrol','ACTIVE','2026-01-05'),
(6,6,'Innova','MPV','Diesel','ACTIVE','2026-01-06'),
(7,7,'EcoSport','SUV','Diesel','ACTIVE','2026-01-07'),
(8,8,'Kwid','Hatchback','Petrol','ACTIVE','2026-01-08'),
(9,9,'Magnite','SUV','Petrol','ACTIVE','2026-01-09'),
(10,10,'Polo','Hatchback','Petrol','ACTIVE','2026-01-10'),
(11,11,'Slavia','Sedan','Petrol','ACTIVE','2026-01-11'),
(12,12,'Seltos','SUV','Diesel','ACTIVE','2026-01-12'),
(13,13,'Hector','SUV','Petrol','ACTIVE','2026-01-13'),
(14,14,'Compass','SUV','Diesel','ACTIVE','2026-01-14'),
(15,15,'3 Series','Sedan','Petrol','ACTIVE','2026-01-15'),
(16,16,'C-Class','Sedan','Diesel','ACTIVE','2026-01-16'),
(17,17,'A4','Sedan','Petrol','ACTIVE','2026-01-17'),
(18,18,'XC60','SUV','Hybrid','ACTIVE','2026-01-18'),
(19,19,'XF','Sedan','Petrol','ACTIVE','2026-01-19'),
(20,20,'Defender','SUV','Diesel','ACTIVE','2026-01-20'),
(21,21,'Beat','Hatchback','Petrol','ACTIVE','2026-01-21'),
(22,22,'Punto','Hatchback','Diesel','ACTIVE','2026-01-22'),
(23,23,'Pajero','SUV','Diesel','ACTIVE','2026-01-23'),
(24,24,'D-Max','Pickup','Diesel','ACTIVE','2026-01-24'),
(25,25,'Trax','Van','Diesel','ACTIVE','2026-01-25'),
(26,26,'Dost','Mini Truck','Diesel','ACTIVE','2026-01-26'),
(27,27,'Pro 2049','Truck','Diesel','ACTIVE','2026-01-27'),
(28,28,'Atto 3','SUV','Electric','ACTIVE','2026-01-28'),
(29,29,'Model 3','Sedan','Electric','ACTIVE','2026-01-29'),
(30,30,'ES 300h','Sedan','Hybrid','ACTIVE','2026-01-30');


INSERT INTO MI_VEHICLE (vehicle_id, customer_id, make_id, model_id, registration_no, manufacture_year, color) VALUES
(1,1,1,1,'TN01AB1001',2021,'White'),
(2,2,2,2,'TN02BC1002',2022,'Red'),
(3,3,3,3,'TN03CD1003',2023,'Blue'),
(4,4,4,4,'TN04DE1004',2020,'Black'),
(5,5,5,5,'TN05EF1005',2021,'Silver'),
(6,6,6,6,'TN06FG1006',2022,'Grey'),
(7,7,7,7,'TN07GH1007',2021,'White'),
(8,8,8,8,'TN08HI1008',2023,'Red'),
(9,9,9,9,'TN09IJ1009',2022,'Blue'),
(10,10,10,10,'TN10JK1010',2021,'Black'),
(11,11,11,11,'TN11KL1011',2023,'Silver'),
(12,12,12,12,'TN12LM1012',2022,'Grey'),
(13,13,13,13,'TN13MN1013',2020,'White'),
(14,14,14,14,'TN14NO1014',2021,'Red'),
(15,15,15,15,'TN15OP1015',2022,'Blue'),
(16,16,16,16,'TN16PQ1016',2023,'Black'),
(17,17,17,17,'TN17QR1017',2021,'Silver'),
(18,18,18,18,'TN18RS1018',2022,'Grey'),
(19,19,19,19,'TN19ST1019',2023,'White'),
(20,20,20,20,'TN20TU1020',2020,'Red'),
(21,21,21,21,'TN21UV1021',2021,'Blue'),
(22,22,22,22,'TN22VW1022',2022,'Black'),
(23,23,23,23,'TN23WX1023',2023,'Silver'),
(24,24,24,24,'TN24XY1024',2021,'Grey'),
(25,25,25,25,'TN25YZ1025',2022,'White'),
(26,26,26,26,'TN26ZA1026',2020,'Red'),
(27,27,27,27,'TN27AB1027',2023,'Blue'),
(28,28,28,28,'TN28BC1028',2021,'Black'),
(29,29,29,29,'TN29CD1029',2022,'Silver'),
(30,30,30,30,'TN30DE1030',2024,'Grey');

INSERT INTO MI_QUOTE (quote_id, customer_id, vehicle_id, quote_date, cover_type, premium_amount, status) VALUES
(1,1,1,'2026-01-01','Comprehensive',18500.00,'APPROVED'),
(2,2,2,'2026-01-02','Third Party',9200.00,'APPROVED'),
(3,3,3,'2026-01-03','Comprehensive',21000.00,'PENDING'),
(4,4,4,'2026-01-04','Third Party',8700.00,'APPROVED'),
(5,5,5,'2026-01-05','Comprehensive',19500.00,'APPROVED'),
(6,6,6,'2026-01-06','Third Party',9800.00,'PENDING'),
(7,7,7,'2026-01-07','Comprehensive',22500.00,'APPROVED'),
(8,8,8,'2026-01-08','Third Party',9100.00,'APPROVED'),
(9,9,9,'2026-01-09','Comprehensive',20500.00,'PENDING'),
(10,10,10,'2026-01-10','Third Party',8900.00,'APPROVED'),
(11,11,11,'2026-01-11','Comprehensive',23000.00,'APPROVED'),
(12,12,12,'2026-01-12','Third Party',9600.00,'PENDING'),
(13,13,13,'2026-01-13','Comprehensive',21800.00,'APPROVED'),
(14,14,14,'2026-01-14','Third Party',9400.00,'APPROVED'),
(15,15,15,'2026-01-15','Comprehensive',24000.00,'PENDING'),
(16,16,16,'2026-01-16','Third Party',10200.00,'APPROVED'),
(17,17,17,'2026-01-17','Comprehensive',21500.00,'APPROVED'),
(18,18,18,'2026-01-18','Third Party',9300.00,'PENDING'),
(19,19,19,'2026-01-19','Comprehensive',25000.00,'APPROVED'),
(20,20,20,'2026-01-20','Third Party',9900.00,'APPROVED'),
(21,21,21,'2026-01-21','Comprehensive',22800.00,'PENDING'),
(22,22,22,'2026-01-22','Third Party',9700.00,'APPROVED'),
(23,23,23,'2026-01-23','Comprehensive',23500.00,'APPROVED'),
(24,24,24,'2026-01-24','Third Party',9500.00,'PENDING'),
(25,25,25,'2026-01-25','Comprehensive',24500.00,'APPROVED'),
(26,26,26,'2026-01-26','Third Party',10100.00,'APPROVED'),
(27,27,27,'2026-01-27','Comprehensive',22200.00,'PENDING'),
(28,28,28,'2026-01-28','Third Party',9800.00,'APPROVED'),
(29,29,29,'2026-01-29','Comprehensive',23800.00,'APPROVED'),
(30,30,30,'2026-01-30','Third Party',9900.00,'PENDING');


INSERT INTO MI_POLICY (policy_id, quote_id, policy_number, issue_date, expiry_date, total_premium, status) VALUES
(1,1,'POL2026001','2026-01-01','2027-01-01',18500.00,'ACTIVE'),
(2,2,'POL2026002','2026-01-02','2027-01-02',9200.00,'ACTIVE'),
(3,3,'POL2026003','2026-01-03','2027-01-03',21000.00,'ACTIVE'),
(4,4,'POL2026004','2026-01-04','2027-01-04',8700.00,'ACTIVE'),
(5,5,'POL2026005','2026-01-05','2027-01-05',19500.00,'ACTIVE'),
(6,6,'POL2026006','2026-01-06','2027-01-06',9800.00,'ACTIVE'),
(7,7,'POL2026007','2026-01-07','2027-01-07',22500.00,'ACTIVE'),
(8,8,'POL2026008','2026-01-08','2027-01-08',9100.00,'ACTIVE'),
(9,9,'POL2026009','2026-01-09','2027-01-09',20500.00,'ACTIVE'),
(10,10,'POL2026010','2026-01-10','2027-01-10',8900.00,'ACTIVE'),
(11,11,'POL2026011','2026-01-11','2027-01-11',23000.00,'ACTIVE'),
(12,12,'POL2026012','2026-01-12','2027-01-12',9600.00,'ACTIVE'),
(13,13,'POL2026013','2026-01-13','2027-01-13',21800.00,'ACTIVE'),
(14,14,'POL2026014','2026-01-14','2027-01-14',9400.00,'ACTIVE'),
(15,15,'POL2026015','2026-01-15','2027-01-15',24000.00,'ACTIVE'),
(16,16,'POL2026016','2026-01-16','2027-01-16',10200.00,'ACTIVE'),
(17,17,'POL2026017','2026-01-17','2027-01-17',21500.00,'ACTIVE'),
(18,18,'POL2026018','2026-01-18','2027-01-18',9300.00,'ACTIVE'),
(19,19,'POL2026019','2026-01-19','2027-01-19',25000.00,'ACTIVE'),
(20,20,'POL2026020','2026-01-20','2027-01-20',9900.00,'ACTIVE'),
(21,21,'POL2026021','2026-01-21','2027-01-21',22800.00,'ACTIVE'),
(22,22,'POL2026022','2026-01-22','2027-01-22',9700.00,'ACTIVE'),
(23,23,'POL2026023','2026-01-23','2027-01-23',23500.00,'ACTIVE'),
(24,24,'POL2026024','2026-01-24','2027-01-24',9500.00,'ACTIVE'),
(25,25,'POL2026025','2026-01-25','2027-01-25',24500.00,'ACTIVE'),
(26,26,'POL2026026','2026-01-26','2027-01-26',10100.00,'ACTIVE'),
(27,27,'POL2026027','2026-01-27','2027-01-27',22200.00,'ACTIVE'),
(28,28,'POL2026028','2026-01-28','2027-01-28',9800.00,'ACTIVE'),
(29,29,'POL2026029','2026-01-29','2027-01-29',23800.00,'ACTIVE'),
(30,30,'POL2026030','2026-01-30','2027-01-30',9900.00,'ACTIVE');


INSERT INTO MI_PAYMENT (payment_id, policy_id, payment_date, amount, currency, payment_mode, payment_status) VALUES
(1,1,'2026-01-01',18500.00,'INR','UPI','SUCCESS'),
(2,2,'2026-01-02',9200.00,'INR','Credit Card','SUCCESS'),
(3,3,'2026-01-03',21000.00,'INR','Net Banking','SUCCESS'),
(4,4,'2026-01-04',8700.00,'INR','Debit Card','SUCCESS'),
(5,5,'2026-01-05',19500.00,'INR','UPI','SUCCESS'),
(6,6,'2026-01-06',9800.00,'INR','Cash','SUCCESS'),
(7,7,'2026-01-07',22500.00,'INR','Credit Card','SUCCESS'),
(8,8,'2026-01-08',9100.00,'INR','UPI','SUCCESS'),
(9,9,'2026-01-09',20500.00,'INR','Net Banking','SUCCESS'),
(10,10,'2026-01-10',8900.00,'INR','Debit Card','SUCCESS'),
(11,11,'2026-01-11',23000.00,'INR','UPI','SUCCESS'),
(12,12,'2026-01-12',9600.00,'INR','Credit Card','SUCCESS'),
(13,13,'2026-01-13',21800.00,'INR','Net Banking','SUCCESS'),
(14,14,'2026-01-14',9400.00,'INR','Cash','SUCCESS'),
(15,15,'2026-01-15',24000.00,'INR','UPI','SUCCESS'),
(16,16,'2026-01-16',10200.00,'INR','Debit Card','SUCCESS'),
(17,17,'2026-01-17',21500.00,'INR','Credit Card','SUCCESS'),
(18,18,'2026-01-18',9300.00,'INR','UPI','SUCCESS'),
(19,19,'2026-01-19',25000.00,'INR','Net Banking','SUCCESS'),
(20,20,'2026-01-20',9900.00,'INR','Cash','SUCCESS'),
(21,21,'2026-01-21',22800.00,'INR','UPI','SUCCESS'),
(22,22,'2026-01-22',9700.00,'INR','Credit Card','SUCCESS'),
(23,23,'2026-01-23',23500.00,'INR','Net Banking','SUCCESS'),
(24,24,'2026-01-24',9500.00,'INR','Debit Card','SUCCESS'),
(25,25,'2026-01-25',24500.00,'INR','UPI','SUCCESS'),
(26,26,'2026-01-26',10100.00,'INR','Cash','SUCCESS'),
(27,27,'2026-01-27',22200.00,'INR','Credit Card','SUCCESS'),
(28,28,'2026-01-28',9800.00,'INR','UPI','SUCCESS'),
(29,29,'2026-01-29',23800.00,'INR','Net Banking','SUCCESS'),
(30,30,'2026-01-30',9900.00,'INR','Debit Card','SUCCESS');

INSERT INTO MI_PREMIUM_RATE (rate_id, vehicle_category, cover_type, base_rate, tax_rate, effective_date, status) VALUES
(1,'Hatchback','Comprehensive',15000.00,18.00,'2026-01-01','ACTIVE'),
(2,'Hatchback','Third Party',6000.00,18.00,'2026-01-02','ACTIVE'),
(3,'Sedan','Comprehensive',18000.00,18.00,'2026-01-03','ACTIVE'),
(4,'Sedan','Third Party',7000.00,18.00,'2026-01-04','ACTIVE'),
(5,'SUV','Comprehensive',22000.00,18.00,'2026-01-05','ACTIVE'),
(6,'SUV','Third Party',8500.00,18.00,'2026-01-06','ACTIVE'),
(7,'MPV','Comprehensive',21000.00,18.00,'2026-01-07','ACTIVE'),
(8,'MPV','Third Party',8000.00,18.00,'2026-01-08','ACTIVE'),
(9,'Pickup','Comprehensive',24000.00,18.00,'2026-01-09','ACTIVE'),
(10,'Pickup','Third Party',9500.00,18.00,'2026-01-10','ACTIVE'),
(11,'Mini Truck','Comprehensive',26000.00,18.00,'2026-01-11','ACTIVE'),
(12,'Mini Truck','Third Party',10000.00,18.00,'2026-01-12','ACTIVE'),
(13,'Truck','Comprehensive',30000.00,18.00,'2026-01-13','ACTIVE'),
(14,'Truck','Third Party',12000.00,18.00,'2026-01-14','ACTIVE'),
(15,'Van','Comprehensive',19000.00,18.00,'2026-01-15','ACTIVE'),
(16,'Van','Third Party',7500.00,18.00,'2026-01-16','ACTIVE'),
(17,'Electric','Comprehensive',25000.00,18.00,'2026-01-17','ACTIVE'),
(18,'Electric','Third Party',9000.00,18.00,'2026-01-18','ACTIVE'),
(19,'Hybrid','Comprehensive',23000.00,18.00,'2026-01-19','ACTIVE'),
(20,'Hybrid','Third Party',8800.00,18.00,'2026-01-20','ACTIVE'),
(21,'Luxury Sedan','Comprehensive',35000.00,18.00,'2026-01-21','ACTIVE'),
(22,'Luxury Sedan','Third Party',14000.00,18.00,'2026-01-22','ACTIVE'),
(23,'Luxury SUV','Comprehensive',40000.00,18.00,'2026-01-23','ACTIVE'),
(24,'Luxury SUV','Third Party',16000.00,18.00,'2026-01-24','ACTIVE'),
(25,'Commercial','Comprehensive',28000.00,18.00,'2026-01-25','ACTIVE'),
(26,'Commercial','Third Party',11000.00,18.00,'2026-01-26','ACTIVE'),
(27,'Bus','Comprehensive',45000.00,18.00,'2026-01-27','ACTIVE'),
(28,'Bus','Third Party',18000.00,18.00,'2026-01-28','ACTIVE'),
(29,'Auto Rickshaw','Comprehensive',12000.00,18.00,'2026-01-29','ACTIVE'),
(30,'Auto Rickshaw','Third Party',5000.00,18.00,'2026-01-30','ACTIVE');


INSERT INTO MI_ADDON_COVER (addon_id, addon_name, description, addon_cost, tax_amount, status, added_on) VALUES
(1,'Zero Depreciation','Covers depreciation cost',2500.00,450.00,'ACTIVE','2026-01-01'),
(2,'Engine Protection','Protects engine from water damage',1800.00,324.00,'ACTIVE','2026-01-02'),
(3,'Roadside Assistance','24x7 roadside support',1200.00,216.00,'ACTIVE','2026-01-03'),
(4,'Consumables Cover','Covers consumable parts',1000.00,180.00,'ACTIVE','2026-01-04'),
(5,'Key Replacement','Replacement of lost keys',800.00,144.00,'ACTIVE','2026-01-05'),
(6,'Tyre Protection','Covers tyre damage',1500.00,270.00,'ACTIVE','2026-01-06'),
(7,'Return to Invoice','Invoice value reimbursement',3000.00,540.00,'ACTIVE','2026-01-07'),
(8,'Passenger Cover','Passenger accident cover',900.00,162.00,'ACTIVE','2026-01-08'),
(9,'Personal Accident','Owner personal accident cover',2000.00,360.00,'ACTIVE','2026-01-09'),
(10,'NCB Protection','No Claim Bonus protection',1700.00,306.00,'ACTIVE','2026-01-10'),
(11,'Daily Allowance','Daily travel allowance',1100.00,198.00,'ACTIVE','2026-01-11'),
(12,'Hospital Cash','Hospital cash benefit',1300.00,234.00,'ACTIVE','2026-01-12'),
(13,'Electrical Accessories','Coverage for electrical accessories',1600.00,288.00,'ACTIVE','2026-01-13'),
(14,'Non-Electrical Accessories','Coverage for non-electrical accessories',1400.00,252.00,'ACTIVE','2026-01-14'),
(15,'Windshield Cover','Windshield repair coverage',950.00,171.00,'ACTIVE','2026-01-15'),
(16,'Battery Protect','Battery replacement coverage',1250.00,225.00,'ACTIVE','2026-01-16'),
(17,'Paint Protection','Paint damage coverage',1350.00,243.00,'ACTIVE','2026-01-17'),
(18,'Flood Cover','Flood damage protection',2200.00,396.00,'ACTIVE','2026-01-18'),
(19,'Fire Protection','Fire damage coverage',2400.00,432.00,'ACTIVE','2026-01-19'),
(20,'Theft Protection','Vehicle theft coverage',2600.00,468.00,'ACTIVE','2026-01-20'),
(21,'Glass Cover','Glass damage protection',850.00,153.00,'ACTIVE','2026-01-21'),
(22,'Bumper Cover','Bumper repair coverage',750.00,135.00,'ACTIVE','2026-01-22'),
(23,'Seat Cover','Seat cover replacement',650.00,117.00,'ACTIVE','2026-01-23'),
(24,'Airbag Cover','Airbag replacement coverage',1900.00,342.00,'ACTIVE','2026-01-24'),
(25,'Fuel Assistance','Emergency fuel assistance',500.00,90.00,'ACTIVE','2026-01-25'),
(26,'Towing Service','Vehicle towing assistance',1400.00,252.00,'ACTIVE','2026-01-26'),
(27,'Lockout Assistance','Door unlock assistance',700.00,126.00,'ACTIVE','2026-01-27'),
(28,'Emergency Travel','Emergency travel support',1000.00,180.00,'ACTIVE','2026-01-28'),
(29,'Trip Cancellation','Trip interruption coverage',1550.00,279.00,'ACTIVE','2026-01-29'),
(30,'Complete Protection','Comprehensive add-on package',5000.00,900.00,'ACTIVE','2026-01-30');
 

INSERT INTO MI_POLICY_ADDON (policy_addon_id, policy_id, addon_id, addon_amount, tax, total_amount, status) VALUES
(1,1,1,2500.00,450.00,2950.00,'ACTIVE'),
(2,2,2,1800.00,324.00,2124.00,'ACTIVE'),
(3,3,3,1200.00,216.00,1416.00,'ACTIVE'),
(4,4,4,1000.00,180.00,1180.00,'ACTIVE'),
(5,5,5,800.00,144.00,944.00,'ACTIVE'),
(6,6,6,1500.00,270.00,1770.00,'ACTIVE'),
(7,7,7,3000.00,540.00,3540.00,'ACTIVE'),
(8,8,8,900.00,162.00,1062.00,'ACTIVE'),
(9,9,9,2000.00,360.00,2360.00,'ACTIVE'),
(10,10,10,1700.00,306.00,2006.00,'ACTIVE'),
(11,11,11,1100.00,198.00,1298.00,'ACTIVE'),
(12,12,12,1300.00,234.00,1534.00,'ACTIVE'),
(13,13,13,1600.00,288.00,1888.00,'ACTIVE'),
(14,14,14,1400.00,252.00,1652.00,'ACTIVE'),
(15,15,15,950.00,171.00,1121.00,'ACTIVE'),
(16,16,16,1250.00,225.00,1475.00,'ACTIVE'),
(17,17,17,1350.00,243.00,1593.00,'ACTIVE'),
(18,18,18,2200.00,396.00,2596.00,'ACTIVE'),
(19,19,19,2400.00,432.00,2832.00,'ACTIVE'),
(20,20,20,2600.00,468.00,3068.00,'ACTIVE'),
(21,21,21,850.00,153.00,1003.00,'ACTIVE'),
(22,22,22,750.00,135.00,885.00,'ACTIVE'),
(23,23,23,650.00,117.00,767.00,'ACTIVE'),
(24,24,24,1900.00,342.00,2242.00,'ACTIVE'),
(25,25,25,500.00,90.00,590.00,'ACTIVE'),
(26,26,26,1400.00,252.00,1652.00,'ACTIVE'),
(27,27,27,700.00,126.00,826.00,'ACTIVE'),
(28,28,28,1000.00,180.00,1180.00,'ACTIVE'),
(29,29,29,1550.00,279.00,1829.00,'ACTIVE'),
(30,30,30,5000.00,900.00,5900.00,'ACTIVE');

INSERT INTO MI_CLAIM (claim_id, policy_id, claim_date, claim_amount, claim_status, approved_by, remarks) VALUES
(1,1,'2026-02-01',12000.00,'APPROVED','Admin','Accident claim approved'),
(2,2,'2026-02-02',5000.00,'PENDING','Manager','Under verification'),
(3,3,'2026-02-03',18000.00,'APPROVED','Admin','Engine damage'),
(4,4,'2026-02-04',7500.00,'REJECTED','Manager','Documents incomplete'),
(5,5,'2026-02-05',15000.00,'APPROVED','Admin','Collision damage'),
(6,6,'2026-02-06',6000.00,'PENDING','Manager','Inspection pending'),
(7,7,'2026-02-07',22000.00,'APPROVED','Admin','Major accident'),
(8,8,'2026-02-08',4500.00,'REJECTED','Manager','Policy expired'),
(9,9,'2026-02-09',17000.00,'APPROVED','Admin','Vehicle repair'),
(10,10,'2026-02-10',8000.00,'PENDING','Manager','Awaiting survey report'),
(11,11,'2026-02-11',25000.00,'APPROVED','Admin','Total loss claim'),
(12,12,'2026-02-12',7000.00,'PENDING','Manager','Verification in progress'),
(13,13,'2026-02-13',16000.00,'APPROVED','Admin','Fire damage'),
(14,14,'2026-02-14',5500.00,'REJECTED','Manager','Claim not covered'),
(15,15,'2026-02-15',20000.00,'APPROVED','Admin','Flood damage'),
(16,16,'2026-02-16',6500.00,'PENDING','Manager','Inspection pending'),
(17,17,'2026-02-17',14000.00,'APPROVED','Admin','Windshield replacement'),
(18,18,'2026-02-18',9000.00,'REJECTED','Manager','Late claim submission'),
(19,19,'2026-02-19',21000.00,'APPROVED','Admin','Theft recovery'),
(20,20,'2026-02-20',8500.00,'PENDING','Manager','Awaiting approval'),
(21,21,'2026-02-21',19000.00,'APPROVED','Admin','Accidental damage'),
(22,22,'2026-02-22',6000.00,'REJECTED','Manager','Duplicate claim'),
(23,23,'2026-02-23',17500.00,'APPROVED','Admin','Engine repair'),
(24,24,'2026-02-24',7200.00,'PENDING','Manager','Survey pending'),
(25,25,'2026-02-25',23000.00,'APPROVED','Admin','Vehicle replacement'),
(26,26,'2026-02-26',6800.00,'REJECTED','Manager','Invalid documents'),
(27,27,'2026-02-27',15500.00,'APPROVED','Admin','Tyre damage'),
(28,28,'2026-02-28',8200.00,'PENDING','Manager','Processing'),
(29,29,'2026-03-01',24000.00,'APPROVED','Admin','Comprehensive claim'),
(30,30,'2026-03-02',9500.00,'REJECTED','Manager','Claim exceeds coverage');

INSERT INTO MI_LOV (lov_id, lov_type, lov_code, lov_value, display_order, status, added_on) VALUES
(1,'USER_TYPE','ADM','ADMIN',1,'ACTIVE','2026-01-01'),
(2,'USER_TYPE','CUS','CUSTOMER',2,'ACTIVE','2026-01-01'),
(3,'USER_TYPE','BRK','BROKER',3,'ACTIVE','2026-01-01'),
(4,'GENDER','M','Male',1,'ACTIVE','2026-01-02'),
(5,'GENDER','F','Female',2,'ACTIVE','2026-01-02'),
(6,'POLICY_STATUS','ACT','ACTIVE',1,'ACTIVE','2026-01-03'),
(7,'POLICY_STATUS','EXP','EXPIRED',2,'ACTIVE','2026-01-03'),
(8,'POLICY_STATUS','CAN','CANCELLED',3,'ACTIVE','2026-01-03'),
(9,'PAYMENT_MODE','UPI','UPI',1,'ACTIVE','2026-01-04'),
(10,'PAYMENT_MODE','CC','Credit Card',2,'ACTIVE','2026-01-04'),
(11,'PAYMENT_MODE','DC','Debit Card',3,'ACTIVE','2026-01-04'),
(12,'PAYMENT_MODE','NB','Net Banking',4,'ACTIVE','2026-01-04'),
(13,'PAYMENT_MODE','CSH','Cash',5,'ACTIVE','2026-01-04'),
(14,'CLAIM_STATUS','PEN','PENDING',1,'ACTIVE','2026-01-05'),
(15,'CLAIM_STATUS','APR','APPROVED',2,'ACTIVE','2026-01-05'),
(16,'CLAIM_STATUS','REJ','REJECTED',3,'ACTIVE','2026-01-05'),
(17,'COVER_TYPE','COMP','Comprehensive',1,'ACTIVE','2026-01-06'),
(18,'COVER_TYPE','TP','Third Party',2,'ACTIVE','2026-01-06'),
(19,'VEHICLE_STATUS','NEW','New',1,'ACTIVE','2026-01-07'),
(20,'VEHICLE_STATUS','USED','Used',2,'ACTIVE','2026-01-07'),
(21,'FUEL_TYPE','PET','Petrol',1,'ACTIVE','2026-01-08'),
(22,'FUEL_TYPE','DSL','Diesel',2,'ACTIVE','2026-01-08'),
(23,'FUEL_TYPE','ELE','Electric',3,'ACTIVE','2026-01-08'),
(24,'FUEL_TYPE','HYB','Hybrid',4,'ACTIVE','2026-01-08'),
(25,'LOGIN_STATUS','ACT','ACTIVE',1,'ACTIVE','2026-01-09'),
(26,'LOGIN_STATUS','INA','INACTIVE',2,'ACTIVE','2026-01-09'),
(27,'BROKER_STATUS','ACT','ACTIVE',1,'ACTIVE','2026-01-10'),
(28,'BROKER_STATUS','INA','INACTIVE',2,'ACTIVE','2026-01-10'),
(29,'ADDON_STATUS','ACT','ACTIVE',1,'ACTIVE','2026-01-11'),
(30,'ADDON_STATUS','INA','INACTIVE',2,'ACTIVE','2026-01-11');
drop procedure employeesalary;
use motor_insurance_db;
delimiter $$
create procedure employeeupdate(in d_id int)
begin
select lov_id,sum(display_order) as total_salary from mi_lov where lov_id=d_id group by lov_id;
end $$
delimiter ;
call employeeupdate(5);

drop procedure employeesalary;
use motor_insurance_db;
delimiter $$
create procedure employeesalary(in p_id int,in d_amount decimal(10,2)) 
begin
declare d_amount decimal(10,2);
select claim_amount into d_amount from mi_claim where claim_id=p_id;
if d_amount >5000 then update mi_claim set  claim_amount=d_amount where claim_id=p_id;
end if;
end $$
delimiter ;
call employeesalary(4,7500);

drop view customerupdate;
create view customerupdate as
select 
c.claim_id,
c.policy_id,
c.claim_date,
d.addon_id,
d.addon_name,
d.addon_cost from mi_claim c inner join mi_addon_cover d on c.claim_id=d.addon_id;
select*from customerupdate;

update mi_addon_cover set addon_cost= 5000 where addon_id=1;
select*from customerupdate;
drop procedure addonsalary;
delimiter $$
create procedure addonsalary(in n_id int,p_amount decimal(10,2))
begin
declare p_amount decimal(10,2);
select addon_cost into p_amount from mi_addon_cover where addon_id=n_id;
if p_amount>800 then  update  mi_addon_cover set addon_cost=p_amount+tax_amount where addon_id=n_id;
else 
select 'not eligible' as msg;
end if;
end $$
delimiter ;
call addonsalary(1,700);
select*from mi_addon_cover;

use motor_insurance_db;
select*from mi_customer;
drop procedure sp_add_customer;
delimiter $$
create procedure sp_add_customer (in p_customer_id int,in d_first_name varchar(50),in c_gender varchar(50) )
begin
insert into mi_customer (customer_id,first_name,last_name,dob,gender,national_id,mobile) values( 31,'guru','prasath','1993-09-18','male','AAD1000234',983345566);
select*from mi_customer where customer_id=p_customer_id;
end $$
delimiter ;
call sp_add_customer(1,'swathi','female');
select*from mi_customer;


use motor_insurance_db;
delimiter $$
create procedure sp_add_customer(    IN p_customer_id INT,
    IN p_first_name VARCHAR(50),
    IN p_last_name VARCHAR(50),
    IN p_mobile bigint,
    IN p_gender VARCHAR(20)
)
begin
insert into mi_customer(customer_id,first_name,last_name,mobile,gender)values(33,'jack','son',9299031909,'male');
end $$
delimiter ;
call sp_add_customer(33,'jack','son',9299031909,'male');
select*from mi_customer;

select*from mi_vehicle;
drop procedure sp_customer_orders;
delimiter $$
create procedure  sp_customer_orders (in p_customer_id int)
begin
select c.customer_id,c.first_name,c.last_name,p.customer_id,p.make_id from mi_customer c inner join mi_vehicle p on c.customer_id=p.customer_id where c.customer_id=p_customer_id;
end $$
delimiter ;
call sp_customer_orders(4);

drop procedure sp_customer_ranking;
delimiter $$
create procedure sp_customer_ranking()
begin
select c.first_name,
c.gender,
p.vehicle_id,
p.make_id 
from mi_customer c join mi_vehicle p on c.customer_id=p.customer_id group by c.first_name,c.gender,p.vehicle_id,p.make_id having sum(p.make_id)>1  order by (p.vehicle_id) asc;
end $$
delimiter ;
call sp_customer_ranking();

select*from mi_customer;
select*from mi_policy;


delimiter $$
create procedure sp_customer_details (in c_customer_id int,
in c_first_name varchar(50),
in c_last_name varchar(50),
in c_gender varchar(50),
in c_mobile  bigint)
begin
select c.customer_id,
c.first_name,
c.gender,
p.policy_id,
p.policy_number from mi_customer c join mi_policy p on c.customer_id=c_customer_id
 group by c.customer_id,c.first_name,c.gender,p.policy_id,p.policy_number
 having sum(p.policy_id)>2;
end $$
call sp_customer_details(33,'jack','son','male',9299031909);

select*from mi_payment;

drop procedure sp_get_details;
delimiter $$
create procedure sp_get_details(in p_payment_id int,
p_policy_id int,
p_amount decimal(10,2),
p_payment_status varchar(30))
begin 
declare v_amount decimal(10,2);
 select amount into v_amount from mi_payment where payment_id=p_payment_id;  
 if p_amount < 9000 then
select payment_id,policy_id,payment_status from mi_payment where payment_id=p_payment_id;
else
select p.payment_id,
p.policy_id,
p.amount,
c.customer_id,
c.first_name from mi_payment p join mi_customer c on p.payment_id=c.customer_id
 group by p.payment_id,p.policy_id,p.amount,c.customer_id,c.first_name 
 having count(p.payment_id)>=1
 order by (p.payment_id) desc;
end if;
end $$
delimiter ;
call sp_get_details(2,2,9200,'active');


delimiter $$
create function fn_customer_details( p_amount int)
returns varchar(300)
deterministic
begin
declare v_amount decimal(10,2);
select amount into v_amount from mi_payment where amount=p_amount ;
if p_amount <9000 then
return "high payment";
else 
return "low payment";
end if;
end $$
delimiter ;

SELECT payment_id, policy_id, amount
FROM mi_payment;

select fn_customer_details(2);

drop function  fn_customer_update;
delimiter $$
create function fn_customer_update(p_id int)
returns decimal(10,2)
deterministic
begin
declare total_amount decimal(10,2);
select sum(amount) into total_amount from mi_payment ;
return total_amount;
end $$
delimiter ;

select fn_customer_update(2);

select*from mi_payment;
drop trigger before_insert_trigger;
delimiter $$
create trigger before_insert_trigger
before insert on mi_payment
for each row
begin
if new.amount<0 then
       SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment amount cannot be negative';
    END IF;
END $$
delimiter ;

INSERT INTO mi_payment(payment_id, amount)
VALUES (101, 5000);



delimiter $$
create trigger before_insert_trigger
before insert on mi_payment
for each row
begin
if new.payment_status is null then set new.payment_status= 'pending';
end if;
end $$
delimiter ;

INSERT INTO mi_payment(payment_id, policy_id, amount)
VALUES (102, 1, 5000);

drop trigger before_update_trigger;
use  motor_insurance_db;
select*from mi_quote;
delimiter $$
create trigger before_update_trigger
before update on mi_quote
for each row
begin
if new.premium_amount <=0 then
       SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment amount cannot be less than zero';
end if;
end $$
delimiter ;
UPDATE mi_quote
SET premium_amount = -500
WHERE quote_id = 33;
SELECT * FROM mi_quote WHERE vehicle_id = 33;
INSERT INTO mi_quote
(quote_id, vehicle_id, premium_amount)
VALUES
(33, 33, 20000);

select*from mi_customer;
DELIMITER $$
CREATE PROCEDURE SP_ADD_CUSTOMER
(
    IN P_CUSTOMER_ID INT,
    IN P_FIRST_NAME VARCHAR(50),
    IN P_LAST_NAME VARCHAR(50),
    IN P_DOB DATE,
    IN P_GENDER VARCHAR(10),
    IN P_NATIONAL_ID VARCHAR(20),
    IN P_MOBILE bigint
)
BEGIN

    INSERT INTO MI_CUSTOMER
    (
        customer_id,
        first_name,
        last_name,
        dob,
        gender,
        national_id,
        mobile
    )
    VALUES
    (
        P_CUSTOMER_ID,
        P_FIRST_NAME,
        P_LAST_NAME,
        P_DOB,
        P_GENDER,
        P_NATIONAL_ID,
        P_MOBILE
    );

    SELECT 'Customer Registered Successfully' AS MESSAGE;

END $$

DELIMITER ;

call sp_add_customer(34,'hari','prasath','1990-06-12','male','AAD10034',9078674211);
drop procedure sp_register_vehicle;

DELIMITER $$

CREATE PROCEDURE SP_REGISTER_VEHICLE
(
    IN P_VEHICLE_ID INT,
    IN P_CUSTOMER_ID INT,
    IN P_MAKE_ID INT,
    IN P_MODEL_ID INT,
    IN P_REG_NO VARCHAR(20),
    IN P_YEAR INT,
    IN P_COLOR VARCHAR(20)
)
BEGIN

    INSERT INTO MI_VEHICLE
    (
        vehicle_id,
        customer_id,
        make_id,
        model_id,
        registration_no,
        manufacture_year,
        color
    )
    VALUES
    (
        P_VEHICLE_ID,
        P_CUSTOMER_ID,
        P_MAKE_ID,
        P_MODEL_ID,
        P_REG_NO,
        P_YEAR,
        P_COLOR
    );

    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS Customer_Name,
        mk.make_name,
        md.model_name,
        v.registration_no,
        v.manufacture_year,
        v.color
    FROM MI_VEHICLE v
    INNER JOIN MI_CUSTOMER c
        ON v.customer_id = c.customer_id
    INNER JOIN MI_VEHICLE_MAKE mk
        ON v.make_id = mk.make_id
    INNER JOIN MI_VEHICLE_MODEL md
        ON v.model_id = md.model_id
    WHERE v.vehicle_id = P_VEHICLE_ID;

END $$

DELIMITER ;
CALL SP_REGISTER_VEHICLE
(
    31,            
    1,               
    2,               
    3,               
    'TN58AB1234',
    2023,
    'White'
);
select*from mi_vehicle_model;

select*from mi_premium_rate;
select*from mi_vehicle;

drop procedure sp_generate_quote;


DELIMITER $$
CREATE PROCEDURE SP_GENERATE_QUOTE
(
    IN P_QUOTE_ID INT,
    IN P_VEHICLE_ID INT,
    IN P_COVER_TYPE VARCHAR(30)
)
BEGIN

    DECLARE V_CATEGORY VARCHAR(30);
    DECLARE V_BASE_RATE DECIMAL(10,2);
    DECLARE V_TAX_RATE DECIMAL(10,2);
    DECLARE V_PREMIUM DECIMAL(10,2);


    SELECT body_type
    INTO V_CATEGORY
    FROM MI_VEHICLE_MODEL
    WHERE model_id =
    (
        SELECT model_id
        FROM MI_VEHICLE
        WHERE vehicle_id = P_VEHICLE_ID
    );

    
    SELECT base_rate, tax_rate
    INTO V_BASE_RATE, V_TAX_RATE
    FROM MI_PREMIUM_RATE
    WHERE vehicle_category = V_CATEGORY
      AND cover_type = P_COVER_TYPE
      AND status = 'ACTIVE'
    LIMIT 1;


    SET V_PREMIUM = V_BASE_RATE + (V_BASE_RATE * V_TAX_RATE / 100);


    INSERT INTO MI_QUOTE
    (
        quote_id,
        vehicle_id,
        cover_type,
        premium_amount
    )
    VALUES
    (
        P_QUOTE_ID,
        P_VEHICLE_ID,
        P_COVER_TYPE,
        V_PREMIUM
    );

    
    SELECT
        quote_id,
        vehicle_id,
        cover_type,
        premium_amount
    FROM MI_QUOTE
    WHERE quote_id = P_QUOTE_ID;

END$$

DELIMITER ;
CALL SP_GENERATE_QUOTE
(
    31,
    1,
    'Comprehensive'
);


select*from mi_policy;

drop procedure sp_record_payment;


DELIMITER $$

CREATE PROCEDURE SP_RECORD_PAYMENT
(
    IN P_PAYMENT_ID INT,
    IN P_POLICY_ID INT,
    IN P_PAYMENT_DATE DATE,
    IN P_AMOUNT DECIMAL(10,2),
    IN P_CURRENCY VARCHAR(10),
    IN P_PAYMENT_MODE VARCHAR(20)
)
BEGIN

    INSERT INTO MI_PAYMENT
    (
        payment_id,
        policy_id,
        payment_date,
        amount,
        currency,
        payment_mode,
        payment_status
    )
    VALUES
    (
        P_PAYMENT_ID,
        P_POLICY_ID,
        P_PAYMENT_DATE,
        P_AMOUNT,
        P_CURRENCY,
        P_PAYMENT_MODE,
        'SUCCESS'
    );

    SELECT
        p.policy_id,
        p.policy_number,
        m.payment_id,
        m.payment_date,
        m.amount,
        m.currency,
        m.payment_mode,
        m.payment_status
    FROM MI_POLICY p
    INNER JOIN MI_PAYMENT m
        ON p.policy_id = m.policy_id
    WHERE m.payment_id = P_PAYMENT_ID;

END$$

DELIMITER ;

CALL SP_RECORD_PAYMENT
(
    34,
    1,
    '2026-01-10',
    18500.00,
    'INR',
    'UPI'
);
select* from mi_payment;

drop procedure SP_ADD_POLICY_ADDON;



DELIMITER $$

CREATE FUNCTION FN_TOTAL_AMOUNT
(
    P_POLICY_PREMIUM DECIMAL(10,2),
    P_ADDON_COST DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN P_POLICY_PREMIUM + P_ADDON_COST;
END$$


DELIMITER $$
CREATE PROCEDURE SP_ADD_POLICY_ADDON
(
    IN P_POLICY_ADDON_ID INT,
    IN P_POLICY_ID INT,
    IN P_ADDON_ID INT
)
BEGIN

    DECLARE V_POLICY_PREMIUM DECIMAL(10,2);
    DECLARE V_ADDON_COST DECIMAL(10,2);
    DECLARE V_TAX DECIMAL(10,2);
    DECLARE V_TOTAL DECIMAL(10,2);

    SELECT total_premium
    INTO V_POLICY_PREMIUM
    FROM MI_POLICY
    WHERE policy_id = P_POLICY_ID;

    SELECT addon_cost, tax_amount
    INTO V_ADDON_COST, V_TAX
    FROM MI_ADDON_COVER
    WHERE addon_id = P_ADDON_ID;

    SET V_TOTAL = V_POLICY_PREMIUM + V_ADDON_COST;


    INSERT INTO MI_POLICY_ADDON
    (
        policy_addon_id,
        policy_id,
        addon_id,
        addon_amount,
        tax,
        total_amount,
        status
    )
    VALUES
    (
        P_POLICY_ADDON_ID,
        P_POLICY_ID,
        P_ADDON_ID,
        V_ADDON_COST,
        V_TAX,
        V_TOTAL,
        'ACTIVE'
    );

    
    SELECT
        policy_addon_id,
        policy_id,
        addon_id,
        addon_amount,
        tax,
        total_amount,
        status
    FROM MI_POLICY_ADDON
    WHERE policy_addon_id = P_POLICY_ADDON_ID;

END$$

DELIMITER ;
CALL SP_ADD_POLICY_ADDON
(
    35,
    1,
    1
);




DELIMITER $$

CREATE PROCEDURE REGISTER_CLAIM (
    IN P_POLICY_ID INT,
    IN P_AMOUNT DECIMAL(10,2),
    IN P_REASON VARCHAR(255)
)
BEGIN
    DECLARE V_EXISTS INT DEFAULT 0;

    
    SELECT COUNT(*)
    INTO V_EXISTS
    FROM MI_POLICY
    WHERE POLICY_ID = P_POLICY_ID;

    IF V_EXISTS = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid Policy ID';
    ELSE

        INSERT INTO MI_CLAIM (
            POLICY_ID,
            CLAIM_AMOUNT,
            CLAIM_REASON,
            CLAIM_DATE,
            CLAIM_STATUS
        )
        VALUES (
            P_POLICY_ID,
            P_AMOUNT,
            P_REASON,
            NOW(),
            'REGISTERED'
        );
    END IF;

END$$
DELIMITER ;
CALL REGISTER_CLAIM(35, 50000, 'Accident');
select*from mi_claim;




SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.mobile,
    c.gender,
    c.dob,

    v.vehicle_id,
    v.registration_no,
    v.make_id,
    v.model_id,
    v.manufacture_year,
    v.color,

    q.quote_id,
    q.quote_date,
    q.cover_type,
    q.premium_amount,
    q.status AS quote_status,

    p.policy_id,
    p.policy_number,
    p.issue_date,
    p.expiry_date,
    p.total_premium,
    p.status AS policy_status,

    pay.payment_id,
    pay.payment_date,
    pay.amount,
    pay.currency,
    pay.payment_mode,
    pay.payment_status

FROM mi_customer c
INNER JOIN mi_vehicle v
    ON c.customer_id = v.customer_id
INNER JOIN mi_quote q
    ON c.customer_id = q.customer_id
   AND v.vehicle_id = q.vehicle_id
INNER JOIN mi_policy p
    ON q.quote_id = p.quote_id
INNER JOIN mi_payment pay
    ON p.policy_id = pay.policy_id
ORDER BY c.customer_id;


DELIMITER $$

CREATE PROCEDURE TopPremiumCustomers()
BEGIN
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        SUM(pay.amount) AS total_payment
    FROM mi_customer c
    INNER JOIN mi_quote q
        ON c.customer_id = q.customer_id
    INNER JOIN mi_policy p
        ON q.quote_id = p.quote_id
    INNER JOIN mi_payment pay
        ON p.policy_id = pay.policy_id
    GROUP BY c.customer_id, c.first_name, c.last_name
    HAVING SUM(pay.amount) >
    (
        SELECT AVG(total_payment)
        FROM
        (
            SELECT SUM(pay2.amount) AS total_payment
            FROM mi_customer c2
            INNER JOIN mi_quote q2
                ON c2.customer_id = q2.customer_id
            INNER JOIN mi_policy p2
                ON q2.quote_id = p2.quote_id
            INNER JOIN mi_payment pay2
                ON p2.policy_id = pay2.policy_id
            GROUP BY c2.customer_id
        ) avg_payments
    )
    ORDER BY total_payment DESC;
END $$

DELIMITER ;
CALL TopPremiumCustomers();



DELIMITER $$

CREATE PROCEDURE VehicleWisePremiumReport()
BEGIN
    SELECT
        mk.make_name,
        md.model_name,
        COUNT(v.vehicle_id) AS vehicle_count,
        SUM(q.premium_amount) AS total_premium
    FROM mi_vehicle_make mk
    INNER JOIN mi_vehicle_model md
        ON mk.make_id = md.make_id
    INNER JOIN mi_vehicle v
        ON md.model_id = v.model_id
    INNER JOIN mi_quote q
        ON v.vehicle_id = q.vehicle_id
    GROUP BY
        mk.make_name,
        md.model_name
    ORDER BY
        total_premium DESC;
END $$

DELIMITER ;

CALL VehicleWisePremiumReport();