<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0ea5e9,100:6366f1&height=240&section=header&text=CampusNova&fontSize=64&fontColor=ffffff&fontAlignY=38&desc=Making%20Campus%20Issue%20Reporting%20Smarter%2C%20Simpler%2C%20and%20More%20Organized.&descSize=18&descAlignY=60&animation=fadeIn" width="100%" alt="CampusNova Banner"/>

**"A better campus doesn't happen by ignoring problems. It happens when every problem gets heard, tracked, and resolved."**

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

![Java](https://img.shields.io/badge/Java-Backend-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![Spring MVC](https://img.shields.io/badge/Spring_MVC-Framework-6DB33F?style=for-the-badge&logo=spring&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-Views-007396?style=for-the-badge&logo=java&logoColor=white)
![Hibernate](https://img.shields.io/badge/Hibernate-ORM-59666C?style=for-the-badge&logo=hibernate&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Tomcat](https://img.shields.io/badge/Tomcat-Server-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)
![Status](https://img.shields.io/badge/Status-Active_Development-6366f1?style=for-the-badge)

</div>

---

## 🌍 The Problem

A campus is more than classrooms, laboratories, and buildings.

It is a place where hundreds of students interact, learn, and grow every day.

But what happens when something goes wrong?

- A classroom projector stops working.
- The water supply becomes irregular.
- A corridor needs cleaning.
- An electrical issue affects a laboratory.

Students may know about these problems, but reporting them and following up is not always easy.

Traditional complaint management often faces challenges such as:

- ❌ Complaints being reported through informal communication.
- ❌ No centralized place to register campus issues.
- ❌ Difficulty tracking complaint progress.
- ❌ Lack of visibility into pending complaints.
- ❌ Manual management of multiple complaints.
- ❌ Delays in communication between students and administration.

**The problem isn't just identifying issues. It's managing them properly until they are resolved.**

---

## 💡 Our Philosophy

**Traditional Complaint Management:**

```text
Identify a Problem
       ↓
Inform Someone
       ↓
Wait for a Response
       ↓
No Clear Tracking
       ↓
Uncertain Resolution
```

**CampusNova:**

```text
Identify a Problem
       ↓
Register a Complaint
       ↓
Generate Complaint ID
       ↓
Store in Database
       ↓
Admin Reviews Complaint
       ↓
Update Complaint Status
       ↓
Student Tracks Progress
```

**From informal reporting to structured complaint management.**

---

## 🚀 What is CampusNova?

CampusNova is a web-based **Campus Issue Reporting and Tracking System** designed to simplify communication between students and campus administration.

It provides a centralized platform where students can register campus-related complaints, track their progress, and receive a clearer view of complaint status.

Administrators get a dedicated dashboard to view complaints, monitor statistics, update complaint statuses, and manage reported issues.

Instead of handling complaints through scattered communication, CampusNova brings the process into one organized system.

### 🎯 Our Main Goal

To make campus issue management more accessible, transparent, and organized for both students and administrators.

---

## 👨‍🎓 Student Experience

Students are the primary users who report campus-related issues.

Through CampusNova, students can:

- 📝 Register an account.
- 🔐 Log in securely.
- 📢 Submit campus complaints.
- 🏷️ Select complaint categories.
- ⚡ Set complaint priority.
- 🆔 Receive a complaint ID after submission.
- 🔎 View and track their complaints.
- 🚪 Log out securely.

### Complaint Categories

| Category | Example |
| --- | --- |
| ⚡ Electrical | Faulty switches or lights |
| 🧹 Cleanliness | Unclean classrooms or corridors |
| 🏫 Classroom | Classroom maintenance issues |
| 💧 Water Supply | Water availability problems |
| 📌 Other | Any other campus-related issue |

### Complaint Priority

- 🔵 Low
- 🟡 Medium
- 🔴 High

---

## 🛠️ Administrator Experience

Administrators manage complaints through a dedicated dashboard.

The admin module provides:

- 🔐 Administrator login.
- 📊 Complaint statistics.
- 📋 View all registered complaints.
- 🔄 Update complaint status.
- 🗑️ Delete complaints.
- 📈 Monitor complaint progress.
- 🚪 Admin logout.

### Complaint Status

| Status | Meaning |
| --- | --- |
| 🟡 Pending | Complaint is waiting for action |
| 🔵 In Progress | Complaint is being handled |
| 🟢 Resolved | Complaint has been resolved |

The dashboard provides a centralized view of complaint activity, helping administrators manage reported issues more efficiently.

---

## 🔄 How CampusNova Works

CampusNova follows a simple workflow connecting students, administrators, and the database.

### 🌐 Overall System Workflow

```mermaid
flowchart TD
    A([Start]) --> B[CampusNova Home Page]
    B --> C{Choose User}

    C -->|Student| D[Student Registration / Login]
    C -->|Administrator| E[Admin Login]

    D --> F[Student Dashboard]
    F --> G[Submit Complaint]
    G --> H[Save Complaint in MySQL]
    H --> I[Generate Complaint ID]
    I --> J[Track Complaint]

    E --> K[Admin Dashboard]
    K --> L[View Complaints]
    L --> M[Update Status / Delete]
    M --> N[Update Database]

    N --> O[Student Views Updated Status]
    J --> P([End])
    O --> P
```

### 👨‍🎓 Student Workflow

```mermaid
flowchart TD
    A([Student]) --> B[Open CampusNova]
    B --> C{Registered?}
    C -->|No| D[Student Registration]
    D --> E[Student Login]
    C -->|Yes| E
    E --> F{Valid Credentials?}
    F -->|No| E
    F -->|Yes| G[Student View]
    G --> H{Choose Action}
    H -->|Submit Complaint| I[Enter Complaint Details]
    I --> J[Submit Complaint]
    J --> K[(MySQL Database)]
    K --> L[Generate Complaint ID]
    L --> M[View Submission Details]
    H -->|Track Complaint| N[View Complaint Status]
    M --> O[Logout]
    N --> O
    O --> P([End])
```

### 🛠️ Admin Workflow

```mermaid
flowchart TD
    A([Administrator]) --> B[Admin Login]
    B --> C{Valid Credentials?}
    C -->|No| B
    C -->|Yes| D[Admin Dashboard]
    D --> E[View Complaint Statistics]
    E --> F[View All Complaints]
    F --> G{Select Operation}
    G -->|Update Status| H[Change Complaint Status]
    H --> I[(Update MySQL Database)]
    G -->|Delete Complaint| J[Delete Selected Complaint]
    J --> I
    I --> K[Refresh Complaint Dashboard]
    K --> F
    F --> L[Logout]
    L --> M([End])
```

---

## 🏗️ System Architecture

CampusNova follows a layered Java web application architecture.

The application connects the frontend, Spring MVC request handling, application logic, persistence layer, and MySQL database.

```mermaid
flowchart TD
    A["👨‍🎓 Student / 🛠️ Admin"] --> B["Presentation Layer"]
    B --> C["JSP + HTML + CSS + JavaScript"]
    C --> D["Spring MVC Controller Layer"]
    D --> E["Application Logic"]
    E --> F["JPA / Hibernate"]
    F --> G[("MySQL Database")]

    G --> F
    F --> E
    E --> D
    D --> C
```

### Core Design Principles

**🔐 Session-Based Access**
Student and administrator areas use session-based authentication to control access.

**📋 Centralized Complaint Management**
Complaint information is maintained in a common database.

**🔄 Status Tracking**
Students can check complaint progress, while administrators can update complaint statuses.

**🧩 Modular Application Design**
The application separates web pages, request handling, configuration, and persistence responsibilities.

**🗄️ Database-Driven Operations**
Complaint information is stored and retrieved through the application's database layer.

---

## 🧰 Technology Stack

| Layer | Technology |
| --- | --- |
| Backend | Java |
| Web Framework | Spring MVC |
| Frontend | JSP, HTML5, CSS3 |
| Client-side Logic | JavaScript |
| ORM / Persistence | JPA / Hibernate |
| Database | MySQL |
| Build Tool | Maven |
| Application Server | Apache Tomcat |
| IDE | IntelliJ IDEA |
| Version Control | Git & GitHub |

---

## 📁 Project Structure

CampusNova follows a Maven-based Java web application structure.

The project separates Java source code, application configuration, JSP views, and static frontend resources.

```text
CampusNova/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── campuscare/
│       │           ├── config/          # Application configuration
│       │           ├── controller/      # Student, Admin & Complaint controllers
│       │           ├── model/           # Student & Complaint entities
│       │           ├── repository/      # Data access components
│       │           ├── service/         # Business logic components
│       │           └── interceptor/     # Authentication interceptor
│       │
│       ├── resources/                   # Application configuration files
│       │
│       └── webapp/
│           └── WEB-INF/
│               └── views/
│                   ├── home.jsp
│                   ├── student-login.jsp
│                   ├── student-register.jsp
│                   ├── complaint-form.jsp
│                   ├── student-view.jsp
│                   ├── admin-login.jsp
│                   └── admin-dashboard.jsp
│
├── pom.xml
├── .gitignore
└── README.md
```

*Note: This is a logical representation. Replace illustrative component names with the exact filenames from the final source code.*

---

## 🗄️ Database

CampusNova uses **MySQL** as its relational database management system.

Development database:

```sql
CREATE DATABASE campuscare_db;
```

The database supports student authentication and complaint management.

### Complaint Data

The complaint submission process captures information such as:

- Complaint ID
- Title
- Category
- Location
- Priority
- Description
- Status

This information allows complaints to be stored, retrieved, displayed, and managed through the application.

---

## ⚙️ Getting Started

Want to run CampusNova on your local machine? Follow these steps.

### 1. Prerequisites

Install the following:

- Java JDK
- IntelliJ IDEA
- Apache Tomcat
- MySQL Server
- MySQL Workbench
- Maven
- Git

### 2. Clone the Repository

```bash
git clone https://github.com/RohitHallur1303/CampusNova.git
cd CampusNova
```

### 3. Open the Project

1. Open IntelliJ IDEA.
2. Select the cloned CampusNova folder.
3. Allow Maven to download dependencies.
4. Wait for project indexing to complete.

### 4. Configure the Database

Open MySQL Workbench and execute:

```sql
CREATE DATABASE campuscare_db;
```

Configure your MySQL username, password, and connection settings in the project's database configuration.

Make sure the database credentials match your local MySQL setup.

### 5. Configure Tomcat

1. Open Run/Debug Configurations.
2. Select Apache Tomcat.
3. Configure the application deployment artifact.
4. Apply the configuration.

### 6. Run CampusNova

Start the Tomcat server and open the application in your browser.

```text
http://localhost:8080/
```

Use the actual application context path if your Tomcat deployment is configured with one.

---

## 🧪 Testing & Validation

The following functionalities can be checked during manual testing:

| Functionality | Expected Behaviour |
| --- | --- |
| Student Registration | New student account is registered |
| Student Login | Student can access the student view |
| Complaint Submission | Complaint is saved in the database |
| Complaint ID | Unique complaint identifier is displayed |
| Complaint Tracking | Complaint status is displayed |
| Admin Login | Administrator accesses dashboard |
| Status Management | Administrator updates complaint status |
| Complaint Deletion | Selected complaint is deleted |
| Logout | User session is ended |

---

## 🌱 Future Enhancements

CampusNova is designed as a foundation that can be extended with additional features.

Potential future improvements include:

- 📧 Email notifications for complaint updates.
- 📷 Image attachments with complaint submissions.
- 🔍 Advanced complaint filtering and searching.
- 📊 Graphical analytics and reports.
- 📱 Improved mobile responsiveness.
- 🕒 Complaint history and activity tracking.
- 🔔 Real-time status notifications.

---

## 🌍 Impact

**🎯 Better Communication**
Provides students with a structured way to communicate campus-related problems.

**📋 Organized Complaint Records**
Maintains complaints in a centralized system.

**⏱️ Easier Tracking**
Helps students and administrators follow complaint progress.

**📊 Improved Administration**
Provides administrators with a dashboard to monitor and manage complaints.

**🏫 Better Campus Management**
Supports a more systematic approach to handling everyday campus issues.

---

## 💎 Project Vision

We don't want campus complaints to disappear into conversations, messages, or paperwork.

We want every reported issue to have a place, an identity, and a trackable status.

CampusNova aims to make campus issue management more transparent, organized, and accessible.

**Because every campus problem deserves attention, and every student deserves to be heard.**

---

## 👨‍💻 Developer

**Rohit Hallur**

B.Tech – Artificial Intelligence and Machine Learning
MIT Vishwaprayag University

### 🔗 Project Repository

[🚀 Explore CampusNova on GitHub](https://github.com/RohitHallur1303/CampusNova)

<div align="center">

**CampusNova**
<br>
Making Campus Issue Management Smarter and Simpler.

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0ea5e9,100:6366f1&height=120&section=footer" width="100%" alt="footer"/>

</div>
