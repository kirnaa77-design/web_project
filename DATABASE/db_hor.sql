
-- =============================
-- FULL NORMALIZED DATABASE SCHEMA
-- Includes: admin, guest, room (normalized), transaction (normalized)
-- =============================

-- Table: admin
CREATE TABLE admin (
  admin_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL
);

-- Table: guest
CREATE TABLE guest (
  guest_id INT PRIMARY KEY AUTO_INCREMENT,
  firstname VARCHAR(50),
  middlename VARCHAR(50),
  lastname VARCHAR(50),
  address VARCHAR(100),
  contactno VARCHAR(20)
);

-- Normalized Table: room_type
CREATE TABLE room_type (
  room_type_id INT PRIMARY KEY AUTO_INCREMENT,
  type_name VARCHAR(50) NOT NULL UNIQUE,
  price DECIMAL(10,2) NOT NULL
);

-- Normalized Table: room
CREATE TABLE room_new (
  room_id INT PRIMARY KEY,
  room_type_id INT NOT NULL,
  photo VARCHAR(100),
  FOREIGN KEY (room_type_id) REFERENCES room_type(room_type_id)
);

-- Normalized Table: transaction
CREATE TABLE transaction_new (
  transaction_id INT PRIMARY KEY,
  guest_id INT NOT NULL,
  room_id INT NOT NULL,
  extra_bed INT DEFAULT 0,
  status VARCHAR(20),
  days INT,
  checkin DATETIME,
  checkout DATETIME,
  FOREIGN KEY (guest_id) REFERENCES guest(guest_id),
  FOREIGN KEY (room_id) REFERENCES room_new(room_id)
);

-- Optional Data Population Scripts

-- Populate room_type
INSERT INTO room_type (type_name, price)
SELECT DISTINCT room_type, CAST(price AS DECIMAL(10,2))
FROM room;

-- Populate room_new
INSERT INTO room_new (room_id, room_type_id, photo)
SELECT r.room_id, rt.room_type_id, r.photo
FROM room r
JOIN room_type rt ON r.room_type = rt.type_name;

-- Populate transaction_new
INSERT INTO transaction_new (
  transaction_id, guest_id, room_id, extra_bed, status, days,
  checkin, checkout
)
SELECT 
  t.transaction_id, t.guest_id, t.room_id, t.extra_bed, t.status, t.days,
  CONCAT(t.checkin, ' ', t.checkin_time),
  CONCAT(t.checkout, ' ', t.checkout_time)
FROM transaction t;
