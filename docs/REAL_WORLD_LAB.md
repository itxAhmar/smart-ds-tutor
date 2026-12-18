# Real-World Software Lab — Application Guide

The Real-World Software Lab contains five independent simulation applications
inside Smart DS Tutor. Each application has its own interface, sidebar,
dashboard computed from its stored records, search/filtering, create/edit/
delete with confirmation, reports, a demo-data reset, and a **DSA Insights**
page with a runnable demonstration.

**Data behaviour (standalone edition):** records are stored in the browser's
localStorage, seeded on first open with realistic synthetic demonstration
data. Edits persist in that browser until you use the app's demo reset or
clear site data. No data leaves the device. Receipts, report cards and
invoices download as print-ready HTML files.

---

## 1. Hospital Management System

**Modules:** Dashboard (patients, today's appointments, bed occupancy,
emergency queue, doctors on duty, revenue) · Patients (unique IDs, profiles,
history, status) · Appointments (department/doctor/date/time, reschedule,
cancel) · Emergency (priority registration, queue, process-next, history) ·
Wards & Beds (allocate/release, occupancy board) · Doctors & Departments
(duty schedules, availability) · Billing (service charges, payments, pending
tracking, downloadable receipts) · Reports.

**DSA used, honestly:** the emergency queue is ordered by a real priority
rule — higher priority first, then earliest arrival — which is the behaviour
of a priority queue (heap); the DSA Insights demo shows the ordering live.
Patient lookup by ID uses a hash map; report lists are sorted. Dashboard
numbers are computed from the stored records, not hardcoded.
*No medical diagnosis or treatment advice is provided.*

## 2. Citizen Services & Registration

**Modules:** Dashboard (records, new/pending/approved/rejected applications) ·
Citizen Registration (unique demonstration record numbers) · Service
Applications (categories, tracking numbers, review/approval workflow with
status history) · Verification Simulation (format validation, duplicate
checks, simulated result, verification history) · Application Tracking ·
Reports.

**DSA used, honestly:** record lookup uses hash-table style key access;
duplicate detection compares normalised keys; pending applications are
processed in queue order; lists are sorted for reporting.
*This is a synthetic educational simulation inspired by government service
portals. It is not official NADRA software, accesses no government database,
and every record and verification result is demonstration data.*

## 3. School Management System

**Modules:** Dashboard (students, teachers, classes, attendance, exams, fee
collection) · Students (admission, unique IDs, class assignment, guardians) ·
Teachers (subjects, classes, schedules) · Classes/Sections/Subjects ·
Attendance (present/absent/late by date and class) · Examinations (marks
entry, automatic grades, merit lists, downloadable report cards) · Fees
(structures, fee records, payments, receipts) · Reports.

**DSA used, honestly:** student lookup by ID uses a hash map; merit lists are
produced by sorting on total marks; the class/section structure is a tree;
admission processing follows queue order.

## 4. Smart Traffic Management

**Modules:** Dashboard (density, intersections, incidents, congestion,
signals) · Interactive SVG road network (click intersections/roads, update
traffic status) · Signals (create intersections, cycle simulation, timing
configuration) · Routes (locations, roads with distances, route comparison,
shortest path highlighted on the network) · Incidents (severity, status,
affected routes, history) · Analytics.

**DSA used, honestly:** the road network is a weighted graph; shortest routes
are computed with **Dijkstra's algorithm** using a priority queue, with a
step-by-step explanation; BFS and DFS traversal demos run on the same graph;
congestion reports are sorted. *All traffic data is simulated.*

## 5. Inventory & Business Management

**Modules:** Dashboard (products, inventory value, low-stock, sales, orders,
revenue/expenses) · Products (generated IDs, categories, prices, stock) ·
Inventory (stock-in/out/adjustments, movement history, low-stock alerts,
valuation) · Suppliers · Purchase Orders (receiving adds stock) · Sales
(multi-item, discounts, downloadable invoices, stock deduction, overselling
blocked) · Expenses · Analytics (profit & loss, top-selling products).

**DSA used, honestly:** product lookup uses a hash map; low-stock alerts are
prioritised with a heap-style ordering by remaining quantity; product
rankings are sorted; pending orders follow queue order.

---

## Resetting Demonstration Data

Every application includes a demo reset that restores its original synthetic
seed data. Clearing the browser's site data for the page also returns all
applications to their seed state on next open.
