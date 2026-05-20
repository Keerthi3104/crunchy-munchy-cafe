# Crunchy Munchy Cafe – Restaurant Web Application

A full-featured multi-page restaurant website built with HTML5, CSS3, JavaScript, PHP, and MySQL.

## Tech Stack
- **Frontend:** HTML5, CSS3, JavaScript (ES6)
- **Backend:** PHP (server-side rendering & form handling)
- **Database:** MySQL
- **Features:** User Authentication ready, Booking System, Contact Form, Dynamic Menu Filter

## Project Structure
```
crunchy-munchy/
├── index.html          # Homepage
├── menu.html           # Dynamic menu with filter
├── reservation.html    # Table booking page
├── contact.html        # Contact form page
├── css/
│   └── style.css       # Main stylesheet (responsive)
├── js/
│   └── main.js         # Frontend JS (nav, filter, validation)
└── php/
    ├── db.php           # MySQL database connection
    ├── reservation.php  # Reservation form handler
    ├── contact.php      # Contact form handler
    └── database.sql     # DB schema + sample data
```

## Getting Started

### Prerequisites
- XAMPP / WAMP / LAMP (PHP 7.4+ and MySQL)
- Web browser

### Setup Steps

1. **Start XAMPP** and enable Apache + MySQL

2. **Copy project** to your htdocs folder:
   ```
   C:/xampp/htdocs/crunchy-munchy/
   ```

3. **Set up the database:**
   - Open phpMyAdmin → http://localhost/phpmyadmin
   - Click "Import" → choose `php/database.sql` → click Go
   - OR run: `mysql -u root -p < php/database.sql`

4. **Update DB credentials** in `php/db.php`:
   ```php
   define('DB_USER', 'root');   // your MySQL username
   define('DB_PASS', '');       // your MySQL password
   ```

5. **Open in browser:**
   ```
   http://localhost/crunchy-munchy/
   ```

## Pages
| Page              | File               | Description                        |
|-------------------|--------------------|------------------------------------|
| Home              | index.html         | Landing page with hero & features  |
| Menu              | menu.html          | Filterable menu (Starters/Mains…)  |
| Reservations      | reservation.html   | Table booking form                 |
| Contact           | contact.html       | Contact message form               |

## Features
- Fully responsive (mobile-friendly)
- Menu filter by category (JS)
- Reservation system with date/email validation
- Server-side form handling with PHP prepared statements (SQL injection safe)
- MySQL database with reservations, contact messages & menu items tables
- Mobile hamburger navigation
