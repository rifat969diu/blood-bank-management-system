cd "c:\Users\HP\Downloads\Blood-Bank-Management-System-master\Blood-Bank-Management-System-master\BloodBankManagementSystem" ; cmd.exe /c "java -cp build\classes;lib\jcalendar-1.4.jar;lib\mysql-connector-j-8.1.0.jar splash"cd "c:\Users\HP\Downloads\Blood-Bank-Management-System-master\Blood-Bank-Management-System-master\BloodBankManagementSystem" ; cmd.exe /c "java -cp build\classes;lib\jcalendar-1.4.jar;lib\mysql-connector-j-8.1.0.jar splash"# Blood Bank Management System

A comprehensive **Java-based Swing GUI application** for managing blood bank operations including donor management, blood inventory tracking, and stock transactions. Built as a college project with NetBeans and MySQL.

## 📋 Features

### Admin Dashboard
- ✅ View all donor records with search by blood group and location
- ✅ Add new donor information (name, blood group, contact, address)
- ✅ Update existing donor details
- ✅ Delete donor records
- ✅ Manage blood stock (increase/decrease quantities)
- ✅ View complete blood inventory
- ✅ Print donor and stock reports

### User Dashboard  
- ✅ View donor records (read-only)
- ✅ Search donors by blood group
- ✅ Search donors by location
- ✅ View blood stock availability

### Database Features
- ✅ Secure login system (Admin & User roles)
- ✅ Automatic timestamps for all records
- ✅ Blood stock tracking for 8 blood types (A+, A-, B+, B-, AB+, AB-, O+, O-)
- ✅ Donation history tracking
- ✅ Blood request management
- ✅ Stock transaction logs

## 🛠️ Technology Stack

| Component | Technology |
|-----------|-----------|
| **Language** | Java SE 24.0.1 |
| **GUI Framework** | Swing (JFrame, JTable, JPanel) |
| **Database** | MySQL 5.7+ / MariaDB 10.4+ |
| **Build System** | Apache Ant (NetBeans) |
| **JDBC Driver** | mysql-connector-j 8.1.0 |
| **Date Picker** | jcalendar 1.4 |
| **Layout Manager** | AbsoluteLayout (Custom) |

## 📦 System Requirements

- **Java**: JDK 20 or higher (tested with Java 24.0.1)
- **Database**: MySQL 5.7+ or MariaDB 10.4+
- **RAM**: 512 MB minimum
- **Disk Space**: 100 MB
- **OS**: Windows 7+, macOS, Linux

## 🚀 Installation & Setup

### 1. Prerequisites
Ensure you have installed:
- Java Development Kit (JDK 20+)
- MySQL Server or XAMPP (includes MariaDB)

### 2. Clone the Repository
```bash
cd Blood-Bank-Management-System
```

### 3. Database Setup
Navigate to the project directory and run:
```bash
cd BloodBankManagementSystem
c:\xampp\mysql\bin\mysql -u root < setup.sql
```

This creates:
- Database: `blood_bank`
- 9 tables (including 2 views)
- Default admin account: `admin` / `admin123`
- Default user account: `user` / `user123`
- Sample donor data and blood stock initialization

### 4. Compile the Project
```bash
javac -d build\classes -cp "lib\jcalendar-1.4.jar;lib\mysql-connector-j-8.1.0.jar" @sources.txt
```

### 5. Run the Application
```bash
java -cp build\classes;lib\jcalendar-1.4.jar;lib\mysql-connector-j-8.1.0.jar splash
```

## 🔐 Default Login Credentials

### Admin Account
- **Username**: `admin`
- **Password**: `admin123`
- **Access**: Full system access (add, edit, delete donors; manage stock)

### User Account
- **Username**: `user`
- **Password**: `user123`
- **Access**: Read-only (view donors, search, view stock)

## 📁 Project Structure

```
BloodBankManagementSystem/
├── src/
│   ├── addNewDonor.java              # Add new donor form
│   ├── allDonarDetails.java           # View all donors table
│   ├── updateDetailsDonor.java        # Update donor information
│   ├── deleteDonor.java               # Delete donor records
│   ├── searchBloodDonarGroup.java     # Search by blood group
│   ├── searchBloodDonarLocation.java  # Search by location
│   ├── home.java                      # Admin dashboard
│   ├── homeUser.java                  # User dashboard
│   ├── stockDetails.java              # View blood inventory
│   ├── stockIncrease.java             # Add blood units
│   ├── stockDecrease.java             # Remove blood units
│   ├── Login.java                     # Admin login
│   ├── UserLogin.java                 # User login
│   ├── AdminRegister.java             # Admin registration
│   ├── UserRegister.java              # User registration
│   ├── UserorAdmin.java               # Role selection screen
│   ├── splash.java                    # Startup loading screen
│   ├── Project/
│   │   └── ConnectionProvider.java    # Database connection class
│   ├── net/proteanit/sql/
│   │   └── DbUtils.java              # ResultSet to TableModel converter
│   └── org/netbeans/lib/awtextra/
│       ├── AbsoluteLayout.java       # Custom layout manager
│       └── AbsoluteConstraints.java  # Layout constraints
├── build/classes/                     # Compiled .class files
├── lib/
│   ├── jcalendar-1.4.jar             # Date picker component
│   └── mysql-connector-j-8.1.0.jar   # JDBC MySQL driver
├── setup.sql                          # Database initialization script
├── nbproject/                         # NetBeans project configuration
└── README.md                          # This file
```

## 🗄️ Database Schema

### Tables
1. **login** - Admin accounts (id, userName, pass, created_at)
2. **userlogin** - User accounts (id, userName, pass, usertype, created_at)
3. **donor** - Donor information (donorId, name, fatherName, motherName, dateOfBirth, gender, phoneNumber, bloodGroup, location, email, address, city, state, etc.)
4. **stock** - Blood inventory (stockId, bloodGroup, quantity, location, lastUpdated)
5. **donation_history** - Donation records (donationId, donorId, bloodGroup, quantityDonated, donationDate, nextDonationDate, status)
6. **blood_request** - Blood requests (requestId, bloodGroup, quantity, location, hospitalName, patientName, purpose, requestDate, status)
7. **stock_transaction** - Transaction logs (transactionId, bloodGroup, transactionType, quantity, reason, transaction_date)

### Views
- **donor_count_by_blood_group** - Count of donors by blood type
- **stock_status** - Stock level classification (Critical/Low/Medium/High)

## 🎮 Navigation & Features

### Admin Features
1. **File Menu**
   - Add New Donor → Form to add new donor
   - Update Details of Donor → Search and update donor info
   - Delete Donor → Search and delete donor record
   - All Donor Details → View table of all donors

2. **Search Menu**
   - Search Blood Donor by Group → Filter by blood type
   - Search Blood Donor by Location → Filter by location

3. **Stock Menu**
   - View Stock Details → Current blood inventory
   - Increase Stock → Add blood units
   - Decrease Stock → Remove blood units
   - Print Reports

4. **Logout** → Return to role selection

### User Features
- View all donors (read-only)
- Search by blood group
- Search by location
- View stock availability

### Back Button Navigation
All content screens include **"Back"** buttons for easy navigation back to the home dashboard.

## 🐛 Troubleshooting

### Issue: "Table 'blood_bank.login' doesn't exist"
**Solution**: Run the database setup script:
```bash
c:\xampp\mysql\bin\mysql -u root < setup.sql
```

### Issue: "Connection refused to database"
**Solution**: 
1. Verify MySQL is running: `Get-Process mysqld`
2. Check connection string in `Project/ConnectionProvider.java`
3. Ensure default database credentials (username: `root`, password: empty)

### Issue: "Cannot find symbol: class DbUtils"
**Solution**: Ensure `net/proteanit/sql/DbUtils.java` exists in src/ directory. It's a custom helper class for ResultSet conversion.

## 📝 Sample Data

**Default Donors** (initialized in database):
- John Doe (O+ blood group, Mumbai)
- Sarah Khan (A+ blood group, Delhi)
- Raj Patel (B+ blood group, Bangalore)

**Blood Stock** (all initialized at 0):
- A+, A-, B+, B-, AB+, AB-, O+, O-

## 🔧 Development Notes

- **GUI Framework**: Swing with custom AbsoluteLayout
- **Connection Pattern**: Singleton-like ConnectionProvider.getCon()
- **Compiled Target**: Java 20 (javac.source=20, javac.target=20)
- **Compilation**: Uses argument file @sources.txt for classpath management

## 📄 License

This is a college project. Feel free to use for educational purposes.

## 👨‍💻 Author

**First College Project**  
Blood Bank Management System  
Built with Java Swing and MySQL

## 📞 Support

For issues or questions:
1. Check the troubleshooting section above
2. Verify all dependencies are installed
3. Ensure database is properly initialized
4. Review the setup.sql file for schema details

---

**Last Updated**: April 20, 2026  
**Status**: ✅ Fully Functional  
**Features**: Complete with back button navigation

