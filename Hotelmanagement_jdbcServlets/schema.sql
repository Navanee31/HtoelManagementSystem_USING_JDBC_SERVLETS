CREATE DATABASE IF NOT EXISTS hotel_db;
USE hotel_db;

-- 1. Admin Users Table
CREATE TABLE IF NOT EXISTS ADMIN_USERS (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(50) NOT NULL
);

-- Insert default admin if not exists
INSERT INTO ADMIN_USERS (username, password)
SELECT 'admin', 'admin123'
WHERE NOT EXISTS (SELECT 1 FROM ADMIN_USERS WHERE username = 'admin');

-- 2. Hotel Rooms Table
CREATE TABLE IF NOT EXISTS HOTEL_ROOMS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    type VARCHAR(50) NOT NULL, -- 'Standard', 'Deluxe', 'Suite'
    price DOUBLE NOT NULL,     -- Price per night
    status VARCHAR(20) DEFAULT 'Available', -- 'Available', 'Booked', 'Maintenance'
    image_url VARCHAR(255),
    description VARCHAR(500)
);

-- Insert some default rooms if table is empty
INSERT INTO HOTEL_ROOMS (room_number, type, price, status, image_url, description)
SELECT '101', 'Standard', 1500.0, 'Available', 'https://images.unsplash.com/photo-1611891487122-2075b96244e1?q=80&w=600&auto=format&fit=crop', 'Comfortable standard room with a queen bed, high-speed Wi-Fi, and smart TV.'
WHERE NOT EXISTS (SELECT 1 FROM HOTEL_ROOMS WHERE room_number = '101');

INSERT INTO HOTEL_ROOMS (room_number, type, price, status, image_url, description)
SELECT '102', 'Standard', 1500.0, 'Available', 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?q=80&w=600&auto=format&fit=crop', 'Cozy standard room featuring modern amenities, workstation, and shower.'
WHERE NOT EXISTS (SELECT 1 FROM HOTEL_ROOMS WHERE room_number = '102');

INSERT INTO HOTEL_ROOMS (room_number, type, price, status, image_url, description)
SELECT '201', 'Deluxe', 3500.0, 'Available', 'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?q=80&w=600&auto=format&fit=crop', 'Spacious deluxe room offering a king bed, city views, mini-fridge, and lounge chair.'
WHERE NOT EXISTS (SELECT 1 FROM HOTEL_ROOMS WHERE room_number = '201');

INSERT INTO HOTEL_ROOMS (room_number, type, price, status, image_url, description)
SELECT '202', 'Deluxe', 3500.0, 'Available', 'https://images.unsplash.com/photo-1590490360182-c33d57733427?q=80&w=600&auto=format&fit=crop', 'Premium deluxe room featuring custom lighting, garden view, and luxury bath products.'
WHERE NOT EXISTS (SELECT 1 FROM HOTEL_ROOMS WHERE room_number = '202');

INSERT INTO HOTEL_ROOMS (room_number, type, price, status, image_url, description)
SELECT '301', 'Suite', 7500.0, 'Available', 'https://images.unsplash.com/photo-1582719508461-905c673771fd?q=80&w=600&auto=format&fit=crop', 'Ultra-luxurious suite with separate living area, panoramic balcony, jacuzzi, and butler service.'
WHERE NOT EXISTS (SELECT 1 FROM HOTEL_ROOMS WHERE room_number = '301');

-- 3. Room Bookings Table
CREATE TABLE IF NOT EXISTS ROOM_BOOKINGS (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    total_price DOUBLE NOT NULL,
    status VARCHAR(20) DEFAULT 'Confirmed', -- 'Confirmed', 'Cancelled', 'Checked-In', 'Checked-Out'
    FOREIGN KEY (room_id) REFERENCES HOTEL_ROOMS(id) ON DELETE CASCADE
);
