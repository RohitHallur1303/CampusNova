<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0ea5e9,100:6366f1&height=240&section=header&text=CampusNova&fontSize=64&fontColor=ffffff&fontAlignY=38&desc=Don%27t%20Just%20Complain.%20Track%20It%20Until%20It%27s%20Resolved.&descSize=20&descAlignY=60&animation=fadeIn" width="100%" alt="CampusNova Banner"/>

**"A better campus doesn't happen by ignoring problems. It happens when every problem gets heard, tracked, and resolved."**

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

![Java](https://img.shields.io/badge/Java-Backend-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![Spring MVC](https://img.shields.io/badge/Spring_MVC-Framework-6DB33F?style=for-the-badge&logo=spring&logoColor=white)
![Hibernate](https://img.shields.io/badge/Hibernate-ORM-59666C?style=for-the-badge&logo=hibernate&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Tomcat](https://img.shields.io/badge/Tomcat-Server-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)
![Status](https://img.shields.io/badge/Status-Active_Development-6366f1?style=for-the-badge)

</div>

---

## 🌍 The Problem

Campuses run on small things working properly: a projector, a water supply, a light, a clean corridor.

When one of them breaks, students usually know about it, but reporting it and following up is hard.

Most complaint handling today is:

- ❌ Informal (verbal, WhatsApp, word of mouth)
- ❌ Scattered, with no central place to register issues
- ❌ Untracked, so nobody knows what is pending
- ❌ Slow, with delays between students and administration

**The problem isn't identifying issues. It's managing them until they're resolved.**

---

## 💡 Our Philosophy

**Traditional Complaint Handling:**

```
Spot Problem → Tell Someone → Wait → No Tracking → Uncertain Resolution
```

**CampusNova:**

```
Spot Problem → Register Complaint → Get Complaint ID → Admin Reviews
→ Status Updated → Student Tracks Progress → Resolved
```

---

## 🚀 What is CampusNova?

CampusNova is a **web-based Campus Issue Reporting and Tracking System**. Students register complaints and follow their progress. Administrators get a dashboard to review, update, and manage every reported issue in one place.

Instead of asking *"Who do I tell?"*, students ask *"What's the status of my complaint?"*

---

## ✨ Features

### 👨‍🎓 For Students
- 📝 Register and log in securely
- 📢 Submit complaints with title, location, and description
- 🏷️ Choose a category: ⚡ Electrical · 🧹 Cleanliness · 🏫 Classroom · 💧 Water Supply · 📌 Other
- 🚦 Set priority: 🔵 Low · 🟡 Medium · 🔴 High
- 🆔 Receive a unique **Complaint ID**
- 🔎 Track the status of every complaint

### 🛠️ For Administrators
- 🔐 Dedicated admin login
- 📊 Dashboard with complaint statistics
- 📋 View all registered complaints
- 🔄 Update status: 🟡 Pending → 🔵 In Progress → 🟢 Resolved
- 🗑️ Delete invalid or duplicate complaints

---

## 🔄 How It Works

```mermaid
flowchart LR
    S([👨‍🎓 Student]) -->|Submits complaint| APP[CampusNova]
    APP -->|Stores with ID| DB[(MySQL)]
    AD([🛠️ Admin]) -->|Reviews & updates status| APP
    APP -->|Persists changes| DB
    DB -->|Latest status| APP
    APP -->|Tracks progress| S
```

---

## 🏗️ System Architecture

CampusNova follows a **layered MVC architecture** built on Spring MVC.

```mermaid
flowchart TB
    A[JSP Views] --> B[Auth Interceptor]
    B --> C[Controllers]
    C --> D[Services]
    D --> E[Repositories]
    E --> F[JPA / Hibernate]
    F --> G[(MySQL)]
```

**Core Design Principles**

- 🔐 **Session-Based Access** — Student and admin areas are protected by an interceptor
- 📋 **Centralized Management** — All complaints live in one database
- 🔄 **Status Tracking** — Students view progress, admins update it
- 🧩 **Modular Design** — Controller, service, repository, and model layers are independent

---

## 🧰 Tech Stack

| Layer | Technology |
|---|---|
| Backend | Java |
| Web Framework | Spring MVC |
| Frontend | JSP, HTML5, CSS3, JavaScript |
| ORM | JPA / Hibernate |
| Database | MySQL |
| Build Tool | Maven |
| Server | Apache Tomcat |

---

## 📁 Project Structure

```
CampusNova/
│
├── src/main/
│   ├── java/com/campuscare/
│   │   ├── config/          # Spring MVC & Hibernate configuration
│   │   ├── controller/      # Student, Admin & Complaint controllers
│   │   ├── model/           # Student & Complaint entities
│   │   ├── repository/      # Data access layer
│   │   ├── service/         # Business logic
│   │   └── interceptor/     # Session authentication checks
│   │
│   ├── resources/           # Application & database properties
│   │
│   └── webapp/WEB-INF/views/
│       ├── home.jsp
│       ├── student-login.jsp
│       ├── student-register.jsp
│       ├── complaint-form.jsp
│       ├── student-view.jsp
│       ├── admin-login.jsp
│       └── admin-dashboard.jsp
│
├── pom.xml                  # Maven dependencies
├── .gitignore
└── README.md
```

---

## 🗄️ Database

```sql
CREATE DATABASE campuscare_db;
```

Each complaint stores: **Complaint ID · Title · Category · Location · Priority · Description · Status**

---

## ⚙️ Getting Started

**1. Prerequisites:** Java JDK, IntelliJ IDEA, Apache Tomcat, MySQL Server, Maven, Git

**2. Clone the repository**

```bash
git clone https://github.com/RohitHallur1303/CampusNova.git
cd CampusNova
```

**3. Open in IntelliJ IDEA** and let Maven download dependencies.

**4. Configure the database**: create `campuscare_db`, then set your MySQL username and password in the project's database configuration.

**5. Configure Tomcat**: go to *Run → Edit Configurations → Tomcat Server → Local* and add the CampusNova artifact.

**6. Run** the Tomcat server and open:

```
http://localhost:8080/
```

> Use your actual context path if your Tomcat deployment has one.

---

## 🧪 Testing Checklist

| Functionality | Expected Behaviour |
|---|---|
| Student Registration | New account is created |
| Student Login | Student reaches the student view |
| Complaint Submission | Complaint is saved with a unique ID |
| Complaint Tracking | Current status is displayed |
| Admin Login | Admin reaches the dashboard |
| Status Update | Admin can change complaint status |
| Complaint Deletion | Selected complaint is removed |
| Logout | Session is ended |

---

## 🌱 Future Enhancements

- 📧 Email notifications for status updates
- 📷 Image attachments with complaints
- 🔍 Search and filtering
- 📊 Graphical analytics and reports
- 📱 Improved mobile responsiveness
- 🕒 Complaint history and activity log
- 🔔 Real-time notifications

---

## 🌍 Impact

- 🎯 **Better Communication** — A structured way to report campus problems
- 📋 **Organized Records** — Every complaint in one system
- ⏱️ **Easier Tracking** — Students and admins follow progress together
- 🏫 **Better Campus Management** — A systematic approach to everyday issues

---

## 🌎 Vision

We don't want campus complaints to disappear into conversations, messages, or paperwork.

We want every reported issue to have a **place**, an **identity**, and a **trackable status**.

---

## 👨‍💻 Developer

**Rohit Hallur**
B.Tech – Artificial Intelligence and Machine Learning
MIT Vishwaprayag University

[![GitHub](https://img.shields.io/badge/GitHub-RohitHallur1303-181717?style=for-the-badge&logo=github)](https://github.com/RohitHallur1303)

<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0ea5e9,100:6366f1&height=120&section=footer" width="100%" alt="footer"/>

</div>
