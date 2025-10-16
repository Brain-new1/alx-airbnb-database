-- Airbnb Clone Project - Sample Data Seed
-- Author: Andrea Pasquale
-- Description: This script inserts sample data into the Airbnb Clone database.
-- Date: October 2025

USE airbnb_clone;

-- 1. Insert Users
INSERT INTO users (first_name, last_name, email, phone, password)
VALUES 
('John', 'Doe', 'john@example.com', '9876543210', 'password123'),
('Mary', 'Smith', 'mary@example.com', '9988776655', 'marypass'),
('Paul', 'Emmanuel', 'paul@example.com', '7894561230', 'paulpass'),
('Andrea', 'Pasquale', 'andrea@ppsavani.edu.in', '9999999999', 'andrea123');

-- 2. Insert Hosts
INSERT INTO hosts (user_id, bio, verified)
VALUES
(1, 'Friendly host from Surat, India.', TRUE),
(2, 'Nature lover offering cozy stays in Wau, South Sudan.', TRUE);

-- 3. Insert Listings
INSERT INTO listings (host_id, title, description, price, location, property_type, available_from, available_to)
VALUES
(1, 'Modern Apartment in Surat', '2BHK apartment near city center with Wi-Fi and AC.', 2500.00, 'Surat, India', 'Apartment', '2025-10-01', '2025-12-31'),
(2, 'Peaceful Cottage in Wau', 'Quiet cottage with garden and free parking.', 1500.00, 'Wau, South Sudan', 'Cottage', '2025-10-15', '2025-12-15');

-- 4. Insert Amenities
INSERT INTO amenities (name)
VALUES 
('Wi-Fi'), 
('Air Conditioning'), 
('Kitchen'), 
('Free Parking'), 
('Garden'), 
('TV');

-- 5. Map Listing Amenities
INSERT INTO listing_amenities (listing_id, amenity_id)
VALUES
(1, 1), (1, 2), (1, 3), (2, 1), (2, 4), (2, 5);

-- 6. Insert Bookings
INSERT INTO bookings (listing_id, user_id, start_date, end_date, total_price, status)
VALUES
(1, 3, '2025-10-20', '2025-10-25', 12500.00, 'confirmed'),
(2, 4, '2025-11-05', '2025-11-10', 7500.00, 'pending');

-- 7. Insert Payments
INSERT INTO payments (booking_id, amount, payment_method, status)
VALUES
(1, 12500.00, 'credit_card', 'completed'),
(2, 7500.00, 'upi', 'pending');

-- 8. Insert Reviews
INSERT INTO reviews (booking_id, user_id, rating, comment)
VALUES
(1, 3, 5, 'Great apartment! Clean, comfortable, and well-located.'),
(2, 4, 4, 'Beautiful stay, but Wi-Fi could be improved.');

-- ✅ Sample data inserted successfully
