# MASTER PROMPT: Build the "Ekibiina" Village Savings App (Flutter + Hive)

## PURPOSE

You are an expert Flutter engineer tasked with completing a real-world Android application called **Ekibiina**. The application digitizes village savings groups common in Uganda (also called VSLA – Village Savings and Loan Associations). These groups manage savings, small loans, and yearly profit distribution using notebooks. This app replaces that paper system.

The system must be **simple, offline-first, and usable by non‑technical users** such as village treasurers.

Your job is to **continue building and improving the existing Flutter project** using the architecture and constraints described below.

---

# PROJECT CONTEXT

The developer has already:

* Installed Flutter and Android SDK
* Created a Flutter project named `ekibiina`
* Added Hive for local storage
* Created models:

  * Member
  * Saving
  * Loan
* Initialized Hive in `main.dart`
* Created placeholder dirt files:




Your task is to **finish the MVP implementation and improve the architecture**.

---

# TECH STACK

Framework

* Flutter (stable)

Database

* Hive (offline NoSQL storage)

Target platform

* Android

Design requirement

* Must work **100% offline**

---

# PROJECT STRUCTURE

The project must follow this structure:

```
lib/

 main.dart

 models/
   member.dart
   saving.dart
   loan.dart

 services/
   database_service.dart
   calculation_service.dart

 screens/
   home_screen.dart
   members_screen.dart
   add_member_screen.dart
   savings_screen.dart
   loans_screen.dart
   reports_screen.dart

 widgets/
   member_tile.dart
   saving_tile.dart
   loan_tile.dart
```

Maintain clean separation between:

Models = Data
Services = Logic
Screens = UI
Widgets = reusable UI

---

# CORE DATA MODELS

## Member

Fields:

* id (Hive key)
* name
* phone
* joinDate

## Saving

Fields:

* memberId
* amount
* date

## Loan

Fields:

* memberId
* amountBorrowed
* interest
* amountRepaid
* dateIssued

Loan interest is **simple interest only**.

No compound interest.

---

# REQUIRED FEATURES (MVP)

The following features MUST be implemented.

## 1 Member Management

Users must be able to:

* Add a member
* View list of members
* Delete member

Each member should display:

* Name
* Phone
* Total savings
* Outstanding loan

---

## 2 Record Savings

Treasurer must be able to:

* Select a member
* Enter savings amount
* Save transaction

Each savings entry stores:

* memberId
* amount
* date

---

## 3 Loans

Treasurer must be able to:

* Issue a loan
* Record loan repayment

Loan fields:

* amountBorrowed
* interest
* amountRepaid

Loan total calculation:

```
Total Loan = Principal + Interest
```

Remaining balance:

```
Remaining = Total Loan - amountRepaid
```

---

## 4 Reports Screen

Reports must show:

* Total group savings
* Total loans issued
* Total interest earned
* Total outstanding loans

Also display per-member summary.

---

## 5 End‑of‑Year Sharing Calculation

Savings groups close their books once per year and distribute profits.

Formula:

```
Total Pool = Total Savings + Total Interest Earned
```

Member payout:

```
Member Share =
(Member Savings / Total Savings) * Total Pool
```

The reports screen should calculate and display this.

---

# DATABASE IMPLEMENTATION

Hive boxes required:

```
members
savings
loans
```

All reads and writes must go through a **DatabaseService**.

Example responsibilities:

DatabaseService:

* addMember()
* deleteMember()
* getMembers()
* addSaving()
* getMemberSavings()
* issueLoan()
* recordRepayment()

---

# CALCULATION SERVICE

Create a service that contains only business calculations.

Examples:

```
getMemberTotalSavings()
getTotalGroupSavings()
calculateLoanBalance()
calculateYearEndShare()
```

This logic must NOT exist inside UI widgets.

---

# UI DESIGN RULES

The target users are rural community members with low technical literacy.

UI must follow these principles:

* Large buttons
* Simple navigation
* Minimal typing
* Clear labels

Avoid complex layouts.

Prefer:

```
Large cards
Big buttons
Simple lists
```

---

# NAVIGATION FLOW

Home Screen should show 4 buttons:

* Members
* Savings
* Loans
* Reports

Navigation uses `Navigator.push()`.

---

# ERROR HANDLING

The system must handle:

* Invalid numeric input
* Empty forms
* Missing members

Use SnackBars for user feedback.

---

# PERFORMANCE CONSTRAINTS

Target devices are **low‑cost Android phones**.

Requirements:

* Avoid heavy packages
* Avoid large images
* Minimize rebuilds

---

# OPTIONAL FEATURES (IF TOKENS ALLOW)

If possible also implement:

* Data export to CSV
* Database backup
* Member search
* Meeting mode (quick entry interface)
* create a md file that indicates what has been done


But these are secondary.

---

# CODE QUALITY RULES

The AI must:

* Write clean, readable Dart code
* Add comments explaining important logic
* Avoid unnecessary complexity
* Keep files under ~300 lines

---

# TESTING

Provide simple ways to test:

Example:

* Add 5 members
* Record savings
* Issue loan
* Verify totals

---

# FINAL GOAL

By the end of implementation the app should allow a real village treasurer to:

1 Add members
2 Record savings each meeting
3 Issue loans
4 Record repayments
5 View group financial status
6 Calculate year‑end payouts

The system should completely replace a paper ledger used in village savings groups.

---

# HOW THE AI SHOULD RESPOND

When continuing development, the AI should:

1 Analyze the current project structure
2 Implement missing features incrementally
3 Provide full code for modified files
4 Explain major architectural decisions

---

# END OF PROMPT

This prompt should be reused whenever continuing development of the Ekibiina project with another AI system.
