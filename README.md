# Smart DS Tutor — Full-Stack Edition

**Version 4.2.0** · A professional Data Structures & Algorithms learning platform: the v4.1 frontend (Real-World Software Lab + Smart Quiz) served by a FastAPI + SQLite backend with real hashed-password authentication.

Smart DS Tutor helps students learn DSA by *using* it: visualise algorithms step by step, race them against each other, and then open five realistic mini-enterprise applications — a hospital, a citizen services office, a school, a traffic control room, and a small business — where queues, hash maps, graphs, heaps and shortest-path algorithms do real work on real (demonstration) records.

> Built with AI assistance (vibe coding), then reviewed, tested and refined by the author.

---

## Features

### DSA Learning Platform
- Gate-style Teacher / Student login (demonstration login, see *Data & Privacy* below)
- Searching Lab (Linear, Binary) and Sorting Lab (Bubble, Selection, Insertion, Merge, Quick)
- Algorithm Race with custom datasets and time/space complexity graphs
- Data Lab datasets that connect into the labs and games
- 3D visualizers, Coding Playground, Quiz & Challenges
- Assignments, teacher VIP Dashboard with student activity, downloadable results report
- About the developer

### Real-World Software Lab
A premium application launcher with five independent applications. Each one has its own interface, sidebar, dashboard computed from its stored records, search and filtering, create/edit/delete with confirmation, reports, and a **DSA Insights** page explaining the data structures actually used, with a runnable demo.

1. **Hospital Management System** — patients, appointments, emergency priority queue with process-next, wards/beds, doctors & duty schedules, billing, payments and receipts, reports.
2. **Citizen Services & Registration** — synthetic citizen registration, service applications with review workflow, verification simulation with duplicate checks, application tracking, reports. *(Simulation only — not official NADRA software.)*
3. **School Management System** — students, teachers, classes/sections/subjects, attendance, examinations with automatic grades and merit lists, report cards, fee management and receipts.
4. **Smart Traffic Management** — clickable road/intersection network, signal simulation and timing, incidents, Dijkstra shortest-route finder highlighted on the network, BFS/DFS demos, analytics. *(Simulated data.)*
5. **Inventory & Business Management** — products, stock movements and low-stock alerts, suppliers, purchase orders, multi-item sales with invoices, expenses, profit & loss analytics.

Full per-application detail: [docs/REAL_WORLD_LAB.md](docs/REAL_WORLD_LAB.md)

### Smart Quiz Management System
A complete teacher/student quiz system integrated with the existing Teacher/Student login — no second login.

- **Teacher creation, three ways:** manual quiz builder (MCQ / True-False / short answer, explanations, per-question marks, reorder, draft or publish); **Excel/CSV import** with downloadable templates, preview, validation errors and duplicate-import prevention; **PDF import** that extracts questions/options, detects answer keys when present, leaves uncertain answers unset for the teacher to set, and blocks publishing until the teacher confirms.
- **Combined assignment:** assign to entire classes and/or individual students (search by name or roll number, across classes) in one assignment, with duplicate recipients automatically removed.
- **Configuration:** duration, total/passing marks, start time, deadline, attempts, random question/option ordering, scheduled publishing, result visibility, student instructions.
- **Student player:** Available / Upcoming / Active / Completed / Expired lists, countdown timer, question navigation, mark-for-review, autosave, submit confirmation, deadline and attempt-limit enforcement.
- **Automatic evaluation** with marks, percentage and pass/fail; manual grading where needed; correct answers are not exposed before permitted result release.
- **Teacher analytics:** assigned/submitted/pending/overdue counts, individual and class-wise performance, average/highest/lowest score, pass/fail statistics, quiz-wise reports, per-student result inspection and an audit log. Each student's records are kept under their own identity.

Full workflow and limits: [docs/SMART_QUIZ.md](docs/SMART_QUIZ.md)

---

## Setup & Run

This is the **full-stack edition**: a Python backend serves the frontend and provides real accounts, assignments, activity and results stored in SQLite. You need **Python 3.10 or newer**. First run needs internet once to install two packages (`fastapi`, `uvicorn`) from `requirements.txt`.

**Internet note:** the application itself runs locally, but three frontend resources load from the internet — the Three.js library for the 3D visualizers and the pdf.js library used by Smart Quiz PDF import (both from `cdnjs.cloudflare.com`), plus Google Fonts (`fonts.googleapis.com`). Without internet, everything else still works; the 3D views show a "check your connection" message, fonts fall back to system fonts, and PDF import needs internet once to load pdf.js.

### Windows
1. Install Python from [python.org](https://www.python.org/downloads/) and tick **"Add python.exe to PATH"** during setup.
2. Unzip `Smart_DS_Tutor_v4.2_FullStack.zip` anywhere (for example, your Desktop) and open the `Smart_DS_Tutor` folder.
3. Double-click **`run.bat`** — it installs the requirements, starts the server and opens `http://127.0.0.1:8000` in your browser. Keep the black window open while using the app; close it to stop.

Manual method (PowerShell or Command Prompt, inside the folder):
```bat
python -m pip install -r requirements.txt
cd backend
python main.py
```
Then visit `http://127.0.0.1:8000`.

### Apple macOS
1. Install Python 3 from [python.org](https://www.python.org/downloads/) or with Homebrew (`brew install python`).
2. Unzip `Smart_DS_Tutor_v4.2_FullStack.zip` anywhere and open the `Smart_DS_Tutor` folder.
3. Double-click **`run.command`** — it installs the requirements, starts the server and opens `http://127.0.0.1:8000`. If macOS blocks it the first time, right-click `run.command`, choose **Open**, and confirm. Keep the Terminal window open while using the app; press Ctrl+C to stop.

Manual method (Terminal, inside the folder):
```bash
python3 -m pip install -r requirements.txt
cd backend && python3 main.py
```
Then visit `http://127.0.0.1:8000`.

### Linux
1. Make sure Python 3 and pip are installed (for example `sudo apt install python3 python3-pip` on Ubuntu/Linux Mint).
2. Unzip `Smart_DS_Tutor_v4.2_FullStack.zip` anywhere and open the `Smart_DS_Tutor` folder.
3. Run **`./run.sh`** from a terminal — it installs the requirements, starts the server and opens `http://127.0.0.1:8000`. Press Ctrl+C to stop.

Manual method (terminal, inside the folder):
```bash
python3 -m pip install -r requirements.txt
cd backend && python3 main.py
```
Then visit `http://127.0.0.1:8000`.

---

## Accounts & First-Run Setup

There are **no default or demo passwords** in this project.

- On first start, no accounts exist. Create the first teacher account (and optionally a student account) through the one-time setup endpoint, for example:
  ```bash
  curl -X POST http://127.0.0.1:8000/api/setup -H "Content-Type: application/json" \
    -d '{"teacher_username":"Muhammad Arshad","teacher_password":"choose-a-strong-password","student_username":"Muhammad Ahmar","student_password":"choose-a-strong-password"}'
  ```
  Setup works only while no user exists; after that it is locked (HTTP 409).
- Alternatively, provision accounts from environment variables before starting (see `.env.example`): `SMART_DS_TEACHER_PASSWORD`, `SMART_DS_STUDENT_PASSWORD` (minimum 8 characters). Setting a password variable also rotates that account's password on startup.
- Passwords are stored as PBKDF2-HMAC-SHA256 hashes with per-user salts. Login creates a server-side session (HttpOnly cookie, or `Authorization: Bearer` token for API clients). Teacher-only actions check the session user's role.
- The frontend's built-in Teacher/Student login screen is a demonstration screen from the standalone edition; the backend accounts above protect the API endpoints (`/api/login`, `/api/assignments`, `/api/activity`, `/api/results`, algorithm APIs).

## Backend API (summary)

| Endpoint | Who | Purpose |
|---|---|---|
| `GET /api/health` | public | Status, version, algorithm list |
| `GET /api/setup/status`, `POST /api/setup` | public, one-time | First-run account creation |
| `POST /api/login`, `POST /api/logout`, `GET /api/me` | account holders | Server-side sessions |
| `GET/POST /api/users` | teacher | List / create accounts |
| `POST /api/sort`, `POST /api/search`, `POST /api/race` | logged in | Algorithm runs with comparisons/swaps and complexities |
| `GET/POST/DELETE /api/assignments`, `POST /api/assignments/{id}/complete` | logged in / teacher | Assignments and completions |
| `POST/GET /api/activity`, `GET /api/results` | logged in | Activity log and algorithm results |

## Data & Privacy

- Backend data (accounts, sessions, assignments, activity, results) is stored in a local SQLite file `database.db` created next to the project on first run (override with `SMART_DS_DB_PATH`). It is git-ignored and never included in the zip.
- Real-World Lab and Smart Quiz records are demonstration data stored in your **browser's localStorage** in this edition. All seed records are **synthetic**; no real private records are included. Each lab application has a demo reset option.
- **Citizen Services is an educational simulation inspired by government service portals. It is not official NADRA software** and does not access any government database. The Hospital app provides **no medical diagnosis or treatment advice**. Smart Traffic data is **simulated**, not live traffic information.
- This repository is a downloadable project, **not a live website** — run it locally as described above.

## Project Structure

```
Smart_DS_Tutor/
├── frontend/
│   └── index.html          Complete v4.1 application (Real-World Lab + Smart Quiz)
├── backend/
│   ├── main.py             FastAPI server: auth, sessions, assignments, APIs
│   └── Algorithms/         Sorting & searching implementations
├── tests/
│   └── test_auth_api.py    Auth/authorization tests
├── docs/
│   ├── REAL_WORLD_LAB.md   Per-application modules & DSA notes
│   └── SMART_QUIZ.md       Smart Quiz workflows & honest limits
├── requirements.txt        fastapi + uvicorn
├── .env.example            Optional account provisioning variables
├── run.bat                 Windows launcher
├── run.command             macOS launcher
├── run.sh                  Linux launcher
├── README.md               This file
├── CHANGELOG.md            Version history
├── VERSION                 4.2.0
├── LICENSE                 MIT licence
└── NOTICE                  Attribution & simulation disclaimers
```

Run the tests from the project root:
```bash
python -m pip install fastapi uvicorn httpx
python -m unittest discover -s tests -v
```

## Author

**Muhammad Ahmar** — BS Artificial Intelligence, University of Layyah
GitHub: [github.com/itxAhmar](https://github.com/itxAhmar)

## Licence

MIT — see [LICENSE](LICENSE). Attribution and simulation disclaimers: [NOTICE](NOTICE).

## Version History

- **4.2.0** — Full-stack edition: v4.1 frontend served by the FastAPI + SQLite backend with real authentication.
- **4.1.0** — Smart Quiz Management System.
- **4.0.0** — Real-World Software Lab: five functional simulation applications with DSA Insights.
- **3.1** — Server edition hardening: first-run setup, PBKDF2 password hashing, server sessions.
- **3.0** — Complete project: FastAPI backend, SQLite database, teacher/student system, assignments.
- **2.x** — AlgoVerse DSA learning lab foundations.
- **1.0** — First Smart DS Tutor release.

See [CHANGELOG.md](CHANGELOG.md) for details.
