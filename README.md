# MedFlow AI — Hospital Operations & Intelligence

**[Public synthetic-data demo](https://medflow-ai-public-demo.orangehamster8.chatgpt.site)** — Interactive sandbox using the original operational model and fictional workflows. The private-account backend and database remain separate. Not for actual patient or clinical use.

**A full-stack, role-based hospital management system with a Python-trained operational machine-learning model, appointment forecasting and data-driven dashboards.** Rebuilt independently from the concepts in a legacy PHP/MySQL/XAMPP hospital project; no inherited PHP source, patient records, or third-party assets are included.

> Educational portfolio prototype. The application starts with no records or accounts; ML training/evaluation data are generated. Never enter actual patient data or use this system to make medical decisions. Not a production electronic health record, billing platform, diagnostic or clinical risk system.

## Screenshots and walkthrough

The operations screenshots below were captured using fictional software test fixtures. The older walkthrough shows a previous login flow; the current version requires created accounts and has no seeded users.

[Watch the captioned demo video](docs/media/medflow-demo.mp4) · [Doctor portal](docs/media/05-doctor-dashboard.jpg) · [Patient portal](docs/media/06-patient-dashboard.jpg)

![Administrator operations dashboard](docs/media/01-admin-dashboard.jpg)

![Data science dashboard and evaluation metrics](docs/media/02-data-science-lab.jpg)

![Explainable appointment no-show model](docs/media/03-model-simulator.jpg)

### Why this project is different

A typical college hospital website provides forms and CRUD operations. MedFlow AI adds a working relational data layer, enforced account boundaries, availability conflict detection, audit events, reproducible machine learning and forecast evaluation.

## Role-based workflows

| Admin | Doctor | Patient |
|---|---|---|
| Hospital KPIs and department workload | Daily consultation schedule | Personal dashboard |
| Create and edit doctor accounts; manage availability | View only assigned or consulted patients | Register and sign in |
| Search, create, edit patient records | Add fictional visit notes | Search doctors and free appointment slots |
| Book/manage appointment statuses | Check in, complete, cancel and mark past no-show | Book and cancel own scheduled visits |
| Data science lab and CSV reports | Scoped analytics and reports | View only own records and notes |
| Support inbox and audit log | Support messages | Support messages |

Appointment uniqueness is enforced by database indexes for both doctor and patient time slots. Patient registration and user accounts persist in SQLite, not browser storage. Passwords are salted, versioned PBKDF2-SHA256 hashes (600,000 iterations locally; the private Worker demonstration uses the platform cap of 100,000, not production-grade authentication); sessions are server-side and token-hashed. The local Node backend uses HttpOnly cookies; the separate private hosted demonstration uses short-lived session tokens in browser sessionStorage and a scoped request header to coexist with the hosting platform's own sign-in. Neither is a production-ready medical-data identity system. API endpoints enforce role and record ownership independently of the React UI. Password changes revoke stored sessions. No default administrator or sample accounts are installed. A random one-time setup code is printed in the local server terminal; the first administrator creates their own password. Synthetic accounts exist only in isolated test fixtures.

### Accounts and password recovery
- Admin → **Accounts & access** lists registered users, roles, email addresses, creation dates and most recent successful sign-in. **Reports & audit** retains recent sign-in and security events. Passwords and reset-code hashes never appear in the UI.
- Doctor or patient: choose the correct role on the sign-in screen → **Forgot password?** → enter registered email → request a recovery code.
- Admin: independently verify the account owner's identity, open Accounts & access → Password recovery requests → Issue code. Copy the single-use code and deliver it privately to the verified account owner. The code expires in 30 minutes; issuing a replacement invalidates the previous code.
- Account owner: choose Forgot password → I already have a code, enter code and a new password, then sign in. Existing sessions are revoked.
- Administrator forgot password: on the local server computer run `npm.cmd run recover:admin -- your-admin-email@example.com`. It prints a 30-minute recovery code; use the Admin login's reset form. Only someone with local database/server access should run this command.

This offline recovery workflow deliberately does not send email or SMS. Automatic recovery emails require a configured, verified mail service; no credentials are shipped with the project.

## Machine learning and data science

- **Appointment no-show model:** logistic regression trained in Python using NumPy and scikit-learn on 3,200 generated examples (2,400 train / 800 heldout). Features: booking lead time, previous missed visits, weekend appointment and reminder recorded. The trained parameters are exported as JSON and evaluated by the Node.js backend; no API key or live LLM is required.
- **Explainability:** signed feature contributions to log-odds and an adjustable operational prediction simulator.
- **Synthetic holdout metrics:** accuracy 71%, ROC AUC 0.760, precision 0.678, recall 0.615; threshold 0.5; confusion matrix and Brier score displayed. These are reproducible simulation metrics, not real-world evidence.
- **Demand forecasting:** weekday-average baseline over up to 28 days, 7-day forecasts and held-out historical mean absolute error; ranges are heuristic, not confidence intervals.
- **Management analytics:** database-backed appointment volume, completion/no-show, department workload, illustrative consultation revenue and scoped CSV reports.
- **Ethical limits:** no diagnosis, prescription recommendations, medical triage, or care denial. Only analyze synthetic operational data and treat scores as examples for scheduling reminders.

## Technology

| Layer | Stack |
|---|---|
| Frontend | React 18, JSX, Vite, CSS, Lucide icons, SVG charts |
| Backend | Node.js 24, REST API, Web Crypto |
| Database | SQLite (local) and Cloudflare D1 (optional deployment adapter) |
| ML | Python, NumPy, scikit-learn logistic regression |
| Auth | Server-side role checks, password hashing, local HttpOnly cookies / optional private-hosted session tokens |
| Tests | Node.js test runner and in-memory SQLite |

```mermaid
flowchart LR
    PA[Patient portal] --> UI[React frontend]
    DO[Doctor portal] --> UI
    AD[Admin portal] --> UI
    UI --> API[Node.js REST API]
    API --> AUTH[Authentication and role authorization]
    AUTH --> DB[(SQLite)]
    API --> DB
    API --> ML[No-show model and forecast]
    PY[Python synthetic training pipeline] --> Model[Exported model.json]
    Model --> ML
    API --> AUDIT[Audit and reports]
```

## Quick start — Windows

Prerequisite: **Node.js 24 LTS or newer**. No Python installation, XAMPP, MySQL server, Docker, Firebase or API keys needed to run the prebuilt application.

1. Extract the project ZIP into a new folder (or clone this repository).
2. Double-click `START-MEDFLOW.cmd`, or open an integrated terminal in that folder and run:
   ```powershell
   npm.cmd start
   ```
3. Leave the terminal open; visit **http://localhost:5178**.
4. On the first run the terminal prints a one-time **FIRST-RUN ADMIN SETUP CODE**. Keep it private.
5. Open the website, enter the administrator name, email, a password of at least 12 characters, and the setup code. Click **Create administrator**, then sign in with the credentials you chose.
6. From the admin portal, open Doctor directory → Add doctor. Set a private login email and initial password for each doctor. Doctors choose the Doctor role at login.
7. Patients choose Patient → Create an account and sign in with their own email/password. Use fictional test details only.
8. Stop the server with Ctrl+C. Data persists in `data/medflow-local.sqlite`. No accounts, sample data, or legacy PHP database records are automatically imported. If you previously ran an older version, its `data/medflow.sqlite` is preserved separately, not overwritten.

The optional hosted Worker adapter requires a private deployment and a securely configured `MEDFLOW_SETUP_TOKEN` secret; the downloadable local edition does not need that secret or any external account.


The compressed prebuilt React bundle in `release/medflow-app.html.gz` is served by the Node backend; do not extract and open it as a standalone HTML webpage.

### Develop from source

Open the project root in VS Code and run:

```powershell
npm.cmd ci
npm.cmd run dev
```

Open the local URL printed by Vite. The React frontend is under `src/main.jsx`; the minimal HTML file only hosts the React root. The API middleware shares the same SQLite database and authorization logic.

```powershell
npm.cmd test
npm.cmd run build
npm.cmd start
```

On macOS/Linux, use npm instead of npm.cmd. The generated browser bundle is compressed separately so GitHub's language statistics focus on authored React JavaScript, CSS, Python, and Node.js source.

### Reproduce the data-science model (optional)

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r ml/requirements.txt
.\.venv\Scripts\python.exe ml/train_model.py
npm.cmd test
npm.cmd run build
```

Training creates `ml/model.json` from synthetic examples; the running API uses the saved coefficients. Keep the seed and software environment fixed to reproduce metrics.

## Test evidence

- **41 automated tests**: three account roles, login mismatch and incorrect passwords, record ownership, registration and hash verification, duplicate doctor/patient slots, appointment transitions, cancellation availability, scoped records, model behavior and evaluation metrics, support/audit authorization, CSRF origin checks, logout, administrator provisioning, account directory and one-time password recovery.
- Production Vite frontend and Worker bundle built successfully.
- Browser smoke tests of the previous fixture-filled version verified the administrator dashboard, separate doctor and patient portals, doctor adding a fictional visit note, patient appointment booking and persistence after refresh, and live model simulator calculations.
- Source is an educational application. Real production auth hardening, regulatory compliance, clinical validation, load and accessibility audits, SMS payment and EHR integration are out of scope.

## Structure

```
MedFlow-AI/
├── src/                     # React frontend, components and styling
├── server/                  # Node API, auth, SQLite / D1 adapter, model inference
├── drizzle/                 # Relational database schema / migration
├── ml/                      # Python training pipeline and model artifact
├── tests/                   # Automated API and analytics tests
├── docs/media/              # Actual local frontend captures and walkthrough
├── docs/RESUME.md           # Portfolio résumé and viva guidance
├── release/                 # Compressed, prebuilt React app
├── START-MEDFLOW.cmd        # One-click Windows launcher
└── package.json
```

## Future improvements

Production-grade staff provisioning, deployment to a managed database with backups, formal threat modeling, testing against consented de-identified data, model calibration and fairness analysis, role-based audit reviews, hospital workflow integrations. No healthcare regulatory or clinical performance claims are made.
