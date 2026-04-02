# 🧬 GeneLink – Personalized Medical Portal

## 📌 Project Overview

GeneLink is a full-stack clinical management web application designed to bridge the gap between patient symptom reporting and doctor prescriptions.

The system allows:

* Patients to report symptoms online
* Doctors to review cases and prescribe medication
* Admins to manage users and monitor system activity

It uses a **hybrid database architecture**:

* Oracle Database → structured medical data
* MongoDB → system audit logs

---

## 🎯 Objectives

* Develop a web-based portal for patient-doctor interaction
* Enable secure symptom reporting and prescription tracking
* Provide a dashboard for doctors to manage patient cases
* Implement hybrid database (Oracle + MongoDB)
* Ensure data security and role-based access
* Automate the clinical workflow

---

## 🛠️ Tech Stack

### Frontend

* HTML5
* CSS3
* JavaScript
* AJAX

### Backend

* Java Servlets (Jakarta EE)
* JSP (JavaServer Pages)

### Server

* Apache Tomcat 10

### Database

* Oracle Database 21c (Main Data)
* MongoDB (Audit Logs)

### IDE

* Eclipse IDE

---

## ⚙️ Features

### 👤 Patient

* Register & login
* Report symptoms
* View prescriptions
* Search donors
* Register as donor

### 🩺 Doctor

* View pending patient cases
* Analyze symptoms
* Prescribe medication
* Update patient status

### 🛡️ Admin

* Manage users
* Delete users
* View system logs (MongoDB)

---

## 🧠 System Architecture

* MVC Pattern (Model-View-Controller)
* Role-based access control (Admin / Doctor / Patient)
* Hybrid database system
* Secure session management

---

## 🔄 Workflow

1. Patient registers & logs in
2. Patient submits symptoms
3. Doctor reviews pending cases
4. Doctor prescribes medication
5. System updates status
6. Patient views prescription

---

## 📁 Project Structure

```
src/
 ├── controller/      → Servlets (business logic)
 ├── util/            → Database connection
 ├── jsp files        → Frontend pages
```

---

## 🧩 Key Components

* **DBConnection.java** → Connects to Oracle DB
* **AilmentServlet.java** → Handles symptom submission
* **RegisterServlet.java** → User registration
* **PrescribeServlet.java** → Doctor prescriptions
* **DeleteUserServlet.java** → Admin controls

---

## 🔐 Security Features

* Role-based authentication
* Session management
* Controlled access to dashboards
* Secure database operations

---

## ▶️ How to Run

1. Clone the repository:

```
git clone https://github.com/your-username/GeneLink.git
```

2. Open in Eclipse

3. Configure Apache Tomcat

4. Setup Database:

* Oracle DB (update credentials in DBConnection.java)
* MongoDB running locally

5. Run the project on Tomcat

6. Open in browser:

```
http://localhost:8080/GeneLink
```

---

## 📸 Output

The application includes:

* Login & Registration pages
* Patient dashboard
* Doctor dashboard
* Admin control panel
* Donor registration form

(Refer to project report screenshots for UI)

---

## 🚀 Future Enhancements

* Email/SMS notifications
* AI-based symptom analysis
* Cloud deployment
* Mobile app integration

---

## 👩‍💻 Author

Bhavika Asrani

---

⭐ If you found this project useful, consider giving it a star!
