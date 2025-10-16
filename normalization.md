Here, `host_name` depends on the **User**, not directly on the Property.  
This is a **transitive dependency**.

### After Applying 3NF
We separate the related data into different tables:
- `User(user_id, first_name, last_name, email, phone)`
- `Property(property_id, user_id, title, description, price_per_night, address, city, country)`
- `Booking(booking_id, user_id, property_id, check_in, check_out, total_price, status)`
- `Payment(payment_id, booking_id, amount, payment_date, payment_method, status)`
- `Review(review_id, booking_id, user_id, rating, comment, created_at)`
- `Location(location_id, city, country)` *(optional)*

✅ Now every non-key attribute depends only on the key, and nothing else.

---

## Final Normalized Tables (3NF)

| Table | Primary Key | Description |
|--------|--------------|-------------|
| **User** | user_id | Stores user (guest/host) information |
| **Property** | property_id | Stores property details |
| **Booking** | booking_id | Stores booking/reservation information |
| **Payment** | payment_id | Stores payment details |
| **Review** | review_id | Stores user reviews |
| **Location** | location_id | Stores city and country information (optional) |

---

## Benefits of Normalization

| Benefit | Description |
|----------|-------------|
| ✅ **Removes Redundancy** | No duplicate data stored across tables |
| ✅ **Improves Data Integrity** | Updates or deletes affect only one table |
| ✅ **Enhances Query Performance** | Data retrieval becomes faster and cleaner |
| ✅ **Ensures Scalability** | Easy to add new features like amenities or messaging |

---

## Summary
After applying **1NF**, **2NF**, and **3NF**, the Airbnb database design is:
- Efficient and easy to maintain  
- Free of redundancy and anomalies  
- Ready for schema implementation using SQL (DDL)  

---

**Author:** Andrea Pasquale  
**Institution:** ALX Airbnb Database Project  
**Date:** October 2025
