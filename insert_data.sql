USE SmartParkingDB;

-- Insert users
INSERT INTO Users (name, email, role, phone) VALUES
('Alice Johnson', 'alice@example.com', 'driver', '9876543210'),
('Bob Smith', 'bob@example.com', 'driver', '8765432109'),
('Admin User', 'admin@example.com', 'admin', '9123456780');

-- Insert parking slots
INSERT INTO ParkingSlots (slot_number, is_available, level) VALUES
('A1', TRUE, 1),
('A2', TRUE, 1),
('B1', TRUE, 2),
('B2', TRUE, 2);

-- Insert vehicles
INSERT INTO Vehicles (user_id, plate_number, vehicle_type) VALUES
(1, 'TN10AB1234', 'car'),
(2, 'TN20XY5678', 'bike');

-- Insert bookings
INSERT INTO Bookings (user_id, vehicle_id, slot_id, status) VALUES
(1, 1, 1, 'booked'),
(2, 2, 2, 'completed');

-- Insert payments
INSERT INTO Payments (booking_id, amount, payment_method) VALUES
(1, 50.00, 'online'),
(2, 30.00, 'cash');
