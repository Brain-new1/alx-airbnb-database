# Airbnb Database Design – Entity Relationship Diagram (ERD)

## 📘 Project Overview
This document defines the entities, attributes, and relationships for the Airbnb database project. The goal is to design a well-structured relational model that supports an Airbnb-like platform, enabling users to list properties, make bookings, process payments, and leave reviews.

The ERD (Entity-Relationship Diagram) represents the foundation of the system, ensuring data consistency, scalability, and referential integrity.

---

## 🧩 Identified Entities and Attributes

### 1️⃣ **User**
Represents all users of the system (guests and hosts).

| Attribute | Description |
|------------|--------------|
| user_id (PK) | Unique identifier for each user |
| first_name | User’s first name |
| last_name | User’s last name |
| email | Unique email address |
| phone | Contact number |
| password | Encrypted user password |
| created_at | Account creation timestamp |

---

### 2️⃣ **Property**
Represents listings or accommodations offered by hosts.

| Attribute | Description |
|------------|--------------|
| property_id (PK) | Unique identifier for each property |
| user_id (FK) | References the host (User) who owns the property |
| title | Short title of the listing |
| description | Detailed description of the property |
| price_per_night | Cost per night of stay |
| address | Street address of the property |
| city | City where the property is located |
| country | Country where the property is located |
| created_at | Timestamp when the property was listed |

---

### 3️⃣ **Booking**
Represents a reservation made by a guest for a property.

| Attribute | Description |
|------------|--------------|
| booking_id (PK) | Unique booking identifier |
| user_id (FK) | References the guest (User) who booked the property |
| property_id (FK) | References the booked property |
| check_in | Date of check-in |
| check_out | Date of check-out |
| total_price | Total price of the stay |
| status | Booking status (`pending`, `confirmed`, `cancelled`) |

---

### 4️⃣ **Payment**
Represents the transaction details for a specific booking.

| Attribute | Description |
|------------|--------------|
| payment_id (PK) | Unique identifier for each payment |
| booking_id (FK) | References the related booking |
| amount | Payment amount |
| payment_date | Date of the payment |
| payment_method | Method of payment (`credit_card`, `paypal`, `cash`) |
| status | Payment status (`paid`, `pending`, `failed`) |

---

### 5️⃣ **Review**
Represents feedback left by users after completing a stay.

| Attribute | Description |
|------------|--------------|
| review_id (PK) | Unique identifier for each review |
| booking_id (FK) | References the booking being reviewed |
| user_id (FK) | References the user who wrote the review |
| rating | Numeric rating (1–5) |
| comment | Text feedback |
| created_at | Timestamp when the review was submitted |

---

### 6️⃣ **Location** *(Optional Enhancement)*
Used to normalize property locations and allow easy search/filter.

| Attribute | Description |
|------------|--------------|
| location_id (PK) | Unique identifier for the location |
| city | City name |
| country | Country name |

---

## 🔗 Relationships Between Entities

| Relationship | Type | Description |
|---------------|------|--------------|
| User → Property | 1-to-Many | One user (host) can own multiple properties |
| User → Booking | 1-to-Many | One user (guest) can make multiple bookings |
| Property → Booking | 1-to-Many | One property can be booked multiple times |
| Booking → Payment | 1-to-1 | Each booking has one payment |
| Booking → Review | 1-to-1 | Each booking can have one review |
| Property → Location | Many-to-1 | Many properties can belong to one location |

---

## 🧠 Design Notes
- All primary keys are **auto-incremented integers**.
- **Foreign keys** maintain referential integrity between related tables.
- Each table includes a **created_at** timestamp for data tracking.
- Relationships are designed to support scalability and data normalization.
- The design allows easy query operations such as:
  - Fetch all bookings for a user
  - List all properties in a city
  - Retrieve reviews for a property
  - Track payments by booking

---

## ✅ Summary
The ERD establishes the foundation for the Airbnb-like database system. It ensures:
- Clear separation of entities and their relationships  
- Reduced redundancy through normalization  
- Data integrity using primary and foreign keys  
- Flexibility for future scalability (adding new entities like amenities or messages)

This ERD serves as the blueprint for the next stages of database design:
1. **Normalization (3NF)**
2. **Schema creation (DDL)**
3. **Database seeding (DML)**

---

**Author:** Andrea Pasquale  
**Institution:** ALX Airbnb Database Project  
**Date:** October 2025
