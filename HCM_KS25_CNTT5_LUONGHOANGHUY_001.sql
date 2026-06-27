CREATE DATABASE IF NOT EXISTS ManageLogistics;
USE ManageLogistics;

DROP TABLE IF EXISTS Shippers;
DROP TABLE IF EXISTS Vehicle_Details;
DROP TABLE IF EXISTS Shipments;
DROP TABLE IF EXISTS Delivery_orders;
DROP TABLE IF EXISTS Delivery_log;

CREATE TABLE Shippers(
	driver_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone_number CHAR(10) NOT NULL,
    license_type CHAR(5) NOT NULL,
    rating INT CHECK (rating >= 0) DEFAULT 5.0
);

CREATE TABLE Vehicle_Details(
	vehicle_id VARCHAR(10) PRIMARY KEY,
    driver_id INT NOT NULL,
    license_plate VARCHAR(20) NOT NULL,
    vehicle_type VARCHAR(20) NOT NULL,
    max_payload INT NOT NULL CHECK ( max_payload > 0),
    CONSTRAINT fk_shipper_vehicle_details FOREIGN KEY (driver_id) REFERENCES Shippers(driver_id)
);

CREATE TABLE Shipments(
	shipment_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    actual_weight DECIMAL(10,2) NOT NULL CHECK(actual_weight > 0),
    shipment_value INT NOT NULL,
    shipment_status VARCHAR(10) NOT NULL
);

CREATE TABLE Delivery_orders(
	order_id VARCHAR(15) NOT NULL,
    PRIMARY KEY(order_id),
    shipment_id VARCHAR(10) NOT NULL,
    driver_id INT NOT NULL,
    vehicle_id VARCHAR(10) NOT NULL,
    assigned_time DATETIME NOT NULL,
    shipping_fee DECIMAL(10,2) NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_shippers_delivery_orders FOREIGN KEY (driver_id) REFERENCES Shippers(driver_id),
    CONSTRAINT fk_shipment_delivery_orders FOREIGN KEY (shipment_id) REFERENCES Shipments(shipment_id),
    CONSTRAINT fk_vehicle_dettails_delivery_orders FOREIGN KEY (vehicle_id) REFERENCES Vehicle_Details(vehicle_id)
);

CREATE TABLE Delivery_log(
	log_id INT NOT NULL,
    PRIMARY KEY(log_id),
    order_id VARCHAR(15) NOT NULL,
    current_location VARCHAR(100) NOT NULL,
    log_time DATETIME NOT NULL,
    note TEXT ,
    CONSTRAINT fk_delivery_orders_delivery_log FOREIGN KEY (order_id) REFERENCES Delivery_orders(order_id)
);

INSERT INTO Shippers(driver_id,full_name , phone_number,license_type,rating) VALUES
 (1,'Nguyen Van An','0901234567','C',4.8),
 (2,'Tran Thi Binh','0912345678','A2',5.0),
 (3,'Le Hoang Nam','0983456789','FC',4.2),
 (4,'Pham Minh Duc','0354567890','B2',4.9),
 (5,'Hoang Quoc Viet','0775678901','C',4.7);
 
INSERT INTO Vehicle_Details(vehicle_id, driver_id,  license_plate,vehicle_type, max_payload) VALUES
('101',1,'29C-123.45','Truck',3500),
('102',2,'59A-888.88','Mortorbike',500),
('103',3,'15R-999.99','Container',32000),
('104',4,'30F-111.22','Truck',1500),
('105',5,'43C-444.55','Truck',5000);

INSERT INTO Shipments(shipment_id,product_name ,actual_weight,shipment_value,shipment_status ) VALUES
('5001','Smart TV Samsung 55 inch',25.5, 15000000,'In Transit'),
('5002','Laptop Dell XPS',2.0,35000000,'Delivered'),
('5003','Máy nén khí công nghiệp',450.0,120000000,'In Transit'),
('5004','Thùng trái cây nhập khẩu',115.0,2500000,'Returned'),
('5005','Máy giặt LG Inverter',70.0,9500000,'In Transit');

INSERT INTO Delivery_orders(order_id ,shipment_id,driver_id,vehicle_id,assigned_time,shipping_fee ,order_status) Values
('9001','5001',1,'101','2024-05-20 08:00:00',2000000,'Processing'),
('9002','5002',2,'102','2024-05-20 09:30:00',3500000,'Finished'),
('9003','5003',3,'103','2024-05-20 10:15:00',2500000,'Processing'),
('9004','5004',4,'104','2024-05-21 07:00:00',1500000,'Finished'),
('9005','5005',5,'105','2024-05-21 08:45:00',2500000,'Pending');

INSERT INTO Delivery_log(log_id,order_id, current_location,log_time,note) VALUES
(1,'9001','Kho tổng(Hà Nội)','2024-05-20 08:15:00','Rời kho'),
(2,'9001','Trạm thu phí Phủ Lý','2024-05-20 10:30:00','Đã đến điểm đích');

UPDATE Delivery_orders d
JOIN Shipments s ON d.shipment_id = s.shipment_id
SET shipping_fee = shipping_fee * 1.10
WHERE order_status = 'Finished' AND actual_weight > 100.0;

-- Câu 2 
DELETE FROM Delivery_log
WHERE log_time < '2024-05-21';

-- pHAN 2:
-- cau 1:
SELECT license_plate , vehicle_type , max_payload FROM  Vehicle_Details
WHERE max_payload > 5000 AND vehicle_type = 'Container';

-- CAu 2:
SELECT full_name , phone_number FROM Shippers
WHERE (rating BETWEEN 4.5 AND 5.0) AND phone_number LIKE '090%';

-- Câu 3
SELECT * FROM Shipments
ORDER BY shipment_value DESC
LIMIT 2 OFFSET 2;

-- PHân 3
-- cau 1:
SELECT sh.full_name , s.shipment_id , s.product_name , d.shipping_fee , d.assigned_time
FROM  Delivery_orders d
JOIN Shippers sh ON d.driver_id  = sh.driver_id 
JOIN  Shipments s ON   d.shipment_id  = s.shipment_id ;
-- Cau 2:

