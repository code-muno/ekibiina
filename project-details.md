# Ekibiina - Project Documentation

**Version:** 1.0.0  
**Status:** MVP Complete ✅  
**Last Updated:** March 24, 2026

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Key Features](#key-features)
3. [User Manual](#user-manual)
4. [Technical Architecture](#technical-architecture)
5. [Installation & Setup](#installation--setup)
6. [API & Services Documentation](#api--services-documentation)
7. [Database Schema](#database-schema)
8. [Possible Improvements & Enhancements](#possible-improvements--enhancements)
9. [Troubleshooting](#troubleshooting)

---

## Project Overview

### What is Ekibiina?

**Ekibiina** is an offline-first Flutter mobile application designed to help village savings groups (VSLAs) manage their finances digitally. The name "Ekibiina" reflects its purpose in supporting community savings initiatives, particularly in rural areas where internet connectivity may be limited or unreliable.

### Target Users

- **Primary:** Village savings group treasurers  
- **Secondary:** Group leaders and financial coordinators  
- **Tertiary:** Development organizations supporting VSLAs

### Problem Solved

Traditional VSLAs rely on paper ledgers and manual calculations, which are prone to:
- Human error in arithmetic
- Lost or damaged records
- Difficulty in generating financial reports
- Time-consuming manual calculations for year-end payouts

Ekibiina provides a simple, digital solution that maintains data integrity and automates financial calculations.

### Core Value Proposition

- **Offline-First:** Works without internet connectivity
- **User-Friendly:** Designed for non-technical users
- **Accurate:** Automated calculations eliminate errors
- **Secure:** Data stored locally on device
- **Fast:** Instant access to financial information

---

## Key Features

### 1. Member Management
- **Add Members:** Create new member records with name and phone number
- **View Members:** See all active members with their financial summaries
- **Delete Members:** Remove members from the group (with their associated data)
- **Member Summary:** Quick view of each member's savings and outstanding loans

### 2. Savings Tracking
- **Record Savings:** Log savings deposits from members
- **Member Dropdown:** Easy selection of member
- **Automatic Date:** Savings date automatically recorded
- **Transaction History:** View all savings transactions per member
- **Total Calculations:** See cumulative savings balance

### 3. Loan Management
- **Issue Loans:** Create new loans with principal and interest amounts
- **Auto-Calculate:** Total loan amount calculated automatically (Principal + Interest)
- **Record Payments:** Log loan repayments against issued loans
- **Track Balance:** Shows remaining loan balance after payments
- **Outstanding Loans:** Monitor total unpaid loan amounts

### 4. Financial Reporting
- **Group Overview:** View key financial metrics:
  - Total group savings
  - Total interest earned
  - Total loans issued
  - Total outstanding loans balance

- **Year-End Payout Calculator:** Automatically calculates each member's share based on:
  - Formula: (Member Savings / Total Savings) × Total Pool (Savings + Interest)
  - Distributes profits proportionally

- **Individual Member Reports:** See each member's financial status

### 5. Data Persistence
- **Local Offline Storage:** Uses Hive database for data persistence
- **Automatic Backup:** Data saved locally on device
- **No Cloud Required:** 100% offline operation

---

## User Manual

### Getting Started

#### Initial Setup

1. **Install the App**
   - Build and run the app on Android/iOS device
   - First launch automatically initializes the database
   - No login required

2. **Understand the Home Screen**
   - Four large, color-coded buttons on the home screen
   - **Members** (Green): Manage group members
   - **Savings** (Blue): Record savings transactions
   - **Loans** (Orange): Manage loans
   - **Reports** (Purple): View financial reports

### Step-by-Step Workflows

#### Workflow 1: Adding a New Member

**Scenario:** A new person wants to join the savings group.

**Steps:**
1. From Home Screen → Tap **Members**
2. Tap the **+ button** (floating action button) in bottom-right
3. Enter the member's details:
   - **Name:** Full name of the member
   - **Phone:** Phone number for contact (optional but recommended)
4. Tap **Save**
5. You'll see a confirmation message
6. New member now appears in the members list

**Tips:**
- Phone numbers are optional but help for record-keeping
- You can add members at any time
- Members can start with zero savings/loans

---

#### Workflow 2: Recording Member Savings

**Scenario:** A member makes a saving deposit during a group meeting.

**Steps:**
1. From Home Screen → Tap **Savings**
2. Tap the **Member dropdown** and select the member who is saving
3. Enter the **Savings Amount** (in your local currency)
4. The date is automatically set to today
5. Tap **Record Savings**
6. See confirmation message, amount saved successfully

**Tips:**
- Record savings immediately during meetings to avoid missing transactions
- The app automatically calculates cumulative member savings
- All amounts must be positive numbers
- You can record multiple savings for the same member over time

---

#### Workflow 3: Issuing a Loan

**Scenario:** A member requests a loan from the group's savings pool.

**Steps:**
1. From Home Screen → Tap **Loans**
2. You'll see two tabs: "Issue Loan" and "Record Payment"
3. On the **"Issue Loan" tab:**
   - Select the member from the dropdown
   - Enter the **Principal** (base loan amount)
   - Enter the **Interest** (additional charge for the loan)
   - The **Total Loan** automatically calculates (Principal + Interest)
4. Tap **Issue Loan**
5. Confirmation message appears
6. Loan is now active and member has outstanding loan balance

**Example:**
- Member borrows 10,000
- Interest is 2,000
- Total loan = 12,000
- Member must repay 12,000

**Tips:**
- Interest helps the group's savings pool grow
- Keep interest rates reasonable to ensure members can repay
- The app tracks which members owe loans automatically

---

#### Workflow 4: Recording Loan Repayments

**Scenario:** A member makes a payment towards their outstanding loan.

**Steps:**
1. From Home Screen → Tap **Loans**
2. Click on the **"Record Payment" tab**
3. You'll see a list of all active loans showing:
   - Member name
   - Total loan amount
   - Amount already paid
   - Remaining balance
4. Tap on the loan you want to record a payment for
5. Enter the **Payment Amount** the member is paying
6. Tap **Record Payment**
7. The remaining balance automatically updates

**Example:**
- Member has 12,000 outstanding loan
- Makes payment of 5,000
- Remaining balance becomes 7,000

**Tips:**
- Payments can be partial (don't require full repayment at once)
- Record payments immediately when received
- When remaining balance reaches zero, loan is fully paid
- You can make multiple payments against the same loan

---

#### Workflow 5: Viewing Financial Reports

**Scenario:** You want to see the group's overall financial health or prepare for year-end distribution.

**Steps:**
1. From Home Screen → Tap **Reports**
2. See the main financial metrics displayed:
   - **Total Group Savings:** Sum of all member deposits
   - **Total Interest Earned:** Sum of all loan interest
   - **Total Loans Issued:** Sum of all loan principals
   - **Outstanding Loans:** Total unpaid loan balances

3. Scroll down to see **Year-End Payout Distribution**
4. Each member's expected payout shows:
   - Member name
   - Their calculated share based on savings contribution
   - The share is calculated using: (Member Savings ÷ Total Savings) × Total Pool

**Example:**
- Member A saved: 5,000 out of 10,000 total (50%)
- Total pool: 12,000 (10,000 savings + 2,000 interest)
- Member A gets: 50% × 12,000 = 6,000

**Tips:**
- Review reports monthly to track progress
- Use payout calculations for year-end meetings
- Compare previous months to see growth trends
- Share reports with group leadership

---

### Common Tasks Quick Reference

| Task | Path | Time to Complete |
|------|------|------------------|
| Add Member | Home → Members → + | 1-2 minutes |
| Record Savings | Home → Savings → Select member → Enter amount | 1 minute |
| Issue Loan | Home → Loans → Issue Loan tab → Fill form | 2 minutes |
| Record Payment | Home → Loans → Record Payment tab → Select loan | 2 minutes |
| View Reports | Home → Reports | Instant |
| Delete Member | Home → Members → Swipe or delete option | 1 minute |

---

## Technical Architecture

### Technology Stack

| Component | Technology | Version |
|-----------|-----------|---------|
| Framework | Flutter | 3.11.3+ |
| Language | Dart | 3.11.3+ |
| Database | Hive | 2.2.3 |
| UI Framework | Flutter Material | Latest |
| State Management | Widget State | Built-in |

### Architecture Pattern

The application follows a **layered architecture** pattern:

```
┌─────────────────────────────────────┐
│         UI Layer (Screens)          │
├─────────────────────────────────────┤
│      Widgets (Reusable Components)  │
├─────────────────────────────────────┤
│      Services Layer                 │
│  ├─ DatabaseService                │
│  └─ CalculationService              │
├─────────────────────────────────────┤
│      Models Layer                   │
│  ├─ Member                          │
│  ├─ Saving                          │
│  └─ Loan                            │
├─────────────────────────────────────┤
│      Data Layer (Hive)              │
│  ├─ members box                     │
│  ├─ savings box                     │
│  └─ loans box                       │
└─────────────────────────────────────┘
```

### Design Principles

1. **Separation of Concerns**
   - UI logic in screens
   - Business logic in services
   - Data access through database service

2. **Singleton Pattern**
   - `DatabaseService`: Single instance for all database operations
   - `CalculationService`: Single instance for all business calculations
   - Ensures data consistency

3. **Immutable Models**
   - All data models are immutable
   - Reduces bugs from unintended state changes
   - Better performance with Hive

4. **Reusable Widgets**
   - `MemberTile`: Display member information
   - `SavingTile`: Display savings transaction
   - `LoanTile`: Display loan information
   - Consistent UI across the app

---

## Installation & Setup

### Prerequisites

- **Flutter SDK:** Version 3.11.3 or higher
- **Dart SDK:** Included with Flutter
- **Android Studio** or **Xcode** (for emulator/device)
- **Git** (for version control)

### Installation Steps

#### 1. Clone or Setup Project

```bash
# Navigate to project directory
cd ekibiina

# Get all dependencies
flutter pub get
```

#### 2. Generate Hive Adapters

```bash
# Generate Hive adapters for models
flutter pub run build_runner build
```

#### 3. Run on Emulator/Device

```bash
# List available devices
flutter devices

# Run on default device
flutter run

# Run on specific device
flutter run -d <device-id>

# Run in release mode (optimized)
flutter run --release
```

#### 4. Build APK (Android)

```bash
# Debug APK
flutter build apk

# Release APK
flutter build apk --release
```

#### 5. Build IPA (iOS)

```bash
# Build iOS app
flutter build ios --release
```

### Verify Installation

- App launches without errors
- Home screen displays with four buttons
- Can add a test member
- Data persists after app restart

---

## API & Services Documentation

### DatabaseService

Singleton service handling all database operations.

#### Methods

##### Member Operations

```dart
// Add new member
Future<void> addMember(Member member)

// Get all members
List<Member> getAllMembers()

// Get member by key
Member? getMember(int key)

// Delete member
Future<void> deleteMember(int key)

// Update member
Future<void> updateMember(int key, Member member)
```

##### Savings Operations

```dart
// Add savings transaction
Future<void> addSaving(Saving saving)

// Get all savings
List<Saving> getAllSavings()

// Get savings for specific member
List<Saving> getMemberSavings(int memberKey)

// Get total savings across all members
double getTotalSavings()
```

##### Loan Operations

```dart
// Issue new loan
Future<void> addLoan(Loan loan)

// Get all loans
List<Loan> getAllLoans()

// Get loans for specific member
List<Loan> getMemberLoans(int memberKey)

// Record loan payment
Future<void> recordPayment(int loanKey, double amount)

// Get loan by key
Loan? getLoan(int key)
```

---

### CalculationService

Singleton service handling all business logic and calculations.

#### Methods

##### Member-Level Calculations

```dart
// Get total savings for a member
double getMemberTotalSavings(int memberKey)

// Get outstanding loan balance for a member
double getMemberOutstandingLoan(int memberKey)

// Get net balance (savings - loans)
double getMemberNetBalance(int memberKey)
```

##### Group-Level Calculations

```dart
// Get total savings across all members
double getTotalGroupSavings()

// Get total interest earned
double getTotalInterestEarned()

// Get total loans issued
double getTotalLoansIssued()

// Get total outstanding loans
double getTotalOutstandingLoans()

// Calculate year-end payout for a member
double calculateYearEndPayout(int memberKey)

// Get all members' year-end payouts
Map<int, double> getAllYearEndPayouts()
```

---

## Database Schema

### Hive Boxes

#### Members Box

```dart
class Member {
  late int key;  // Auto-generated
  late String name;
  late String phone;
  late DateTime joinDate;
}
```

**Box Name:** `members`  
**Key Type:** Integer (auto-increment)  
**Storage:** Local device

---

#### Savings Box

```dart
class Saving {
  late int key;  // Auto-generated
  late int memberId;  // Reference to member
  late double amount;
  late DateTime date;
}
```

**Box Name:** `savings`  
**Key Type:** Integer (auto-increment)  
**Storage:** Local device

---

#### Loans Box

```dart
class Loan {
  late int key;  // Auto-generated
  late int memberId;  // Reference to member
  late double amountBorrowed;  // Principal
  late double interest;
  late double amountRepaid;  // Payments made
  late DateTime dateIssued;
}
```

**Box Name:** `loans`  
**Key Type:** Integer (auto-increment)  
**Storage:** Local device

---

### Data Relationships

```
Member
  ├─ Savings (one member -> many savings)
  └─ Loans (one member -> many loans)

Group
  ├─ Total Savings = Sum of all Savings
  ├─ Total Interest = Sum of all Loan.interest
  └─ Total Outstanding = Sum of (Loan.amountBorrowed + Loan.interest - Loan.amountRepaid)
```

---

## Possible Improvements & Enhancements

### High Priority Improvements

#### 1. **Member Editing/Updating**
**Current State:** Members can only be deleted, not edited  
**Proposed:** Add ability to update member information  
**Implementation:**
- Add edit button on member tile
- Create edit member screen
- Update member details (name, phone)
- Keep all transaction history

**User Impact:** Correct mistakes in member data  
**Estimated Effort:** 4-6 hours

---

#### 2. **Search & Filter Functionality**
**Current State:** Show all members/transactions in list  
**Proposed:** Add search and filter capabilities  
**Implementation:**
- Search members by name or phone
- Filter savings by date range
- Filter loans by status (active/paid)
- Search logs with multiple criteria

**User Impact:** Easier to find specific data  
**Estimated Effort:** 6-8 hours

---

#### 3. **Data Export to CSV**
**Current State:** No way to export data  
**Proposed:** Export financial data to CSV format  
**Implementation:**
- Export members list
- Export all transactions (savings + loans)
- Export reports summary
- Send via email or save to file
- Maintain formatting for Excel

**User Impact:** Ability to share data with external stakeholders  
**Estimated Effort:** 8-10 hours

---

#### 4. **Database Backup & Restore**
**Current State:** Data only on device  
**Proposed:** Backup data locally or to external storage  
**Implementation:**
- Backup entire database to JSON
- Restore from backup
- Automatic periodic backups
- Manual backup options
- Handle corruption recovery

**User Impact:** Data protection against device loss  
**Estimated Effort:** 8-12 hours

---

#### 5. **Transaction History & Audit Trail**
**Current State:** Limited visibility into past transactions  
**Proposed:** Comprehensive transaction history  
**Implementation:**
- View all transactions for a member
- Filter by date range
- See transaction details
- Undo/revert transactions (with confirmation)
- Audit trail with user actions

**User Impact:** Better record-keeping and accountability  
**Estimated Effort:** 6-8 hours

---

### Medium Priority Improvements

#### 6. **Member Profile Details**
**Proposed:** Detailed member profiles  
**Includes:**
- Profile photo/avatar
- Address information
- Emergency contact
- ID number
- Additional metadata

**Estimated Effort:** 8-10 hours

---

#### 7. **Loan Payment Schedule**
**Proposed:** Create repayment schedules for loans  
**Includes:**
- Define payment frequency (weekly, monthly)
- Set due dates for payments
- Reminders for upcoming payments
- Alert for overdue payments
- Payment plan enforcement

**Estimated Effort:** 10-12 hours

---

#### 8. **Meeting Management**
**Proposed:** Track group meetings  
**Includes:**
- Schedule meetings
- Track attendance
- Meeting notes
- Quick entry mode during meetings
- Meeting summaries

**Estimated Effort:** 12-16 hours

---

#### 9. **Printing & Report Generation**
**Proposed:** Create printable reports  
**Includes:**
- Print-friendly member lists
- Print reports with formatting
- Generate PDF reports
- Print receipts for transactions
- Customizable report templates

**Estimated Effort:** 10-12 hours

---

#### 10. **Multi-Language Support**
**Proposed:** Support local languages  
**Includes:**
- Localization framework (intl package)
- Support for common East African languages
- Switch language from settings
- Translated UI completely
- Maintain accessibility

**Estimated Effort:** 8-10 hours

---

### Lower Priority Enhancements

#### 11. **Settings & Configuration**
**Proposed:** Customizable app settings  
**Includes:**
- Currency selection
- Date format preferences
- Interest calculation method
- Theme preferences
- Data retention policies

**Estimated Effort:** 4-6 hours

---

#### 12. **Dashboard Widgets**
**Proposed:** Interactive dashboard  
**Includes:**
- Key metrics overview
- Charts for savings trends
- Loan status visualization
- Quick action buttons
- Customizable dashboard

**Estimated Effort:** 10-14 hours

---

#### 13. **Charts & Analytics**
**Proposed:** Visual data analysis  
**Includes:**
- Savings trends over time
- Member contribution pie charts
- Loan outstanding bar charts
- Interest earned trends
- Growth visualization

**Estimated Effort:** 10-12 hours

---

#### 14. **Offline Sync**
**Proposed:** Optional cloud synchronization  
**Includes:**
- Firebase integration
- Selective cloud sync
- Conflict resolution
- Multi-device support
- Data encryption

**Estimated Effort:** 16-20 hours

---

#### 15. **Member Notifications**
**Proposed:** Alert members on key events  
**Includes:**
- SMS notifications for payments due
- App notifications
- Meeting reminders
- Loan status updates
- Admin alerts

**Estimated Effort:** 8-12 hours

---

### Technical Debt & Refactoring

#### 16. **Unit Tests**
**Current:** Minimal test coverage  
**Proposed:** Comprehensive unit tests  
**Includes:**
- Test all calculation methods
- Test DatabaseService operations
- Validate business logic
- Edge case testing
- Mock testing

**Estimated Effort:** 12-16 hours

---

#### 17. **Widget Tests**
**Proposed:** Test UI components  
**Includes:**
- Test all screens
- Test reusable widgets
- Navigation testing
- Form validation testing
- Error handling testing

**Estimated Effort:** 16-20 hours

---

#### 18. **State Management Upgrade**
**Current:** Widget-level state management  
**Proposed:** Implement proper state management  
**Options:**
- Provider package
- Riverpod
- GetX
- Bloc pattern

**Benefits:** Better scalability, easier testing

**Estimated Effort:** 20-24 hours

---

#### 19. **Code Documentation**
**Current:** Minimal documentation  
**Proposed:** Comprehensive code documentation  
**Includes:**
- JSDoc/Dart doc comments
- API documentation
- Architecture documentation
- Code examples
- Best practices guide

**Estimated Effort:** 6-8 hours

---

#### 20. **Performance Optimization**
**Proposed:** Optimize app performance  
**Areas:**
- Query optimization
- Lazy loading for large lists
- Memory management
- Database indexing
- UI rendering optimization

**Estimated Effort:** 10-14 hours

---

### Feature Enhancements by Phase

#### Phase 1 (MVP Enhancements)
- Member editing
- Search & filter
- Transaction history
- Settings/configuration

#### Phase 2 (Professional Features)
- Data export to CSV
- Database backup/restore
- Loan payment schedules
- Better reports

#### Phase 3 (Advanced Features)
- Charts & analytics
- Multi-language support
- Mobile responsiveness improvements
- Offline sync capability

#### Phase 4 (Enterprise Features)
- Multi-group management
- Role-based access control
- Advanced audit trail
- Integration capabilities

---

## Troubleshooting

### Common Issues & Solutions

#### Issue 1: App Won't Start

**Symptoms:** App crashes on launch  
**Solutions:**
1. Rebuild Hive adapters:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```
2. Clean build cache:
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```
3. Check Dart version compatibility
4. Try running on different device/emulator

---

#### Issue 2: Data Not Persisting

**Symptoms:** Data disappears after closing app  
**Solutions:**
1. Verify Hive initialization in `main.dart`
2. Check that `DatabaseService.init()` is called
3. Verify all models have Hive adapters
4. Check device storage permissions
5. Try clearing app cache and reinstalling

---

#### Issue 3: Calculation Errors

**Symptoms:** Incorrect totals or payouts  
**Solutions:**
1. Review calculation logic in `CalculationService`
2. Verify member savings calculations
3. Check loan principal + interest calculations
4. Validate data in Hive boxes
5. Test with known values to isolate issue

---

#### Issue 4: Performance Lag with Many Members

**Symptoms:** App slows down with large membership  
**Solutions:**
1. Implement pagination for member lists
2. Use lazy loading for transactions
3. Optimize Hive queries
4. Consider archiving old members
5. Implement list caching

---

#### Issue 5: Cannot Delete Member

**Symptoms:** Error when trying to delete  
**Solutions:**
1. Verify member has no active loans
2. Check app permissions
3. Ensure member exists in database
4. Try force refresh of member list
5. Restart app and retry

---

### Performance Optimization Tips

1. **Reduce List Sizes**
   - Implement pagination
   - Show only recent transactions
   - Archive historical data

2. **Optimize Database Queries**
   - Use indexed lookups where possible
   - Cache frequently used calculations
   - Avoid unnecessary list iterations

3. **Memory Management**
   - Dispose of large objects
   - Limit number of loaded members in memory
   - Clear cache periodically

4. **UI Optimization**
   - Use ListView.builder for large lists
   - Implement efficient rebuilds
   - Avoid unnecessary widget rebuilds

---

### Getting Help

#### Debug Information to Collect

When reporting issues, provide:
1. Flutter version: `flutter --version`
2. Device OS and version
3. Number of members/transactions
4. Steps to reproduce
5. Error messages/stack traces
6. Screenshots if relevant

#### Reporting Issues

1. Check existing documentation
2. Try troubleshooting steps
3. Test with minimal data
4. Isolate the issue
5. Document reproducible steps

---

## Appendix

### Useful Commands

```bash
# Get app info
flutter --version

# Check device connectivity
flutter devices

# Run with verbose logging
flutter run -v

# Build debug APK
flutter build apk

# Generate APK and install
flutter install

# Run tests
flutter test

# Generate documentation
dart doc
```

### File Structure Summary

```
ekibiina/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── member.dart
│   │   ├── saving.dart
│   │   └── loan.dart
│   ├── services/
│   │   ├── database_service.dart
│   │   └── calculation_service.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── members_screen.dart
│   │   ├── add_member_screen.dart
│   │   ├── savings_screen.dart
│   │   ├── loans_screen.dart
│   │   └── reports_screen.dart
│   └── widgets/
│       ├── member_tile.dart
│       ├── saving_tile.dart
│       └── loan_tile.dart
├── pubspec.yaml
└── README.md
```

### Key Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| hive | 2.2.3 | Local database |
| hive_flutter | 1.1.0 | Hive integration with Flutter |
| cupertino_icons | 1.0.8 | iOS-style icons |
| flutter_lints | 6.0.0 | Code quality |

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | March 23, 2026 | Initial MVP release |

---

## Contact & Support

For questions or issues:
1. Review this documentation
2. Check IMPLEMENTATION_STATUS.md
3. Review code comments
4. Debug using provided troubleshooting steps

Project maintained by the development team.

---

**End of Documentation**
