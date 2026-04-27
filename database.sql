# 💸 Expense Tracker — DBMS Project

A simple full-stack expense tracker web application built with HTML/CSS/JS, Node.js + Express, and MySQL.

---

## 📁 Project Structure

```
expense-tracker/
│
├── backend/
│   ├── server.js        ← Express server + all REST APIs
│   ├── db.js            ← MySQL connection setup
│   └── package.json     ← Node.js dependencies
│
├── frontend/
│   ├── index.html       ← Login / Register page
│   └── dashboard.html   ← Dashboard (add, view, edit, delete expenses)
│
├── database.sql         ← MySQL schema (Users + Expenses tables)
└── README.md            ← This file
```

---

## 🗃️ Database Design

### Users Table
| Column     | Type         | Constraint       |
|------------|--------------|------------------|
| user_id    | INT          | PRIMARY KEY, AUTO |
| name       | VARCHAR(100) | NOT NULL         |
| email      | VARCHAR(150) | NOT NULL, UNIQUE |
| password   | VARCHAR(255) | NOT NULL         |
| created_at | TIMESTAMP    | DEFAULT NOW()    |

### Expenses Table
| Column      | Type           | Constraint                     |
|-------------|----------------|--------------------------------|
| expense_id  | INT            | PRIMARY KEY, AUTO              |
| user_id     | INT            | NOT NULL, FK → Users.user_id   |
| amount      | DECIMAL(10,2)  | NOT NULL                       |
| category    | VARCHAR(100)   | NOT NULL                       |
| description | TEXT           | Optional                       |
| date        | DATE           | NOT NULL                       |
| created_at  | TIMESTAMP      | DEFAULT NOW()                  |

**Foreign Key:** `Expenses.user_id → Users.user_id` (CASCADE DELETE)

---

## 🌐 REST API Endpoints

| Method | Endpoint               | Description                       | Auth Required |
|--------|------------------------|-----------------------------------|---------------|
| POST   | /register              | Register a new user               | No            |
| POST   | /login                 | Login and get session token       | No            |
| POST   | /logout                | Invalidate session                | Yes           |
| POST   | /add-expense           | Add a new expense                 | Yes           |
| GET    | /expenses              | Get all expenses of logged-in user| Yes           |
| PUT    | /update-expense/:id    | Update an expense by ID           | Yes           |
| DELETE | /delete-expense/:id    | Delete an expense by ID           | Yes           |

**Authentication:** Pass the session token in the request header:
```
x-session-token: <your-token>
```

---

## 🚀 How to Run the Project

### Prerequisites
Make sure the following are installed on your machine:
- [Node.js](https://nodejs.org/) (v16 or higher)
- [MySQL](https://dev.mysql.com/downloads/) (v8 or higher)
- A browser (Chrome/Firefox)

---

### Step 1: Set Up the Database

1. Open MySQL in your terminal:
   ```bash
   mysql -u root -p
   ```

2. Run the SQL setup file:
   ```sql
   source /path/to/expense-tracker/database.sql;
   ```
   Or copy-paste the contents of `database.sql` into MySQL Workbench / phpMyAdmin.

3. Verify tables were created:
   ```sql
   USE expense_tracker;
   SHOW TABLES;
   -- Should show: Users, Expenses
   ```

---

### Step 2: Configure the Backend

Open `backend/db.js` and update the MySQL credentials to match your setup:

```js
const db = mysql.createConnection({
  host:     "localhost",
  user:     "root",        // ← your MySQL username
  password: "yourpassword", // ← your MySQL password
  database: "expense_tracker",
});
```

---

### Step 3: Install Backend Dependencies

```bash
cd expense-tracker/backend
npm install
```

This installs:
- `express` — web framework
- `mysql2` — MySQL driver
- `cors` — allow frontend to call backend

---

### Step 4: Start the Backend Server

```bash
node server.js
```

You should see:
```
✅ Connected to MySQL database: expense_tracker
🚀 Expense Tracker backend running at http://localhost:3000
```

Leave this terminal open.

---

### Step 5: Open the Frontend

Simply open the frontend files in your browser:

**Option A — Direct file open:**
- Double-click `frontend/index.html`

**Option B — Using VS Code Live Server extension:**
- Right-click `index.html` → "Open with Live Server"

**Option C — Simple HTTP server (Python):**
```bash
cd expense-tracker/frontend
python3 -m http.server 8080
# Then open: http://localhost:8080
```

---

### Step 6: Use the App

1. Go to `index.html` — Register a new account
2. Login with your email and password
3. You'll be redirected to the Dashboard
4. Add, view, edit, or delete expenses

---

## ⚠️ Common Issues

| Problem | Solution |
|---|---|
| `ER_ACCESS_DENIED_ERROR` | Wrong MySQL username/password in db.js |
| `ECONNREFUSED` | MySQL server is not running — start it first |
| `Cannot reach server` | Backend is not running — run `node server.js` |
| CORS error in browser | Make sure backend has `cors` enabled (it does by default) |
| Page stays on login | Check localStorage — open DevTools → Application → Local Storage |

---

## 📝 Notes for DBMS Project

- **No JWT**: Authentication uses a simple in-memory session token (beginner-friendly)
- **No password hashing**: Passwords stored in plain text for simplicity (in production, use bcrypt)
- **Foreign key**: Expenses are linked to Users — deleting a user removes all their expenses (CASCADE)
- **All APIs are RESTful**: GET = read, POST = create, PUT = update, DELETE = remove
