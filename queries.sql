USE SmartParkingDB;

-- 1. Show all available parking slots
SELECT slot_number, level FROM ParkingSlots WHERE is_available = TRUE;

-- 2. Show all bookings with user and vehicle details
SELECT b.booking_id, u.name, v.plate_number, p.slot_number, b.status
FROM Bookings b
JOIN Users u ON b.user_id = u.user_id
JOIN Vehicles v ON b.vehicle_id = v.vehicle_id
JOIN ParkingSlots p ON b.slot_id = p.slot_id;

-- 3. Show all payments
SELECT p.payment_id, u.name, pay.amount, pay.payment_method
FROM Payments pay
JOIN Bookings b ON pay.booking_id = b.booking_id
JOIN Users u ON b.user_id = u.user_id;
