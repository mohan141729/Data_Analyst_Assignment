# PlatinumRx Data Analyst Assignment

## Folder Structure
```
Data_Analyst_Assignment/
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql
│   ├── 02_Hotel_Queries.sql
│   ├── 03_Clinic_Schema_Setup.sql
│   └── 04_Clinic_Queries.sql
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx
├── Python/
│   ├── 01_Time_Converter.py
│   └── 02_Remove_Duplicates.py
└── README.md
```

## Phase 1 - SQL

### Part A - Hotel System

Created 4 tables: `users`, `items`, `bookings`, `booking_commercials` with sample data.

**Queries:**
- Q1: Used `ROW_NUMBER()` window function to get last booked room per user
- Q2: Joined bookings, booking_commercials and items tables. Calculated total as `qty * rate` and filtered for Nov 2021
- Q3: Grouped by bill_id and used `HAVING` clause to filter bills > 1000 in Oct 2021
- Q4: Used `RANK()` window function (both ASC and DESC) to find most and least ordered items per month
- Q5: Used `DENSE_RANK()` to find customer with 2nd highest bill each month

### Part B - Clinic System

Created 4 tables: `clinics`, `customer`, `clinic_sales`, `expenses` with data for full year 2021.

**Queries:**
- Q1: Simple `GROUP BY sales_channel` with `SUM(amount)`
- Q2: Joined clinic_sales with customer, grouped by customer, sorted by total spend DESC and used LIMIT 10
- Q3: Made two CTEs for monthly revenue and monthly expense, then joined them. Profit = revenue - expense
- Q4: Calculated per-clinic profit and used `RANK()` partitioned by city to find most profitable
- Q5: Same approach as Q4 but ranked by profit ASC and picked rank = 2 for second least profitable

## Phase 2 - Spreadsheets

The `Ticket_Analysis.xlsx` file has 3 sheets:

**Q1 - ticket_created_at column:**
Used `INDEX-MATCH` instead of VLOOKUP because cms_id column is to the right of created_at column in the ticket sheet. VLOOKUP only works left to right.
```
=INDEX(ticket!$B:$B, MATCH(A2, ticket!$E:$E, 0))
```

**Q2a - Same day tickets:**
Used `INT()` to strip the time from datetime and compare just the date part:
```
=INT(D2) = INT(E2)
```

**Q2b - Same hour tickets:**
Added `HOUR()` check on top of same day check:
```
=AND(INT(D2)=INT(E2), HOUR(D2)=HOUR(E2))
```

Used `COUNTIFS` in the Outlet_Summary sheet to count per outlet.

## Phase 3 - Python

**Q1 - Time Converter:**
- Used `//` (integer division) to get hours from minutes
- Used `%` (modulo) to get remaining minutes
- Example: 130 minutes = 2 hrs 10 minutes

**Q2 - Remove Duplicates:**
- Used a for loop to go through each character
- Checked if character already exists in result string using `not in`
- Only added character if it wasn't already there
- Example: "programming" becomes "progamin"

## How to Run

**SQL:** Run the schema files first, then the query files in MySQL Workbench or any SQL tool.

**Spreadsheet:** Open Ticket_Analysis.xlsx in Excel or Google Sheets.

**Python:**
```
python Python/01_Time_Converter.py
python Python/02_Remove_Duplicates.py
```
