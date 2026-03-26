# 🏥 MediCare Pro — Hospital Management System

A complete, modern hospital management website built with HTML, CSS, JavaScript (frontend), PHP (backend), and MySQL (database).

---

## 📁 Project Structure

```
hospital/
├── index.html              ← Homepage (Hero, Services, Doctors, Appointment)
├── doctors.html            ← Full doctors listing with search
├── services.html           ← All medical services/departments
├── appointment.html        ← Full appointment booking page
├── contact.html            ← Contact form + info
├── database.sql            ← MySQL database setup script
│
├── assets/
│   ├── css/
│   │   └── style.css       ← Complete stylesheet (responsive + animations)
│   └── js/
│       └── main.js         ← All JavaScript (nav, animations, chatbot, forms)
│
├── php/
│   ├── config.php          ← Database connection (edit credentials here)
│   ├── book_appointment.php← Saves appointments to MySQL
│   ├── delete_appointment.php← Admin: delete appointments
│   └── contact.php         ← Saves contact form messages
│
└── admin/
    └── dashboard.php       ← Admin dashboard (view/delete appointments)
```

---

## ⚙️ How to Run Locally with XAMPP

### Step 1: Install XAMPP
Download from https://www.apachefriends.org/ and install it.

### Step 2: Copy Project Files
1. Open XAMPP installation folder (usually `C:\xampp` on Windows or `/opt/lampp` on Linux/Mac)
2. Navigate to `htdocs/` folder
3. Copy the entire `hospital/` folder into `htdocs/`
   - Result: `C:\xampp\htdocs\hospital\`

### Step 3: Start XAMPP Services
1. Open XAMPP Control Panel
2. Click **Start** next to **Apache** (web server)
3. Click **Start** next to **MySQL** (database)
4. Both should show green/running status

### Step 4: Set Up the Database
1. Open your browser and go to: **http://localhost/phpmyadmin**
2. Click the **"SQL"** tab at the top
3. Open the `hospital/database.sql` file in a text editor
4. Copy all the SQL content and paste it into phpMyAdmin's SQL box
5. Click **"Go"** to run it
6. You should see: `"Database setup complete!"`
7. The `hospital_db` database with sample data will be created

**Alternative method**: 
- In phpMyAdmin, click **Import** tab
- Choose the `database.sql` file
- Click Go

### Step 5: Configure Database Connection
Open `hospital/php/config.php` and verify settings:
```php
define('DB_HOST', 'localhost');  // Usually 'localhost' for XAMPP
define('DB_USER', 'root');       // Default XAMPP MySQL username
define('DB_PASS', '');           // Leave empty for default XAMPP setup
define('DB_NAME', 'hospital_db');// Must match what you created in Step 4
```

### Step 6: Open the Website
- **Homepage**: http://localhost/hospital/
- **Doctors Page**: http://localhost/hospital/doctors.html
- **Book Appointment**: http://localhost/hospital/appointment.html
- **Admin Dashboard**: http://localhost/hospital/admin/dashboard.php

---

## ✨ Features

### Frontend
- ✅ Modern responsive design (mobile-friendly)
- ✅ Smooth scroll reveal animations
- ✅ Animated stat counters
- ✅ Live doctor search/filter
- ✅ Appointment form with real-time validation
- ✅ Appointment confirmation message with reference number
- ✅ AI chatbot (rule-based) with quick replies
- ✅ Toast notifications
- ✅ Floating nav that changes on scroll

### Pages
- ✅ **Home** — Hero, Services overview, Featured Doctors, Why Us, Appointment form
- ✅ **Services** — All 12 departments with detailed descriptions
- ✅ **Doctors** — All 8 doctors with search, experience, ratings
- ✅ **Appointment** — Full booking form with validation
- ✅ **Contact** — Contact form + hospital info + map placeholder

### Backend (PHP + MySQL)
- ✅ Appointment booking → saves to MySQL
- ✅ Duplicate slot checking (no double-booking same doctor/time)
- ✅ Server-side input validation & sanitization
- ✅ Contact form → saves to MySQL
- ✅ Admin dashboard with:
  - Real-time stats (total, today, pending, confirmed)
  - Filter by status (pending/confirmed/cancelled)
  - Confirm / Cancel appointments
  - Delete appointments with modal confirmation
  - Serial numbers + reference numbers + full patient info

---

## 🔐 Admin Dashboard

URL: `http://localhost/hospital/admin/dashboard.php`

> **Note**: The admin dashboard currently has no login protection (for simplicity). Before deploying to production, add session-based authentication.

### To add login protection:
1. Create `admin/login.php` with a login form
2. Add `session_start(); if (!isset($_SESSION['admin'])) { header('Location: login.php'); exit(); }` at the top of `dashboard.php`
3. In `config.php` or a separate file, handle the login logic with `password_verify()`

---

## 🤖 AI Chatbot

The chatbot uses **rule-based keyword matching** (no external API needed).

It responds to keywords about:
- Appointments, booking, scheduling
- Doctors, specialists
- Emergency, urgent
- Hours, timing, schedule
- Insurance, payment, billing
- Location, address, directions
- Services, departments
- Greetings and farewells

To add more knowledge, edit the `botKnowledge` array in `assets/js/main.js`.

---

## 🎨 Design System

| Variable | Value | Use |
|----------|-------|-----|
| `--primary` | `#0a6e5e` | Main brand teal |
| `--accent` | `#f5a623` | Amber highlight |
| `--font-display` | Playfair Display | Headings |
| `--font-body` | DM Sans | Body text |

---

## 🛠️ Technologies Used

| Layer | Technology |
|-------|-----------|
| Markup | HTML5, Semantic tags |
| Styling | CSS3 (Variables, Grid, Flexbox, Animations) |
| Scripting | Vanilla JavaScript (ES6+) |
| Backend | PHP 7.4+ |
| Database | MySQL 5.7+ / MariaDB |
| Dev Server | XAMPP (Apache + MySQL) |
| Fonts | Google Fonts (Playfair Display, DM Sans) |

---

## 🚀 Deployment (Production)

1. Upload files to your web server (e.g., cPanel, DigitalOcean, AWS)
2. Create MySQL database and run `database.sql`
3. Update `php/config.php` with production DB credentials
4. Set file permissions: `chmod 644` for PHP files, `chmod 755` for directories
5. Add `.htaccess` for URL rewriting if needed
6. Enable HTTPS (SSL certificate)
7. Add admin login authentication before going live!

---

## 📞 Support

For questions, open an issue or contact the development team.

Built with ❤️ for better healthcare management.
