CREATE TABLE IF NOT EXISTS meta (key TEXT PRIMARY KEY, value TEXT NOT NULL);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS doctors (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, dept TEXT NOT NULL, fee INTEGER NOT NULL CHECK(fee>=0), active INTEGER NOT NULL DEFAULT 1);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS patients (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, age INTEGER NOT NULL CHECK(age BETWEEN 1 AND 120), gender TEXT NOT NULL, email TEXT NOT NULL UNIQUE, assigned_doctor INTEGER REFERENCES doctors(id), created_at TEXT NOT NULL);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS users (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, email TEXT NOT NULL UNIQUE COLLATE NOCASE, salt TEXT NOT NULL, password_hash TEXT NOT NULL, role TEXT NOT NULL CHECK(role IN ('admin','doctor','patient')), doctor_id INTEGER REFERENCES doctors(id), patient_id INTEGER REFERENCES patients(id), created_at TEXT NOT NULL);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS sessions (token_hash TEXT PRIMARY KEY, user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE, expires INTEGER NOT NULL);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS appointments (id INTEGER PRIMARY KEY AUTOINCREMENT, patient_id INTEGER NOT NULL REFERENCES patients(id), doctor_id INTEGER NOT NULL REFERENCES doctors(id), date TEXT NOT NULL, time TEXT NOT NULL, reason TEXT NOT NULL, status TEXT NOT NULL CHECK(status IN ('Scheduled','Checked in','Completed','No-show','Cancelled')), reminder INTEGER NOT NULL DEFAULT 0, booked_on TEXT NOT NULL, fee INTEGER NOT NULL CHECK(fee>=0), created_at TEXT NOT NULL);
--> statement-breakpoint
CREATE UNIQUE INDEX IF NOT EXISTS active_doctor_slot ON appointments(doctor_id,date,time) WHERE status <> 'Cancelled';
--> statement-breakpoint
CREATE UNIQUE INDEX IF NOT EXISTS active_patient_slot ON appointments(patient_id,date,time) WHERE status <> 'Cancelled';
--> statement-breakpoint
CREATE INDEX IF NOT EXISTS appointments_day ON appointments(date,status);
--> statement-breakpoint
CREATE INDEX IF NOT EXISTS appointments_patient ON appointments(patient_id,date);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS visit_notes (id INTEGER PRIMARY KEY AUTOINCREMENT, patient_id INTEGER NOT NULL REFERENCES patients(id), doctor_id INTEGER NOT NULL REFERENCES doctors(id), note TEXT NOT NULL, created_at TEXT NOT NULL);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS audit (id INTEGER PRIMARY KEY AUTOINCREMENT, actor INTEGER REFERENCES users(id), action TEXT NOT NULL, detail TEXT NOT NULL, created_at TEXT NOT NULL);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS contact (id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER NOT NULL REFERENCES users(id), subject TEXT NOT NULL, message TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'Open', created_at TEXT NOT NULL);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS password_resets (id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE, status TEXT NOT NULL CHECK(status IN ('Pending','Issued','Used','Expired')), code_hash TEXT, expires INTEGER, requested_at TEXT NOT NULL, issued_at TEXT);
--> statement-breakpoint
CREATE UNIQUE INDEX IF NOT EXISTS open_password_reset ON password_resets(user_id) WHERE status IN ('Pending','Issued');
