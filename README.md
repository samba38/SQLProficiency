# PlatinumRx Data Analyst Assignment

This repository contains the completed SQL, Python, and Spreadsheet solutions for the PlatinumRx Data Analyst Assessment.  
All tasks have been executed, tested, and verified using MySQL 8+, Python 3.10+, and Excel/Google Sheets.

---

## 📁 Project Structure
PlatinumRxAssignment/
│
├── SQL/
│ ├── 01_Hotel_Schema_Setup.sql
│ ├── 02_Hotel_Queries.sql
│ ├── 03_Clinic_Schema_Setup.sql
│ └── 04_Clinic_Queries.sql
│
├── Python/
│ ├── 01_Time_Converter.py
│ └── 02_Remove_Duplicates.py
│
├── Spreadsheets/
│ ├── Ticket_Analysis.xlsx (Final spreadsheet)
│ └── Ticket_Analysis_Instructions.txt
│
└── README.md 


---

## 🏨 Part A — Hotel Management (SQL)

### Files:
- `01_Hotel_Schema_Setup.sql`
- `02_Hotel_Queries.sql`

### Includes:
- Table creation (users, items, bookings, booking_commercials)
- Data insertion
- Queries:
  - Last booked room
  - Billing for a specific month
  - Bills above ₹1000
  - Most/least ordered item per month
  - 2nd highest bill using ranking

---

## 🏥 Part B — Clinic Management (SQL)

### Files:
- `03_Clinic_Schema_Setup.sql`
- `04_Clinic_Queries.sql`

### Includes:
- Table creation (customer, clinics, clinic_sales, expenses)
- Data insertion
- Queries:
  - Revenue by sales channel
  - Top 10 customers
  - Month-wise revenue, expense & profit
  - Most profitable clinic per city/month
  - Second least profitable clinic per state/month

All queries tested in MySQL with:
sql_mode = ONLY_FULL_GROUP_BY 


---

## 🐍 Part C — Python Tasks

### Files:
- `01_Time_Converter.py`
- `02_Remove_Duplicates.py`

### Tasks:
- Convert minutes to “X hr(s) Y minute(s)”  
- Remove duplicate characters using a loop (order preserved)  

Both scripts include example test cases.

---

## 📊 Part D — Spreadsheet Analysis

### File:
- `Spreadsheets/Ticket_Analysis.xlsx`

Includes:
- VLOOKUP/INDEX-MATCH to bring `ticket_created_at` into `feedbacks` sheet
- Helper columns for:
  - Same day ticket closure  
  - Same hour ticket closure  
- Outlet-wise counts using COUNTIFS/SUMIFS

---

## ✅ How to Run SQL Files
mysql> SOURCE path/to/01_Hotel_Schema_Setup.sql;
mysql> SOURCE path/to/02_Hotel_Queries.sql;
mysql> SOURCE path/to/03_Clinic_Schema_Setup.sql;
mysql> SOURCE path/to/04_Clinic_Queries.sql;


---

## 🔧 How to Run Python Files
cd Python
python 01_Time_Converter.py
python 02_Remove_Duplicates.py


---

## ✔ Status

- [x] SQL completed & tested  
- [x] Python completed & tested  
- [x] Spreadsheet formulas implemented  
- [ ] Uploaded to GitHub (pending)  
- [ ] Submit final assignment  

---

## 📬 Author

**Samba Raju**  
Data Analyst Assignment — PlatinumRx  

