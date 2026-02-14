# CivicPulse - Smart Civic Issue Reporting & Management Platform

[![Java](https://img.shields.io/badge/Java-ED8B00?style=flat&logo=openjdk&logoColor=white)](https://www.java.com/)
[![JSP](https://img.shields.io/badge/JSP-007396?style=flat&logo=java&logoColor=white)](https://www.oracle.com/java/technologies/jspt.html)
[![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Servlets](https://img.shields.io/badge/Jakarta_Servlets-007396?style=flat&logo=java&logoColor=white)](https://jakarta.ee/specifications/servlet/)

## 📋 Table of Contents
- [Overview](#overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Installation & Setup](#installation--setup)
- [Database Schema](#database-schema)
- [User Roles](#user-roles)
- [How It Works](#how-it-works)
- [Screenshots](#screenshots)
- [Contributing](#contributing)
- [License](#license)

## 🌟 Overview

**CivicPulse** is a web-based civic issue reporting and management platform that connects citizens with municipal authorities. It provides a transparent, real-time complaint management system to improve urban governance and accountability.

The platform allows citizens to report issues like road damage, water leakage, electricity problems, garbage overflow, and other civic complaints. Admin departments can review complaints, assign them to officers, and track resolution efficiently.

### Why CivicPulse?

- **Faster Response**: Municipal authorities can respond to complaints quickly
- **Transparency**: Citizens can track the status of their complaints in real-time
- **Accountability**: Clear assignment and tracking of issues to responsible officers
- **Efficient Management**: District-wise auto-assignment of complaints to appropriate administrators
- **Data-Driven Decisions**: Dashboard analytics for better resource allocation

## ✨ Features

### For Citizens
- 🔐 User registration and authentication
- 📝 Report civic issues with detailed information
- 📍 Geo-location based issue reporting (latitude/longitude)
- 📷 Upload images of civic issues
- 📊 Track status of reported issues (Pending, In Progress, Resolved)
- 🗺️ District and location-based categorization

### For Administrators
- 👤 Admin registration with district assignment
- 📋 View all issues assigned to their district
- 🔄 Update issue status (Pending → In Progress → Resolved)
- 📈 Dashboard with statistics (total issues, pending, in progress, resolved)
- 🖼️ View uploaded images of reported issues
- 🎯 District-based automatic issue assignment

### Issue Categories
- 🚧 Road & Traffic Issues
- 💧 Water Supply & Leakage
- ⚡ Electricity & Street Lights
- 🗑️ Waste Management & Cleanliness
- 🏗️ Other Civic Issues

## 🛠️ Technology Stack

### Backend
- **Java Servlets** - Server-side logic and request handling
- **Jakarta EE** - Enterprise Java specifications
- **JDBC** - Database connectivity

### Frontend
- **JSP (JavaServer Pages)** - Dynamic web pages
- **HTML5/CSS3** - Modern responsive UI
- **JavaScript** - Client-side interactivity

### Database
- **MySQL** - Relational database management
- **MySQL Connector/J 9.0.0** - JDBC driver

### Server
- **Apache Tomcat** (or compatible Jakarta EE server)

## 📁 Project Structure

```
SustainableCites/
├── src/
│   └── main/
│       ├── java/
│       │   ├── controller/          # Servlet controllers
│       │   │   ├── AdminAllIssuesServlet.java
│       │   │   ├── AdminDashboardServlet.java
│       │   │   ├── AdminDashboardStatsServlet.java
│       │   │   ├── AdminLoginServlet.java
│       │   │   ├── AdminRegisterServlet.java
│       │   │   ├── CitizenDashboardServlet.java
│       │   │   ├── ImageServlet.java
│       │   │   ├── LoginServlet.java
│       │   │   ├── LogoutServlet.java
│       │   │   ├── RegisterServlet.java
│       │   │   ├── ReportIssueServlet.java
│       │   │   ├── TrackIssuesServlet.java
│       │   │   └── UpdateIssueStatusServlet.java
│       │   ├── dao/                 # Data Access Objects
│       │   │   ├── IssueDAO.java
│       │   │   └── UserDAO.java
│       │   ├── model/               # Data models
│       │   │   ├── Issue.java
│       │   │   └── User.java
│       │   └── util/                # Utility classes
│       │       └── DBConnection.java
│       └── webapp/                  # Web resources
│           ├── WEB-INF/
│           │   └── lib/
│           │       └── mysql-connector-j-9.0.0.jar
│           ├── index.jsp            # Landing page
│           ├── login.jsp            # Citizen login
│           ├── citizen_dashboard.jsp # Citizen dashboard
│           ├── admin_register.jsp   # Admin login/register
│           └── admin_dashboard.jsp  # Admin dashboard
├── build/                           # Compiled classes
└── .settings/                       # IDE settings
```

## 🚀 Installation & Setup

### Prerequisites
- Java Development Kit (JDK) 11 or higher
- Apache Tomcat 10.x or compatible Jakarta EE server
- MySQL Server 8.0 or higher
- IDE (Eclipse, IntelliJ IDEA, or NetBeans)

### Step 1: Clone the Repository
```bash
git clone <repository-url>
cd SustainableCites
```

### Step 2: Database Setup

1. Create a MySQL database:
```sql
CREATE DATABASE sustainablecites;
```

2. Create the required tables:

**Users Table:**
```sql
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

**Admin Table:**
```sql
CREATE TABLE admin (
    admin_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    district VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

**Issues Table:**
```sql
CREATE TABLE issues (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    category VARCHAR(50) NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    image_name VARCHAR(255),
    latitude DOUBLE,
    longitude DOUBLE,
    place VARCHAR(100),
    district VARCHAR(100),
    state VARCHAR(100),
    pincode VARCHAR(10),
    user_id INT,
    assigned_officer_id INT,
    status ENUM('Pending', 'In Progress', 'Resolved') DEFAULT 'Pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (assigned_officer_id) REFERENCES admin(admin_id)
);
```

### Step 3: Configure Database Connection

Update the database credentials in `src/main/java/util/DBConnection.java`:

```java
con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/sustainablecites", 
    "your_username",  // Replace with your MySQL username
    "your_password"   // Replace with your MySQL password
);
```

### Step 4: Configure Upload Directory

Create a directory for image uploads and update the path in `ReportIssueServlet.java`:

```java
private static final String UPLOAD_DIR = "C:/CivicPulseUploads";
```

For Linux/Mac:
```java
private static final String UPLOAD_DIR = "/var/www/civicpulse/uploads";
```

### Step 5: Deploy to Tomcat

1. Build the project in your IDE
2. Export as WAR file or copy the project to Tomcat's `webapps` directory
3. Start the Tomcat server
4. Access the application at: `http://localhost:8080/SustainableCites/`

## 💾 Database Schema

### Tables Overview

| Table | Purpose |
|-------|---------|
| `users` | Stores citizen user accounts |
| `admin` | Stores admin/officer accounts with district assignments |
| `issues` | Stores all reported civic issues with tracking information |

### Key Relationships
- Issues are linked to the reporting citizen via `user_id`
- Issues are auto-assigned to district admins via `assigned_officer_id`
- Status tracking: Pending → In Progress → Resolved

## 👥 User Roles

### Citizen
- Can register and login
- Report new civic issues
- Track status of their reported issues
- View issue details and history

### Administrator
- Register with district assignment
- Login to admin dashboard
- View all issues in their assigned district
- Update issue status
- View statistics and analytics
- Access uploaded images

## 🔄 How It Works

### 1. Citizen Reports an Issue
1. Citizen logs in to their dashboard
2. Fills out issue report form with:
   - Category (Road, Water, Electricity, Waste, Other)
   - Title and description
   - Location details (place, district, state, pincode)
   - Geo-coordinates (latitude/longitude)
   - Optional image upload
3. System auto-assigns issue to admin in the same district
4. Issue status set to "Pending"

### 2. Admin Reviews and Acts
1. Admin logs in to dashboard
2. Views all issues assigned to their district
3. Reviews issue details and uploaded images
4. Updates status:
   - "In Progress" - when work begins
   - "Resolved" - when issue is fixed

### 3. Citizen Tracks Progress
1. Citizen views their reported issues
2. Sees real-time status updates
3. Can view resolution timeline

## 📊 Key Features Explained

### Auto-Assignment Logic
- When a citizen reports an issue, the system searches for an admin in the same district
- If found, the issue is automatically assigned to that admin
- If no admin exists for that district, the issue remains unassigned (can be manually assigned later)

### Image Upload
- Citizens can attach photos of civic issues
- Images stored in filesystem with timestamp-based unique names
- Images served via dedicated ImageServlet for security

### Geo-Location
- Each issue captures latitude and longitude
- Enables precise location tracking
- Can be used for mapping and analytics

### Status Workflow
```
Pending → In Progress → Resolved
```

## 🖼️ Screenshots

### Landing Page (index.jsp)
- Hero section with platform overview
- Feature highlights
- Success stories and impact metrics

### Citizen Dashboard
- Report new issue form
- View reported issues
- Track status updates

### Admin Dashboard
- Statistics overview
- List of assigned issues
- Status management interface

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 Future Enhancements

- [ ] SMS/Email notifications for status updates
- [ ] Mobile app for easier reporting
- [ ] Interactive map view of all issues
- [ ] Priority levels for critical issues
- [ ] Analytics dashboard with charts
- [ ] Multilingual support
- [ ] Integration with municipal databases
- [ ] Citizen feedback and rating system
- [ ] Export reports to PDF/Excel

## 🐛 Known Issues

- Database credentials are hardcoded (should use configuration file)
- No password encryption (should use bcrypt or similar)
- Upload directory is fixed (should be configurable)
- DAO classes are empty (business logic is in servlets)

## 📄 License

This project is open source and available for educational purposes.

## 📧 Contact

For questions or support, contact: support@civicpulse.in

---

**Made with ❤️ for better civic governance and smart cities**
