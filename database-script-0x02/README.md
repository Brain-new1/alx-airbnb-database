# Airbnb Clone Database - Seed Data

## 📖 Overview
This directory (`database-script-0x02/`) contains the **sample data (seed file)** used to populate the Airbnb Clone database.  
It provides initial test data for users, hosts, listings, amenities, bookings, payments, and reviews.

---

## 🧱 What This Script Does
- Populates the **Users** and **Hosts** tables with example people.
- Adds **Listings** located in *Surat (India)* and *Wau (South Sudan)*.
- Defines common **Amenities** like Wi-Fi, Parking, and Kitchen.
- Links amenities to listings through the `listing_amenities` table.
- Creates **Bookings**, **Payments**, and **Reviews** for testing relationships.

---

## ⚙️ How to Use

### 1. Ensure Database Exists
Make sure you already ran the `schema.sql` file from `database-script-0x01/`:
```sql
source database-script-0x01/schema.sql;
