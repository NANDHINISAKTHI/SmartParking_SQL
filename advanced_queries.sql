USE SmartParkingDB;

-- 1. Find the most booked parking slot
SELECT p.slot_number, COUNT(*) AS total_bookings
FROM Bookings b
JOIN ParkingSlots p ON b.slot_id = p.slot_id
GROUP BY p.slot_number
ORDER BY total_bookings DESC
LIMIT 1;

-- 2. Calculate total revenue collected
SELECT SUM(amount) AS total_revenue FROM Payments;

-- 3. Show users who have spent more than 40
SELECT u.name, SUM(pay.amount) AS total_spent
FROM Payments pay
JOIN Bookings b ON pay.booking_id = b.booking_id
JOIN Users u ON b.user_id = u.user_id
GROUP BY u.name
HAVING total_spent > 40;

-- 4. Show currently active (booked) slots
SELECT p.slot_number, u.name, v.plate_number
FROM Bookings b
JOIN ParkingSlots p ON b.slot_id = p.slot_id
JOIN Users u ON b.user_id = u.user_id
JOIN Vehicles v ON b.vehicle_id = v.vehicle_id
WHERE b.status = 'booked';
