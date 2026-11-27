# Sweety — Blood Glucose Tracker

Sweety is a full-stack application for recording personal blood glucose readings and viewing daily and monthly summaries. The interface uses React and Vite; the API uses Node.js, Express, and PostgreSQL.

## Features

- Email/password signup and login (bcrypt password hashing and JWT authentication)
- User-scoped glucose reading create, list, update, and delete operations
- Four daily time slots: morning fasting, after breakfast, after lunch, and after dinner
- Validation for glucose values (40–600 mg/dL), future dates, and duplicate time slots
- Daily, month-to-date, and monthly reporting with highest, lowest, and average readings
- PostgreSQL seed script with a demo user and sample readings

## Technology

React 18 · Vite · Node.js · Express · PostgreSQL · bcrypt · JSON Web Tokens

## Project source archive

The cleaned full source tree is included as [`Sweety-source.tar.gz`](./Sweety-source.tar.gz). It contains the `client/`, `server/`, and `database/` directories, frontend and backend source, tests, the demo seed script, and `.env.example` files. Extract the archive before following the setup steps below. Dependencies, build output, and the real local `.env` file are excluded.

## Requirements

- Node.js 18 or newer and npm
- PostgreSQL

## 1. Set up the database

Create a PostgreSQL database named `sweety_db`. Then, from the extracted `Sweety` project folder, run:

```powershell
psql -U postgres -d sweety_db -f .\database\schema.sql
```

Alternatively, open `database/schema.sql` in pgAdmin's Query Tool while connected to `sweety_db` and execute it. The schema uses `CREATE TABLE IF NOT EXISTS`; it does not drop or recreate existing tables.

## 2. Configure the environment

In PowerShell, from the extracted project root:

```powershell
Copy-Item .\server\.env.example .\server\.env
Copy-Item .\client\.env.example .\client\.env
```

Update `server/.env` with your PostgreSQL `DATABASE_URL`, a unique `JWT_SECRET` (at least 32 bytes), and a private `DEMO_USER_PASSWORD` before running the seed script.

Server environment variables: `NODE_ENV`, `PORT`, `CLIENT_URL`, `APP_TIME_ZONE`, `JWT_SECRET`, `DATABASE_URL`, `DB_SSL`, `DEMO_USER_NAME`, `DEMO_USER_EMAIL`, and `DEMO_USER_PASSWORD`.

Client environment variables: `VITE_API_URL` and `VITE_APP_TIME_ZONE`. Leave `VITE_API_URL` blank for the local Vite proxy to `http://localhost:5000`.

Never commit real `.env` files, database passwords, JWT secrets, or demo passwords.

## 3. Install and run the backend

Open a terminal at the extracted project root:

```powershell
cd .\server
npm install
npm run dev
```

The API listens at `http://localhost:5000`. Health check: `http://localhost:5000/api/health`.

For a production-style start, use `npm start` from `server/`.

## 4. Install and run the frontend

Open a second terminal at the extracted project root:

```powershell
cd .\client
npm install
npm run dev
```

Open [http://localhost:5173](http://localhost:5173).

## 5. Create demo data

Set `DEMO_USER_PASSWORD` in `server/.env`, then run:

```powershell
cd .\server
npm run seed
```

The seed script creates the demo account if it does not already exist and inserts four sample readings. Re-running it is designed not to duplicate the seeded readings.

## 6. Run tests and build the client

Backend tests use the PostgreSQL database configured in `server/.env`:

```powershell
cd .\server
npm test
```

Build the frontend:

```powershell
cd .\client
npm run build
```

Tests and build instructions are documented here; they have not been independently run in this GitHub upload environment.

## Application screenshots

The supplied screenshots were captured from the locally running application and are included below.

![Sweety application screenshots — signup, login, dashboard, readings, and reports](./docs/evidence/sweety-screenshots.jpg)

## Notes

### Assumptions

- An authenticated user can access and modify only their own readings; the user ID is taken from the verified JWT.
- Calendar-day boundaries use the configured IANA time zone (`APP_TIME_ZONE`, default `Asia/Kolkata`).
- Each user may record one reading in each of four supported time slots per day.
- Glucose values are accepted as whole numbers between 40 and 600 mg/dL.
- The demo account and sample readings are synthetic evaluation data, not medical advice.

### Improvements with more time

- Add frontend component tests, end-to-end tests, accessibility checks, and continuous integration.
- Use secure, HttpOnly, SameSite cookies with CSRF protection instead of browser local-storage tokens.
- Add password reset, email verification, request rate limiting, and stronger session management.
- Add database migration tooling, monitoring, backups, and exportable reports.
- Add a short end-to-end walkthrough using the seeded demo account.

## Security note

The uploaded development archive contained a local `server/.env` file. It is excluded from the repository. Rotate any database password or JWT secret that was present in that uploaded file before reusing those credentials.
