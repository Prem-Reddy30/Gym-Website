-- Sample Data for EliteFit Gym Database
-- This file contains sample data to populate the database for testing

USE gymdb;

-- Insert sample trainers
INSERT INTO users (full_name, email, password, phone, date_of_birth, gender, address) VALUES
('Sarah Johnson', 'sarah.johnson@elitefit.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '555-0101', '1985-03-15', 'female', '456 Trainer Ave, Wellness City, USA'),
('Mike Rodriguez', 'mike.rodriguez@elitefit.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '555-0102', '1988-07-22', 'male', '789 Fitness St, Wellness City, USA'),
('Emma Wilson', 'emma.wilson@elitefit.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '555-0103', '1990-11-08', 'female', '321 Health Blvd, Wellness City, USA'),
('David Chen', 'david.chen@elitefit.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '555-0104', '1987-05-12', 'male', '654 Strength Rd, Wellness City, USA');

-- Insert trainer profiles
INSERT INTO trainers (user_id, specialization, experience_years, certifications, bio, hourly_rate) VALUES
((SELECT id FROM users WHERE email = 'sarah.johnson@elitefit.com'), 'Yoga & Pilates', 8, 'RYT-500, Pilates Certified Instructor', 'Sarah specializes in yoga and Pilates with over 8 years of experience helping clients improve flexibility and core strength.', 75.00),
((SELECT id FROM users WHERE email = 'mike.rodriguez@elitefit.com'), 'Strength Training', 10, 'NASM Certified Personal Trainer, CSCS', 'Mike is a certified strength and conditioning specialist with expertise in powerlifting and functional training.', 85.00),
((SELECT id FROM users WHERE email = 'emma.wilson@elitefit.com'), 'Cardio & HIIT', 6, 'ACE Certified Personal Trainer, Spinning Instructor', 'Emma is passionate about high-intensity workouts and helping clients achieve their cardio fitness goals.', 70.00),
((SELECT id FROM users WHERE email = 'david.chen@elitefit.com'), 'Nutrition & Wellness', 12, 'Precision Nutrition Coach, NASM Certified', 'David combines fitness training with nutrition coaching to provide comprehensive wellness solutions.', 90.00);

-- Insert group classes
INSERT INTO group_classes (name, description, trainer_id, max_capacity, duration_minutes, difficulty_level, category) VALUES
('Power Yoga', 'Dynamic yoga flow combining strength and flexibility', (SELECT id FROM trainers WHERE user_id = (SELECT id FROM users WHERE email = 'sarah.johnson@elitefit.com')), 25, 60, 'intermediate', 'Yoga'),
('HIIT Cardio', 'High-intensity interval training for maximum calorie burn', (SELECT id FROM trainers WHERE user_id = (SELECT id FROM users WHERE email = 'emma.wilson@elitefit.com')), 20, 45, 'advanced', 'Cardio'),
('Strength & Conditioning', 'Full-body strength training with functional movements', (SELECT id FROM trainers WHERE user_id = (SELECT id FROM users WHERE email = 'mike.rodriguez@elitefit.com')), 18, 60, 'intermediate', 'Strength'),
('Pilates Core', 'Core-focused Pilates for stability and posture', (SELECT id FROM trainers WHERE user_id = (SELECT id FROM users WHERE email = 'sarah.johnson@elitefit.com')), 20, 45, 'beginner', 'Pilates'),
('Spinning', 'Indoor cycling for cardiovascular fitness', (SELECT id FROM trainers WHERE user_id = (SELECT id FROM users WHERE email = 'emma.wilson@elitefit.com')), 30, 45, 'intermediate', 'Cardio'),
('Nutrition Workshop', 'Weekly nutrition education and meal planning', (SELECT id FROM trainers WHERE user_id = (SELECT id FROM users WHERE email = 'david.chen@elitefit.com')), 15, 90, 'beginner', 'Wellness');

-- Insert class schedules
INSERT INTO class_schedules (class_id, day_of_week, start_time, end_time, room) VALUES
((SELECT id FROM group_classes WHERE name = 'Power Yoga'), 'monday', '07:00:00', '08:00:00', 'Studio A'),
((SELECT id FROM group_classes WHERE name = 'Power Yoga'), 'wednesday', '07:00:00', '08:00:00', 'Studio A'),
((SELECT id FROM group_classes WHERE name = 'Power Yoga'), 'friday', '07:00:00', '08:00:00', 'Studio A'),
((SELECT id FROM group_classes WHERE name = 'HIIT Cardio'), 'tuesday', '18:00:00', '18:45:00', 'Studio B'),
((SELECT id FROM group_classes WHERE name = 'HIIT Cardio'), 'thursday', '18:00:00', '18:45:00', 'Studio B'),
((SELECT id FROM group_classes WHERE name = 'Strength & Conditioning'), 'monday', '18:00:00', '19:00:00', 'Weight Room'),
((SELECT id FROM group_classes WHERE name = 'Strength & Conditioning'), 'wednesday', '18:00:00', '19:00:00', 'Weight Room'),
((SELECT id FROM group_classes WHERE name = 'Pilates Core'), 'tuesday', '09:00:00', '09:45:00', 'Studio A'),
((SELECT id FROM group_classes WHERE name = 'Pilates Core'), 'thursday', '09:00:00', '09:45:00', 'Studio A'),
((SELECT id FROM group_classes WHERE name = 'Spinning'), 'monday', '06:00:00', '06:45:00', 'Spinning Studio'),
((SELECT id FROM group_classes WHERE name = 'Spinning'), 'wednesday', '06:00:00', '06:45:00', 'Spinning Studio'),
((SELECT id FROM group_classes WHERE name = 'Spinning'), 'saturday', '08:00:00', '08:45:00', 'Spinning Studio'),
((SELECT id FROM group_classes WHERE name = 'Nutrition Workshop'), 'saturday', '10:00:00', '11:30:00', 'Conference Room');

-- Insert sample equipment
INSERT INTO equipment (name, description, category, condition_status, location, purchase_date, last_maintenance) VALUES
('Treadmill Pro 2000', 'Commercial grade treadmill with incline', 'Cardio', 'excellent', 'Cardio Area', '2023-01-15', '2024-01-15'),
('Elliptical Trainer', 'Low-impact cardio machine', 'Cardio', 'good', 'Cardio Area', '2023-02-10', '2024-02-10'),
('Bench Press Station', 'Adjustable bench with barbell rack', 'Strength', 'excellent', 'Weight Room', '2023-03-05', '2024-03-05'),
('Squat Rack', 'Power rack for squats and deadlifts', 'Strength', 'good', 'Weight Room', '2023-03-05', '2024-03-05'),
('Dumbbell Set', '5-100lb adjustable dumbbells', 'Strength', 'excellent', 'Weight Room', '2023-01-20', '2024-01-20'),
('Yoga Mats', 'Premium non-slip yoga mats', 'Accessories', 'good', 'Studio A', '2023-04-01', '2024-04-01'),
('Resistance Bands', 'Various resistance levels', 'Accessories', 'excellent', 'Studio B', '2023-04-01', '2024-04-01'),
('Spinning Bikes', 'Professional indoor cycling bikes', 'Cardio', 'excellent', 'Spinning Studio', '2023-02-15', '2024-02-15');

-- Insert sample users (for testing)
INSERT INTO users (full_name, email, password, phone, date_of_birth, gender, address) VALUES
('John Smith', 'john.smith@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '555-0201', '1992-08-14', 'male', '123 Main St, Wellness City, USA'),
('Lisa Davis', 'lisa.davis@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '555-0202', '1989-12-03', 'female', '456 Oak Ave, Wellness City, USA'),
('Robert Wilson', 'robert.wilson@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '555-0203', '1985-06-21', 'male', '789 Pine St, Wellness City, USA');

-- Insert sample memberships
INSERT INTO user_memberships (user_id, plan_id, start_date, end_date, status) VALUES
((SELECT id FROM users WHERE email = 'john.smith@example.com'), 1, '2024-01-01', '2024-02-01', 'active'),
((SELECT id FROM users WHERE email = 'lisa.davis@example.com'), 2, '2024-01-15', '2024-02-15', 'active'),
((SELECT id FROM users WHERE email = 'robert.wilson@example.com'), 3, '2024-01-10', '2024-02-10', 'active');

-- Insert sample payments
INSERT INTO payments (user_id, amount, payment_type, payment_method, status, description) VALUES
((SELECT id FROM users WHERE email = 'john.smith@example.com'), 29.00, 'membership', 'credit_card', 'completed', 'Basic membership payment'),
((SELECT id FROM users WHERE email = 'lisa.davis@example.com'), 59.00, 'membership', 'credit_card', 'completed', 'Premium membership payment'),
((SELECT id FROM users WHERE email = 'robert.wilson@example.com'), 99.00, 'membership', 'credit_card', 'completed', 'Elite membership payment');

-- Insert sample gym attendance
INSERT INTO gym_attendance (user_id, check_in_time, check_out_time) VALUES
((SELECT id FROM users WHERE email = 'john.smith@example.com'), '2024-01-20 08:00:00', '2024-01-20 09:30:00'),
((SELECT id FROM users WHERE email = 'john.smith@example.com'), '2024-01-22 17:00:00', '2024-01-22 18:15:00'),
((SELECT id FROM users WHERE email = 'lisa.davis@example.com'), '2024-01-21 07:00:00', '2024-01-21 08:00:00'),
((SELECT id FROM users WHERE email = 'lisa.davis@example.com'), '2024-01-23 18:00:00', '2024-01-23 19:00:00'),
((SELECT id FROM users WHERE email = 'robert.wilson@example.com'), '2024-01-20 06:00:00', '2024-01-20 07:30:00'),
((SELECT id FROM users WHERE email = 'robert.wilson@example.com'), '2024-01-24 17:30:00', '2024-01-24 19:00:00');

-- Insert sample workout logs
INSERT INTO workout_logs (user_id, workout_date, duration_minutes, calories_burned, notes) VALUES
((SELECT id FROM users WHERE email = 'john.smith@example.com'), '2024-01-20', 90, 450, 'Cardio and strength training'),
((SELECT id FROM users WHERE email = 'john.smith@example.com'), '2024-01-22', 75, 380, 'Upper body focus'),
((SELECT id FROM users WHERE email = 'lisa.davis@example.com'), '2024-01-21', 60, 320, 'Yoga class'),
((SELECT id FROM users WHERE email = 'lisa.davis@example.com'), '2024-01-23', 60, 350, 'HIIT workout'),
((SELECT id FROM users WHERE email = 'robert.wilson@example.com'), '2024-01-20', 90, 500, 'Full body workout'),
((SELECT id FROM users WHERE email = 'robert.wilson@example.com'), '2024-01-24', 90, 480, 'Strength training');

-- Insert sample class bookings
INSERT INTO class_bookings (user_id, class_schedule_id, booking_date, status) VALUES
((SELECT id FROM users WHERE email = 'lisa.davis@example.com'), 
 (SELECT cs.id FROM class_schedules cs JOIN group_classes gc ON cs.class_id = gc.id WHERE gc.name = 'Power Yoga' AND cs.day_of_week = 'monday'), 
 '2024-01-22', 'confirmed'),
((SELECT id FROM users WHERE email = 'robert.wilson@example.com'), 
 (SELECT cs.id FROM class_schedules cs JOIN group_classes gc ON cs.class_id = gc.id WHERE gc.name = 'Strength & Conditioning' AND cs.day_of_week = 'monday'), 
 '2024-01-22', 'confirmed'),
((SELECT id FROM users WHERE users.email = 'john.smith@example.com'), 
 (SELECT cs.id FROM class_schedules cs JOIN group_classes gc ON cs.class_id = gc.id WHERE gc.name = 'HIIT Cardio' AND cs.day_of_week = 'tuesday'), 
 '2024-01-23', 'confirmed');

-- Insert sample training sessions
INSERT INTO training_sessions (user_id, trainer_id, session_date, start_time, end_time, status, notes) VALUES
((SELECT id FROM users WHERE email = 'robert.wilson@example.com'), 
 (SELECT id FROM trainers WHERE user_id = (SELECT id FROM users WHERE email = 'mike.rodriguez@elitefit.com')), 
 '2024-01-25', '10:00:00', '11:00:00', 'scheduled', 'Strength training session'),
((SELECT id FROM users WHERE email = 'lisa.davis@example.com'), 
 (SELECT id FROM trainers WHERE user_id = (SELECT id FROM users WHERE email = 'sarah.johnson@elitefit.com')), 
 '2024-01-26', '14:00:00', '15:00:00', 'scheduled', 'Yoga and flexibility training'),
((SELECT id FROM users WHERE email = 'john.smith@example.com'), 
 (SELECT id FROM trainers WHERE user_id = (SELECT id FROM users WHERE email = 'david.chen@elitefit.com')), 
 '2024-01-27', '16:00:00', '17:00:00', 'scheduled', 'Nutrition consultation and workout planning');

-- Insert sample nutrition plans
INSERT INTO nutrition_plans (user_id, title, description, daily_calories, protein_grams, carbs_grams, fat_grams) VALUES
((SELECT id FROM users WHERE email = 'robert.wilson@example.com'), 'Muscle Building Plan', 'High protein diet for muscle growth', 2500, 180, 250, 80),
((SELECT id FROM users WHERE email = 'lisa.davis@example.com'), 'Weight Loss Plan', 'Balanced diet for sustainable weight loss', 1800, 120, 180, 60),
((SELECT id FROM users WHERE email = 'john.smith@example.com'), 'Maintenance Plan', 'Balanced nutrition for general fitness', 2200, 150, 220, 70);

-- Display summary of inserted data
SELECT 'Sample data insertion completed successfully!' as status;
SELECT COUNT(*) as total_users FROM users;
SELECT COUNT(*) as total_trainers FROM trainers;
SELECT COUNT(*) as total_classes FROM group_classes;
SELECT COUNT(*) as total_equipment FROM equipment; 