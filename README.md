# GUVI Internship – Full-Stack Auth App

A complete **Register → Login → Profile** authentication system built with the exact tech stack required by the GUVI internship problem statement.

---

## Tech Stack

| Layer      | Technology |
|------------|-----------|
| Frontend   | HTML5, Bootstrap 5, CSS3, jQuery 3.7 |
| Backend    | PHP 8.1+ |
| Auth DB    | **MySQL** (registration data, prepared statements) |
| Profile DB | **MongoDB** (profile details, upsert) |
| Sessions   | **Redis** (backend token store) + **localStorage** (client-side) |

---

## Folder Structure

```
guvi-internship/
├── assets/              # SVG icons / images
├── css/
│   └── style.css        # All custom styles (no inline CSS)
├── js/
│   ├── register.js      # jQuery AJAX – registration
│   ├── login.js         # jQuery AJAX – login / session
│   └── profile.js       # jQuery AJAX – profile CRUD
├── php/
│   ├── config.php       # DB connections + helpers
│   ├── register.php     # POST /php/register.php
│   ├── login.php        # POST|DELETE /php/login.php
│   └── profile.php      # GET|POST /php/profile.php
├── index.html           # Landing page
├── login.html           # Login page
├── register.html        # Registration page
├── profile.html         # Profile page (auth-guarded)
├── schema.sql           # MySQL DDL
├── composer.json        # PHP dependencies (MongoDB driver)
├── Procfile             # Heroku deployment
├── .htaccess            # Apache config
└── .env.example         # Environment variable template
```

---

## Requirements Checklist

- [x] **Separate files** – HTML, JS, CSS, PHP are each in their own files. No code co-exists.
- [x] **jQuery** – Used for all DOM manipulation.
- [x] **jQuery AJAX only** – Zero HTML `<form>` submissions. All requests via `$.ajax()`.
- [x] **Bootstrap 5** – All forms use Bootstrap grid and utility classes.
- [x] **MySQL** – Stores user registration data (username, email, password_hash).
- [x] **MongoDB** – Stores user profile details (full_name, dob, age, gender, contact, city, bio).
- [x] **Prepared Statements** – Every MySQL query uses `$stmt->prepare()` + `bind_param()`.
- [x] **No PHP Sessions** – Sessions managed entirely via `localStorage` (client) + Redis (server).
- [x] **Redis** – Session tokens stored with TTL, refreshed on each valid request.
- [x] **Max 2 fonts** – Inter + Poppins only.
- [x] **SVG only** – All icons/images are inline SVG.

---

## Local Setup

### Prerequisites
- PHP 8.1+
- MySQL 8+
- MongoDB 6+
- Redis 7+
- Composer

### 1. Clone & install dependencies
```bash
git clone <your-repo-url>
cd guvi-internship
composer install
```

### 2. Configure environment
```bash
cp .env.example .env
# Edit .env with your DB credentials
```

### 3. Create MySQL database & table
```bash
mysql -u root -p < schema.sql
```

### 4. Start services
```bash
# MySQL & MongoDB should be running
redis-server          # start Redis
php -S localhost:8000 # built-in server for development
```

### 5. Visit
```
http://localhost:8000
```

---

## Heroku Deployment

```bash
# Login
heroku login

# Create app
heroku create your-app-name

# Add buildpacks
heroku buildpacks:set heroku/php

# Add add-ons
heroku addons:create jawsdb:kitefin       # MySQL
heroku addons:create mongolab:sandbox      # MongoDB
heroku addons:create heroku-redis:mini     # Redis

# Set config vars (from add-on dashboard URLs)
heroku config:set MYSQL_HOST=... MYSQL_USER=... MYSQL_PASS=... MYSQL_DB=...
heroku config:set MONGO_URI=mongodb+srv://...
heroku config:set REDIS_HOST=... REDIS_PORT=... REDIS_PASS=...

# Deploy
git push heroku main

# Run schema
heroku run "mysql -h $MYSQL_HOST -u $MYSQL_USER -p$MYSQL_PASS $MYSQL_DB < schema.sql"
```

---

## API Reference

### `POST /php/register.php`
**Body:** `{ username, email, password }`  
**Returns:** `{ success, message }`

### `POST /php/login.php`
**Body:** `{ email, password }`  
**Returns:** `{ success, token, user_id, username, email }`

### `DELETE /php/login.php`
**Headers:** `X-Auth-Token`, `X-User-Id`  
**Returns:** `{ success, message }` – destroys Redis session

### `GET /php/profile.php`
**Headers:** `X-Auth-Token`, `X-User-Id`  
**Returns:** `{ success, account, profile }`

### `POST /php/profile.php`
**Headers:** `X-Auth-Token`, `X-User-Id`  
**Body:** `{ full_name, dob, gender, contact, city, bio }`  
**Returns:** `{ success, message, profile }`

---

## Security Notes

- Passwords hashed with `password_hash(…, PASSWORD_BCRYPT, ['cost' => 12])`.
- All MySQL queries use **prepared statements** — no raw SQL.
- Session tokens are 64-char cryptographically random hex strings.
- Redis keys expire after 24 hours (refreshed on activity).
- No sensitive data stored in `localStorage` beyond the opaque token.
