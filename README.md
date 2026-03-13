Room Reservation System

A web-based Room Reservation System developed using Java, JSP, Servlets, and MySQL.  
This system allows users to manage room bookings, reservations, billing, and user authentication.

🚀 Features

- User login and authentication
- Add new room reservations
- Update reservation details
- Delete reservations
- View room availability
- Generate reservation bills
- Manage room and user data

🛠 Technologies Used

- Java
- JSP (Java Server Pages)
- Servlets
- HTML / CSS
- MySQL Database
- Maven Project Structure

Works with:

- :contentReference[oaicite:1]{index=1}
- :contentReference[oaicite:2]{index=2}
- :contentReference[oaicite:3]{index=3}

📂 Project Structure

room-reservation
│
├── src/main/java/com/icbt
│ ├── controller
│ ├── dao
│ ├── model
│ ├── service
│ └── util
│
├── src/main/resources
│
├── src/main/webapp
│ ├── css
│ ├── common
│ └── jsp pages
│
├── src/main/database
│ ├── reservation_db_users.sql
│ ├── reservation_db_rooms.sql
│ ├── reservation_db_reservations.sql
│ └── reservation_db_bills.sql
│
└── pom.xml

🏗️ System Architecture

The application follows a 3-Tier MVC Architecture:

1.Presentation Layer (View)

-JSP Pages
-User Interface

2.Controller Layer

Servlets handling HTTP requests

3.Business Logic Layer

Service classes implementing business rules

4.Data Access Layer

DAO classes interacting with MySQL database

5.Database

MySQL Workbench designed schema
