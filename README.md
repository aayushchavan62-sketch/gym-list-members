# Nittro Gym - Management System

A complete, high-performance Gym Management System featuring a modern, responsive frontend and a robust SQL database schema.

## 🚀 Features

- **Dynamic Dashboard**: Real-time stats (Total Members, Active Trainers, Revenue, Equipment) and recent activity tracking.
- **Member Management**: Full CRUD operations for managing gym members, their contact info, and membership status.
- **Trainer Management**: Track trainers, their specializations, and hire dates.
- **Equipment Tracking**: Monitor gym equipment inventory, categories, and maintenance status.
- **Responsive Design**: Mobile-friendly glassmorphism UI built with vanilla CSS.
- **Analytical Reports**: Ready-to-use SQL queries for business intelligence.

## 📂 Project Structure

- `index.html`: The main frontend application. It includes:
    - **HTML5 Structure**: Semantic layout with navigation tabs.
    - **Premium CSS**: Dark mode, glassmorphism effects, and smooth animations.
    - **JavaScript (ES6+)**: Simulated database logic and UI interactions.
- `schema.sql`: The PostgreSQL/MySQL compatible database schema. Includes tables for:
    - `members`
    - `trainers`
    - `membership_plans`
    - `subscriptions`
    - `equipment`
    - `attendance`
    - `workout_schedules`
- `queries.sql`: A collection of useful SQL queries for reporting (Revenue, Expiring memberships, Attendance stats, etc.).

## 🛠️ How to Use

### Frontend (Static Site)
1. Open `index.html` in any modern web browser.
2. Navigate through the tabs (Dashboard, Members, Trainers, Equipment).
3. Add, edit, or delete data to see the UI respond in real-time. (Note: Data is saved in memory and will reset on page refresh).

### Backend (SQL)
1. Copy the contents of `schema.sql` into your SQL client (e.g., pgAdmin, MySQL Workbench).
2. Execute the script to create the database structure and insert sample data.
3. Use the queries in `queries.sql` to generate reports from your database.

## ✨ Tech Stack
- **Frontend**: HTML5, CSS3 (Vanilla), JavaScript (Vanilla).
- **Icons**: Font Awesome 6.
- **Typography**: Google Fonts (Inter).
- **Database**: SQL (Relational Schema).

---
*Created with ❤️ for Gym Management Enthusiasts.*
