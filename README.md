<div align="center">

# 🏫 CampusNova

### Smart Campus Issue Reporting & Tracking System

*A better campus doesn't happen by ignoring problems. It happens when every problem gets heard, tracked, and resolved.*

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![Spring MVC](https://img.shields.io/badge/Spring_MVC-6DB33F?style=for-the-badge&logo=spring&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-007396?style=for-the-badge&logo=java&logoColor=white)
![Hibernate](https://img.shields.io/badge/Hibernate-59666C?style=for-the-badge&logo=hibernate&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-C71A36?style=for-the-badge&logo=apachemaven&logoColor=white)
![Tomcat](https://img.shields.io/badge/Tomcat-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)

![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=flat-square&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=flat-square&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black)
![Status](https://img.shields.io/badge/Status-Active-success?style=flat-square)

[Features](#-features) •
[Architecture](#-system-architecture) •
[Workflow](#-how-it-works) •
[Getting Started](#-getting-started) •
[Roadmap](#-roadmap)

</div>

---

## 📑 Table of Contents

- [The Problem](#-the-problem)
- [The CampusNova Approach](#-the-campusnova-approach)
- [Features](#-features)
- [How It Works](#-how-it-works)
- [System Architecture](#-system-architecture)
- [Project Structure](#-project-structure)
- [Database Design](#-database-design)
- [Application Routes](#-application-routes)
- [Tech Stack](#-tech-stack)
- [Getting Started](#-getting-started)
- [Testing](#-testing--validation)
- [Roadmap](#-roadmap)
- [Contributing](#-contributing)
- [Developer](#-developer)

---

## 🌍 The Problem

A campus is more than classrooms and buildings. It's a place where hundreds of students learn and grow every day. But when something goes wrong:

- A classroom projector stops working
- Water supply becomes irregular
- A corridor needs cleaning
- An electrical fault affects a laboratory

...students often know about the problem, but **reporting it and following up is hard.**

| ❌ Traditional Challenge | ✅ CampusNova Solution |
|---|---|
| Complaints sent through informal channels | Structured online complaint form |
| No central place to register issues | Single centralized platform |
| Hard to track progress | Complaint ID + live status tracking |
| No visibility into pending issues | Admin dashboard with statistics |
| Manual handling of many complaints | Database-driven management |
| Delayed communication | Direct student → admin pipeline |

> **The problem isn't just identifying issues. It's managing them until they are resolved.**

---

## 💡 The CampusNova Approach

```mermaid
flowchart LR
    subgraph Traditional
    A1[Identify Problem] --> A2[Inform Someone] --> A3[Wait] --> A4[No Tracking] --> A5[Uncertain Resolution]
    end
```

```mermaid
flowchart LR
    subgraph CampusNova
    B1[Identify Problem] --> B2[Register Complaint] --> B3[Generate Complaint ID] --> B4[Store in Database] --> B5[Admin Reviews] --> B6[Update Status] --> B7[Student Tracks Progress]
    end
```

**From informal reporting → to structured complaint management.**

---

## ✨ Features

### 👨‍🎓 Student Module

| Feature | Description |
|---|---|
| 📝 Registration | Create a student account |
| 🔐 Secure Login | Session-based authentication |
| 📢 Submit Complaint | Report campus issues with full details |
| 🏷️ Categorization | Choose from predefined categories |
| ⚡ Priority Selection | Mark urgency of the issue |
| 🆔 Complaint ID | Unique ID generated on submission |
| 🔎 Track Complaints | View all your complaints and their status |
| 🚪 Secure Logout | Session invalidation |

### 🛠️ Administrator Module

| Feature | Description |
|---|---|
| 🔐 Admin Login | Dedicated, protected admin access |
| 📊 Statistics | Overview of complaint counts by status |
| 📋 View All Complaints | Centralized list of every complaint |
| 🔄 Update Status | Move complaints through the workflow |
| 🗑️ Delete Complaints | Remove invalid or duplicate entries |
| 📈 Monitor Progress | Track resolution across the campus |
| 🚪 Secure Logout | Session invalidation |

### 🏷️ Complaint Categories

| Category | Examples |
|---|---|
| ⚡ Electrical | Faulty switches, lights, wiring |
| 🧹 Cleanliness | Unclean classrooms or corridors |
| 🏫 Classroom | Broken benches, projectors, boards |
| 💧 Water Supply | Water availability issues |
| 📌 Other | Any other campus-related issue |

### 🚦 Priority & Status

| Priority | | Status | Meaning |
|---|---|---|---|
| 🔵 Low | | 🟡 Pending | Waiting for action |
| 🟡 Medium | | 🔵 In Progress | Being handled |
| 🔴 High | | 🟢 Resolved | Issue fixed |

---

## 🔄 How It Works

### 🌐 Overall System Workflow

```mermaid
flowchart TD
    S([👨‍🎓 Student]) -->|Registers / Logs in| APP[CampusNova Web App]
    APP -->|Submits complaint| DB[(MySQL Database)]
    DB -->|Complaint stored with ID| APP
    APP -->|Shows Complaint ID| S
    AD([🛠️ Admin]) -->|Logs in| APP
    APP -->|Fetches complaints + stats| DB
    AD -->|Updates status / deletes| APP
    APP -->|Persists changes| DB
    DB -->|Updated status| APP
    APP -->|Student views progress| S
```

### 👨‍🎓 Student Workflow

```mermaid
flowchart TD
    A[Open CampusNova] --> B{Has account?}
    B -- No --> C[Register]
    C --> D[Login]
    B -- Yes --> D
    D --> E{Valid credentials?}
    E -- No --> D
    E -- Yes --> F[Student Dashboard]
    F --> G[Submit New Complaint]
    G --> H[Fill title, category, location, priority, description]
    H --> I[Complaint saved + ID generated]
    I --> J[View My Complaints]
    J --> K[Check Status: Pending / In Progress / Resolved]
    K --> L[Logout]
```

### 🛠️ Admin Workflow

```mermaid
flowchart TD
    A[Admin Login] --> B{Valid credentials?}
    B -- No --> A
    B -- Yes --> C[Admin Dashboard]
    C --> D[View Statistics]
    C --> E[View All Complaints]
    E --> F{Choose Action}
    F --> G[Update Status]
    F --> H[Delete Complaint]
    G --> I[(Database Updated)]
    H --> I
    I --> C
    C --> J[Logout]
```

### 🔁 Complaint Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Pending: Student submits
    Pending --> InProgress: Admin starts work
    InProgress --> Resolved: Issue fixed
    Pending --> Resolved: Quick fix
    Pending --> [*]: Deleted by admin
    InProgress --> [*]: Deleted by admin
    Resolved --> [*]
```

### 🔐 Authentication Sequence

```mermaid
sequenceDiagram
    actor U as User
    participant I as Auth Interceptor
    participant C as Controller
    participant S as Service
    participant R as Repository
    participant DB as MySQL

    U->>I: Request protected page
    alt No valid session
        I-->>U: Redirect to login
    else Valid session
        I->>C: Forward request
        C->>S: Call business logic
        S->>R: Query data
        R->>DB: SQL via Hibernate
        DB-->>R: Result
        R-->>S: Entities
        S-->>C: Processed data
        C-->>U: Render JSP view
    end
```

---

## 🏗️ System Architecture

CampusNova follows a **layered MVC architecture**.

```mermaid
flowchart TB
    subgraph Presentation["🎨 Presentation Layer"]
        JSP[JSP Views + HTML/CSS/JS]
    end
    subgraph Web["🌐 Web Layer"]
        INT[Auth Interceptor]
        CTRL[Controllers]
    end
    subgraph Business["⚙️ Business Layer"]
        SVC[Services]
    end
    subgraph Persistence["💾 Persistence Layer"]
        REPO[Repositories]
        ORM[JPA / Hibernate]
    end
    subgraph Data["🗄️ Data Layer"]
        MYSQL[(MySQL)]
    end

    JSP <--> INT
    INT --> CTRL
    CTRL --> SVC
    SVC --> REPO
    REPO --> ORM
    ORM --> MYSQL
```

### Core Design Principles

| Principle | Description |
|---|---|
| 🔐 **Session-Based Access** | Student and admin areas are protected via sessions and an interceptor |
| 📋 **Centralized Management** | All complaints live in one common database |
| 🔄 **Status Tracking** | Students check progress; admins update it |
| 🧩 **Separation of Concerns** | Controller, service, repository, and model layers are independent |
| 🗄️ **Database-Driven** | All data is persisted and retrieved through JPA/Hibernate |

---

## 📁 Project Structure

```
CampusNova/
│
├── 📂 src/
│   └── 📂 main/
│       │
│       ├── 📂 java/com/campuscare/
│       │   │
│       │   ├── 📂 config/          # Spring MVC, Hibernate & interceptor configuration
│       │   │
│       │   ├── 📂 controller/      # Handles HTTP requests & returns views
│       │   │   ├── StudentController
│       │   │   ├── AdminController
│       │   │   └── ComplaintController
│       │   │
│       │   ├── 📂 model/           # JPA entities mapped to DB tables
│       │   │   ├── Student
│       │   │   └── Complaint
│       │   │
│       │   ├── 📂 repository/      # Data access layer (Hibernate/JPA)
│       │   │
│       │   ├── 📂 service/         # Business logic layer
│       │   │
│       │   └── 📂 interceptor/     # Session-based authentication checks
│       │
│       ├── 📂 resources/           # Application & database properties
│       │
│       └── 📂 webapp/
│           ├── 📂 resources/       # Static assets (CSS, JS, images)
│           └── 📂 WEB-INF/
│               └── 📂 views/
│                   ├── home.jsp
│                   ├── student-login.jsp
│                   ├── student-register.jsp
│                   ├── complaint-form.jsp
│                   ├── student-view.jsp
│                   ├── admin-login.jsp
│                   └── admin-dashboard.jsp
│
├── 📄 pom.xml                      # Maven dependencies & build config
├── 📄 .gitignore
└── 📄 README.md
```

### 📦 Package Responsibilities

| Package | Responsibility |
|---|---|
| `config` | Application, view resolver, Hibernate, and interceptor setup |
| `controller` | Receives requests, calls services, selects views |
| `model` | Entity classes (`Student`, `Complaint`) |
| `repository` | Database operations via JPA/Hibernate |
| `service` | Business rules and orchestration |
| `interceptor` | Blocks unauthenticated access to protected routes |
| `views` | JSP pages rendered to the user |

---

## 🗄️ Database Design

**Database:** `campuscare_db`

```mermaid
erDiagram
    STUDENT ||--o{ COMPLAINT : submits

    STUDENT {
        int id PK
        string name
        string email
        string password
    }

    COMPLAINT {
        int complaint_id PK
        string title
        string category
        string location
        string priority
        string description
        string status
    }
```

### Complaint Fields

| Field | Description |
|---|---|
| Complaint ID | Unique identifier, generated on submission |
| Title | Short summary of the issue |
| Category | Electrical / Cleanliness / Classroom / Water Supply / Other |
| Location | Where the issue is located on campus |
| Priority | Low / Medium / High |
| Description | Detailed explanation |
| Status | Pending / In Progress / Resolved |

> 💡 Adjust the ER diagram to match your actual entity fields.

---

## 🧭 Application Routes

> Update these to match your controllers.

| Route | Method | Access | Purpose |
|---|---|---|---|
| `/` | GET | Public | Home page |
| `/student/register` | GET / POST | Public | Student registration |
| `/student/login` | GET / POST | Public | Student login |
| `/complaint/new` | GET / POST | Student | Submit complaint |
| `/student/complaints` | GET | Student | View own complaints |
| `/admin/login` | GET / POST | Public | Admin login |
| `/admin/dashboard` | GET | Admin | Dashboard + stats |
| `/admin/complaint/status` | POST | Admin | Update status |
| `/admin/complaint/delete` | POST | Admin | Delete complaint |
| `/logout` | GET | Authenticated | End session |

---

## 🧰 Tech Stack

| Layer | Technology |
|---|---|
| **Backend** | Java |
| **Web Framework** | Spring MVC |
| **Frontend** | JSP, HTML5, CSS3 |
| **Client-side** | JavaScript |
| **ORM** | JPA / Hibernate |
| **Database** | MySQL |
| **Build Tool** | Maven |
| **Server** | Apache Tomcat |
| **IDE** | IntelliJ IDEA |
| **Version Control** | Git & GitHub |

---

## ⚙️ Getting Started

### 1️⃣ Prerequisites

- ☕ Java JDK (8 or higher)
- 💻 IntelliJ IDEA
- 🐱 Apache Tomcat
- 🐬 MySQL Server & MySQL Workbench
- 📦 Maven
- 🔧 Git

### 2️⃣ Clone the Repository

```bash
git clone https://github.com/RohitHallur1303/CampusNova.git
cd CampusNova
```

### 3️⃣ Open in IntelliJ IDEA

1. Open IntelliJ IDEA and select the cloned `CampusNova` folder.
2. Let Maven download all dependencies.
3. Wait for indexing to finish.

### 4️⃣ Configure the Database

```sql
CREATE DATABASE campuscare_db;
```

Then update your MySQL credentials in the project's database configuration:

```properties
db.url=jdbc:mysql://localhost:3306/campuscare_db
db.username=your_username
db.password=your_password
```

> ⚠️ Never commit real credentials to GitHub. Keep them in a local config file listed in `.gitignore`.

### 5️⃣ Configure Tomcat

1. Go to **Run → Edit Configurations**.
2. Click **+** → **Tomcat Server → Local**.
3. Under **Deployment**, add the `CampusNova:war exploded` artifact.
4. Apply and save.

### 6️⃣ Run the Application

Start Tomcat, then open:

```
http://localhost:8080/
```

> If your deployment uses a context path, use `http://localhost:8080/<context-path>/`.

### 🛠️ Troubleshooting

| Problem | Fix |
|---|---|
| `Communications link failure` | Ensure MySQL is running and the port is correct |
| `Access denied for user` | Check DB username/password in config |
| `Unknown database` | Create `campuscare_db` first |
| 404 on all pages | Check Tomcat context path & artifact deployment |
| Dependencies not resolving | Reload Maven project in IntelliJ |

---

## 🧪 Testing & Validation

| # | Functionality | Expected Behaviour | Status |
|---|---|---|---|
| 1 | Student Registration | New account is created | ✅ |
| 2 | Student Login | Student reaches the student view | ✅ |
| 3 | Complaint Submission | Complaint saved in database | ✅ |
| 4 | Complaint ID | Unique ID is displayed | ✅ |
| 5 | Complaint Tracking | Current status is displayed | ✅ |
| 6 | Admin Login | Admin reaches dashboard | ✅ |
| 7 | Status Management | Admin can update status | ✅ |
| 8 | Complaint Deletion | Selected complaint is removed | ✅ |
| 9 | Unauthorized Access | Redirected to login page | ✅ |
| 10 | Logout | Session ended | ✅ |

---

## 🗺️ Roadmap

- [x] Student registration & login
- [x] Complaint submission with categories & priority
- [x] Complaint ID generation
- [x] Admin dashboard with statistics
- [x] Status update & deletion
- [x] Session-based authentication
- [ ] 📧 Email notifications on status change
- [ ] 📷 Image attachments for complaints
- [ ] 🔍 Search & filter complaints
- [ ] 📊 Graphical analytics & reports
- [ ] 📱 Fully responsive mobile UI
- [ ] 🕒 Complaint history & activity log
- [ ] 🔔 Real-time notifications
- [ ] 🔒 Password hashing (BCrypt) & role-based access
- [ ] 🐳 Docker support

---

## 🌍 Impact

| Area | Benefit |
|---|---|
| 🎯 Communication | Structured way for students to report problems |
| 📋 Records | All complaints in one organized system |
| ⏱️ Tracking | Everyone can follow progress |
| 📊 Administration | Dashboard to monitor and manage issues |
| 🏫 Campus Management | Systematic handling of everyday issues |

---

## 🤝 Contributing

Contributions are welcome!

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m "Add your feature"`
4. Push to the branch: `git push origin feature/your-feature`
5. Open a Pull Request

---

## 💎 Project Vision

> We don't want campus complaints to disappear into conversations, messages, or paperwork.
>
> We want every reported issue to have a **place**, an **identity**, and a **trackable status**.

*Because every campus problem deserves attention, and every student deserves to be heard.*

---

## 👨‍💻 Developer

<div align="center">

**Rohit Hallur**

B.Tech – Artificial Intelligence and Machine Learning
MIT Vishwaprayag University

[![GitHub](https://img.shields.io/badge/GitHub-RohitHallur1303-181717?style=for-the-badge&logo=github)](https://github.com/RohitHallur1303)

⭐ **If you found this project useful, consider giving it a star!** ⭐

**CampusNova** — *Making Campus Issue Management Smarter and Simpler.*

</div>
