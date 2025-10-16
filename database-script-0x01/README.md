# Airbnb Clone Database Project

## 📖 Overview
This project is a **database design** for an Airbnb-like booking platform.  
It focuses on creating a normalized, relational database schema that supports users, hosts, listings, bookings, reviews, and payments.

---

## 🧱 Database Structure
The project includes the following main tables:
1. **Users** – stores information about registered users.
2. **Hosts** – represents users who can list properties.
3. **Listings** – contains property details listed by hosts.
4. **Bookings** – tracks reservation details between users and listings.
5. **Reviews** – allows users to review their booking experience.
6. **Payments** – manages transactions made for bookings.
7. **Amenities** – stores available property amenities.
8. **Listing_Amenities** – connects listings with their amenities.

---

## ⚙️ How to Use

### 1. Create Database
```sql
CREATE DATABASE airbnb_clone;
USE airbnb_clone;
