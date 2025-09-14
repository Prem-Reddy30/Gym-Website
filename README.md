# EliteFit Gym Management System

A comprehensive gym management system with user registration, membership management, class booking, and payment processing.

## Features

- **User Management**: Registration, login, and profile management
- **Membership Plans**: Basic, Premium, and Elite membership tiers
- **Class Booking**: Group class scheduling and booking system
- **Personal Training**: Trainer management and session booking
- **Payment Processing**: Secure payment handling for memberships
- **Attendance Tracking**: Gym check-in/check-out system
- **Workout Logging**: Track workouts and progress
- **Nutrition Plans**: Personalized nutrition guidance
- **Equipment Management**: Track gym equipment status

## Database Setup

### Prerequisites
- MySQL/MariaDB server
- PHP 7.4 or higher
- Web server (Apache/Nginx)

### Installation Steps

1. **Create Database**
   ```bash
   # Import the database schema
   mysql -u root -p < database.sql
   ```

2. **Configure Database Connection**
   Edit `connect.php` and update the database credentials:
   ```php
   $host = 'localhost';
   $dbname = 'gymdb';
   $username = 'your_username';
   $password = 'your_password';
   ```

3. **Set Up Web Server**
   - Place all files in your web server directory
   - Ensure PHP has write permissions for session handling
   - Configure your web server to serve PHP files

4. **Test Installation**
   - Visit `index.html` in your browser
   - Try registering a new user account
   - Test the login functionality

## Database Schema

### Core Tables

- **users**: User accounts and profiles
- **membership_plans**: Available membership tiers
- **user_memberships**: User membership subscriptions
- **trainers**: Personal trainer information
- **group_classes**: Available group classes
- **class_schedules**: Class scheduling
- **class_bookings**: Class reservations
- **training_sessions**: Personal training appointments
- **payments**: Payment records
- **gym_attendance**: Check-in/check-out logs
- **workout_logs**: Workout tracking
- **nutrition_plans**: Nutrition guidance
- **equipment**: Gym equipment management

## API Endpoints

### Authentication
- `register.php` - User registration
- `login_handler.php` - User login
- `logout.php` - User logout

### User Management
- `user_dashboard.php` - Get user dashboard data
- `process_payment.php` - Handle membership payments
- `book_class.php` - Book group classes

### Data Functions (in connect.php)
- `create_user()` - Create new user account
- `authenticate_user()` - Verify user credentials
- `get_user_by_id()` - Get user information
- `get_membership_plans()` - Get available plans
- `create_membership()` - Create user membership
- `record_payment()` - Record payment transaction
- `get_user_membership()` - Get user's active membership
- `check_in_user()` - Record gym check-in
- `check_out_user()` - Record gym check-out

## Security Features

- **Password Hashing**: All passwords are hashed using PHP's `password_hash()`
- **SQL Injection Prevention**: All user inputs are sanitized
- **Session Management**: Secure session handling
- **Input Validation**: Comprehensive form validation
- **CSRF Protection**: Session-based CSRF protection

## Usage Examples

### Register a New User
```php
require_once 'connect.php';

$result = create_user($conn, 'John Doe', 'john@example.com', 'password123', 
                     '555-0123', '1990-01-01', 'male', '123 Main St');
if ($result) {
    echo "User created successfully";
}
```

### Authenticate User
```php
$user = authenticate_user($conn, 'john@example.com', 'password123');
if ($user) {
    // User authenticated successfully
    $_SESSION['user_id'] = $user['id'];
}
```

### Create Membership
```php
$membership_created = create_membership($conn, $user_id, $plan_id);
if ($membership_created) {
    echo "Membership activated";
}
```

### Record Payment
```php
$payment_recorded = record_payment($conn, $user_id, 29.99, 'membership', 
                                  'credit_card', 'Basic membership payment');
```

## File Structure

```
new/
├── connect.php              # Database connection and utility functions
├── database.sql             # Database schema and initial data
├── register.php             # User registration handler
├── login_handler.php        # User login handler
├── logout.php               # User logout handler
├── process_payment.php      # Payment processing
├── user_dashboard.php       # User dashboard API
├── book_class.php           # Class booking handler
├── index.html               # Main homepage
├── login.html               # Login page
├── trainer.html             # Trainer information page
├── groupclass.html          # Group classes page
├── nutrition.html           # Nutrition page
├── pay29.html               # Basic membership payment page
├── pay59.html               # Premium membership payment page
├── pay99.html               # Elite membership payment page
└── README.md                # This file
```

## Customization

### Adding New Membership Plans
1. Insert new plan into `membership_plans` table
2. Update payment pages to include new plan
3. Modify `process_payment.php` if needed

### Adding New Class Types
1. Insert class into `group_classes` table
2. Add schedule entries to `class_schedules` table
3. Update class booking interface

### Customizing User Fields
1. Modify `users` table structure
2. Update registration form
3. Modify `create_user()` function

## Troubleshooting

### Common Issues

1. **Database Connection Failed**
   - Check database credentials in `connect.php`
   - Ensure MySQL service is running
   - Verify database exists

2. **Registration Not Working**
   - Check PHP error logs
   - Verify database table structure
   - Ensure proper file permissions

3. **Session Issues**
   - Check PHP session configuration
   - Verify session directory permissions
   - Ensure cookies are enabled

### Error Logging
Enable PHP error logging by adding to your PHP configuration:
```php
error_reporting(E_ALL);
ini_set('display_errors', 1);
ini_set('log_errors', 1);
ini_set('error_log', '/path/to/error.log');
```

## Support

For technical support or questions about the database implementation, please refer to the code comments or create an issue in the project repository.

## License

This project is provided as-is for educational and development purposes. 

---

## Running the Static Site Locally

1. **Install Node.js** (if not already installed):
   - Download from https://nodejs.org/

2. **Install dependencies:**
   ```sh
   npm install
   ```

3. **Start the local server:**
   ```sh
   npm start
   ```
   This will serve the site at http://localhost:3000

4. **(Optional) One-step setup and run:**
   ```sh
   npm run setup
   ```
   This will install dependencies and start the server in one command.

---

The site is now fully static and does not require PHP or XAMPP. All pages are served as HTML only. 