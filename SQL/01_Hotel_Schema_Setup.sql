DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address TEXT
);

CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO users VALUES
('u1', 'John Doe', '9712345670', 'john@example.com', '10, Street A'),
('u2', 'Jane Smith', '9712345671', 'jane@example.com', '20, Street B'),
('u3', 'Bob Johnson', '9712345672', 'bob@example.com', '30, Street C');

INSERT INTO items VALUES
('i1', 'Tawa Paratha', 18.00),
('i2', 'Paneer Butter Masala', 149.00),
('i3', 'Chicken Curry', 169.00);

INSERT INTO bookings VALUES
('b1', '2021-10-05 09:10:00', '101', 'u1'),
('b2', '2021-11-12 08:45:00', '102', 'u1'),
('b3', '2021-11-30 10:30:00', '103', 'u2'),
('b4', '2021-10-10 16:15:00', '104', 'u3');

INSERT INTO booking_commercials VALUES
('bc1', 'b1', 'bill1', '2021-10-06 11:00:00', 'i1', 2),
('bc2', 'b1', 'bill1', '2021-10-06 11:00:00', 'i2', 10),
('bc3', 'b2', 'bill2', '2021-11-13 08:00:00', 'i3', 2),
('bc4', 'b3', 'bill3', '2021-11-30 12:00:00', 'i2', 3),
('bc5', 'b4', 'bill4', '2021-10-11 14:00:00', 'i3', 10);
