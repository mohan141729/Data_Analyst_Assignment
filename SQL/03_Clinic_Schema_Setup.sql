DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinics;

CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(12,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(200),
    amount DECIMAL(12,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO clinics VALUES
('c1', 'HealthFirst Clinic', 'Mumbai', 'Maharashtra', 'India'),
('c2', 'CareWell Center', 'Pune', 'Maharashtra', 'India'),
('c3', 'WellBeing Clinic', 'Bangalore', 'Karnataka', 'India');

INSERT INTO customer VALUES
('cust1', 'Jon Doe', '9700000001'),
('cust2', 'Emma Watson', '9700000002'),
('cust3', 'Raj Patel', '9700000003');

INSERT INTO clinic_sales VALUES
('ord1', 'cust1', 'c1', 25000, '2021-11-05 10:00:00', 'online'),
('ord2', 'cust2', 'c1', 15000, '2021-11-10 11:00:00', 'offline'),
('ord3', 'cust3', 'c2', 32000, '2021-11-15 09:30:00', 'insurance'),
('ord4', 'cust1', 'c3', 18500, '2021-11-20 14:00:00', 'online');

INSERT INTO expenses VALUES
('exp1', 'c1', 'staff salaries', 15000, '2021-11-30 08:00:00'),
('exp2', 'c2', 'rent', 12000, '2021-11-01 08:00:00'),
('exp3', 'c3', 'utilities', 4200, '2021-11-15 10:00:00'),
('exp4', 'c1', 'medicines restock', 8500, '2021-11-20 09:00:00');
