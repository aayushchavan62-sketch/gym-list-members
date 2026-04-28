-- Gym Management System - PostgreSQL Schema

-- 1. Members Table
CREATE TABLE members (
    member_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    gender VARCHAR(10),
    address TEXT,
    join_date DATE DEFAULT CURRENT_DATE,
    membership_status VARCHAR(20) DEFAULT 'Active' CHECK (membership_status IN ('Active', 'Inactive', 'Suspended', 'Pending'))
);

-- 2. Membership Plans Table
CREATE TABLE membership_plans (
    plan_id SERIAL PRIMARY KEY,
    plan_name VARCHAR(100) NOT NULL,
    duration_months INTEGER NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    description TEXT
);

-- 3. Subscriptions Table
CREATE TABLE subscriptions (
    subscription_id SERIAL PRIMARY KEY,
    member_id INTEGER REFERENCES members(member_id) ON DELETE CASCADE,
    plan_id INTEGER REFERENCES membership_plans(plan_id) ON DELETE RESTRICT,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Paid' CHECK (payment_status IN ('Paid', 'Pending', 'Failed')),
    amount_paid DECIMAL(10, 2) NOT NULL
);

-- 4. Trainers Table
CREATE TABLE trainers (
    trainer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    specialization VARCHAR(100),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary DECIMAL(10, 2)
);

-- 5. Equipment Table
CREATE TABLE equipment (
    equipment_id SERIAL PRIMARY KEY,
    equipment_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    purchase_date DATE,
    maintenance_date DATE,
    status VARCHAR(20) DEFAULT 'Available' CHECK (status IN ('Available', 'Under Maintenance', 'Out of Order')),
    quantity INTEGER DEFAULT 1
);

-- 6. Attendance Table
CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    member_id INTEGER REFERENCES members(member_id) ON DELETE CASCADE,
    check_in TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    check_out TIMESTAMP
);

-- 7. Workout Schedules Table
CREATE TABLE workout_schedules (
    schedule_id SERIAL PRIMARY KEY,
    member_id INTEGER REFERENCES members(member_id) ON DELETE CASCADE,
    trainer_id INTEGER REFERENCES trainers(trainer_id) ON DELETE SET NULL,
    day_of_week VARCHAR(10) CHECK (day_of_week IN ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')),
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    workout_type VARCHAR(100)
);

-- ==========================================================
-- Sample Data Insertion
-- ==========================================================

-- Insert Membership Plans
INSERT INTO membership_plans (plan_name, duration_months, price, description) VALUES
('Basic Monthly', 1, 49.99, 'Access to basic gym equipment.'),
('Pro Quarterly', 3, 129.99, 'Access to all equipment and group classes.'),
('Elite Annual', 12, 499.99, 'All access, including personal training sessions & spa.');

-- Insert Trainers
INSERT INTO trainers (first_name, last_name, email, phone, specialization, hire_date, salary) VALUES
('John', 'Doe', 'john.doe@gym.com', '555-0101', 'Weightlifting', '2023-01-15', 50000.00),
('Jane', 'Smith', 'jane.smith@gym.com', '555-0102', 'Yoga & Pilates', '2023-03-10', 48000.00),
('Mike', 'Johnson', 'mike.j@gym.com', '555-0103', 'Cardio & HIIT', '2023-06-20', 45000.00);

-- Insert Members
INSERT INTO members (first_name, last_name, email, phone, date_of_birth, gender, address, join_date, membership_status) VALUES
('Alice', 'Williams', 'alice.w@email.com', '555-1001', '1990-05-14', 'Female', '123 Maple St', '2024-01-05', 'Active'),
('Bob', 'Brown', 'bob.b@email.com', '555-1002', '1985-08-22', 'Male', '456 Oak Ave', '2024-02-10', 'Active'),
('Charlie', 'Davis', 'charlie.d@email.com', '555-1003', '1995-11-30', 'Male', '789 Pine Rd', '2023-11-20', 'Inactive');

-- Insert Subscriptions
INSERT INTO subscriptions (member_id, plan_id, start_date, end_date, payment_status, amount_paid) VALUES
(1, 2, '2024-01-05', '2024-04-05', 'Paid', 129.99),
(2, 3, '2024-02-10', '2025-02-10', 'Paid', 499.99),
(3, 1, '2023-11-20', '2023-12-20', 'Paid', 49.99);

-- Insert Equipment
INSERT INTO equipment (equipment_name, category, purchase_date, maintenance_date, status, quantity) VALUES
('Treadmill X100', 'Cardio', '2023-01-10', '2024-01-10', 'Available', 5),
('Bench Press Set', 'Strength', '2023-02-15', '2023-08-15', 'Available', 3),
('Rowing Machine', 'Cardio', '2023-04-20', '2023-10-20', 'Under Maintenance', 2);

-- Insert Attendance
INSERT INTO attendance (member_id, check_in, check_out) VALUES
(1, '2024-03-01 08:00:00', '2024-03-01 09:30:00'),
(2, '2024-03-01 17:00:00', '2024-03-01 18:45:00'),
(1, '2024-03-03 08:15:00', '2024-03-03 09:40:00');

-- Insert Workout Schedules
INSERT INTO workout_schedules (member_id, trainer_id, day_of_week, start_time, end_time, workout_type) VALUES
(1, 1, 'Monday', '08:00:00', '09:00:00', 'Strength Training'),
(2, 3, 'Wednesday', '17:30:00', '18:30:00', 'HIIT Session');
