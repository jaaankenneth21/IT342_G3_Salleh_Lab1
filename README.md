# 🌿 EcoQuest

EcoQuest is a full-stack web application that encourages users to adopt eco-friendly habits by completing environmental challenges and earning eco points. Users can register, log in, track their points, and manage their profile.

---

## 🛠 Technologies Used

### Backend
| Technology | Purpose |
|---|---|
| Java 17 | Programming language |
| Spring Boot 3.2 | Backend framework |
| Spring Security | Authentication & authorization |
| JSON Web Token (JWT) | Stateless auth tokens |
| Spring Data JPA / Hibernate | ORM & database operations |
| BCrypt | Password encryption |
| MySQL 8+ | Relational database |
| Maven | Dependency management & build tool |

### Frontend (Web)
| Technology | Purpose |
|---|---|
| React 18 | UI framework |
| Vite | Frontend build tool |
| React Router v6 | Client-side routing |
| Axios | HTTP client for API calls |
| React Context API | Global auth state management |
| CSS3 | Custom styling |

### Mobile
| Technology | Purpose |
|---|---|
| React Native | Cross-platform mobile framework |
| Expo | Mobile development toolchain |
| React Navigation | Mobile screen navigation |
| Axios | API calls to backend |
| AsyncStorage | JWT token persistence |

---

## 📁 Project Structure

```
ecoquest/
├── backend/                   ← Spring Boot REST API
│   ├── pom.xml
│   └── src/main/java/com/ecoquest/
│       ├── config/            ← Security configuration
│       ├── controller/        ← REST controllers
│       ├── dto/               ← Request/Response objects
│       ├── entity/            ← JPA entities
│       ├── repository/        ← Database repositories
│       ├── security/          ← JWT filter & utility
│       └── service/           ← Business logic
├── frontend/                  ← React web app
│   └── src/
│       ├── components/        ← Reusable components
│       ├── context/           ← Auth context
│       ├── pages/             ← Page components
│       └── services/          ← Axios API service
├── mobile/                    ← React Native mobile app
├── database/
│   └── schema.sql             ← MySQL schema
└── README.md
```


## 🗄️ Database Setup

1. Open **MySQL Workbench** and connect to your local instance
2. Run the following SQL to create the database:
```sql
CREATE DATABASE ecoquest_db;
```
3. Open `database/schema.sql` in Workbench and execute it (⚡ lightning bolt)
4. Verify that the `users` table appears under `ecoquest_db` in the Schemas panel

---

## 🚀 Steps to Run the Backend

### 1. Configure Database Credentials
Open `backend/src/main/resources/application.properties` and update:
```properties
spring.datasource.username=root
spring.datasource.password=YOUR_MYSQL_PASSWORD
```

### 2. Run the Backend
```bash
cd backend
mvn spring-boot:run
```
> On Windows, if `mvn` is not recognized use the full path:
> `C:\apache-maven-3.9.12\bin\mvn spring-boot:run`

### 3. Verify
Wait until you see:
```
Started EcoQuestApplication on port 8080
```
The backend API is now running at: **http://localhost:8080**

---

## 🌐 Steps to Run the Web App

> Make sure the backend is already running first!

```bash
cd frontend
npm install
npm run dev
```

Open your browser and go to: **http://localhost:5173**

You should see the EcoQuest Login page. Click **"Create one"** to register and start using the app.

---

## 📱 Steps to Run the Mobile App

> Make sure the backend is already running first!

### 1. Install Expo CLI
```bash
npm install -g expo-cli
```

### 2. Update the API Base URL
Open `mobile/src/services/api.js` and set your machine's local IP address:
```js
const API_BASE_URL = 'http://YOUR_LOCAL_IP:8080/api';
```
> Find your IP with `ipconfig` (Windows) or `ifconfig` (Mac/Linux)

### 3. Run the Mobile App
```bash
cd mobile
npm install
npx expo start
```

### 4. View on Device
- **Physical device**: Download the **Expo Go** app → scan the QR code in the terminal
- **Emulator**: Press `a` for Android emulator or `i` for iOS simulator

---

## 📡 API Endpoints

### Base URL
```
http://localhost:8080/api
```

### Auth Endpoints (Public)

| Method | Endpoint | Description | Request Body |
|---|---|---|---|
| `POST` | `/auth/register` | Register a new user | `{ name, email, password }` |
| `POST` | `/auth/login` | Login and receive JWT token | `{ email, password }` |

#### Example: Register
```json
POST /api/auth/register
{
  "name": "Jane Doe",
  "email": "jane@example.com",
  "password": "secret123"
}
```

#### Example: Login Response
```json
{
  "token": "eyJhbGciOiJIUzI1NiJ9...",
  "name": "Jane Doe",
  "email": "jane@example.com",
  "points": 0
}
```

---

### User Endpoints (Protected — requires JWT)

> Include this header in all requests:
> `Authorization: Bearer <your_jwt_token>`

| Method | Endpoint | Description | Request Body |
|---|---|---|---|
| `GET` | `/user/profile` | Get current user's profile | None |
| `PUT` | `/user/profile` | Update user's name | `{ name }` |

#### Example: Get Profile Response
```json
{
  "id": 1,
  "name": "Jane Doe",
  "email": "jane@example.com",
  "points": 0
}
```

---

## 🔐 How Authentication Works

```
1. User registers or logs in
2. Backend validates credentials
3. Backend returns a JWT token (valid 24 hours)
4. Frontend stores token in localStorage (web) or AsyncStorage (mobile)
5. Every protected request includes: Authorization: Bearer <token>
6. Backend JwtAuthFilter validates the token on each request
7. If token is invalid or expired → 401 Unauthorized → redirect to login
```

---

## 👤 Default User Entity

| Field | Type | Description |
|---|---|---|
| `id` | Long | Auto-generated primary key |
| `name` | String | User's full name |
| `email` | String | Unique email address |
| `password` | String | BCrypt-hashed password |
| `points` | Integer | Eco points (default: 0) |
