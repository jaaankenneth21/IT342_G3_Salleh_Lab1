# EcoQuest — Task Checklist

> Last updated: February 21, 2026


DONE

Completed Task

| # | Task 

| 1 | Initialize Spring Boot project with Maven (`pom.xml`)
| 2 | Configure `application.properties` (DB, JWT, CORS)
| 3 | Create MySQL database `ecoquest_db
| 4 | Write `schema.sql` — `users` table definition
| 5 | Create `User` JPA entity (id, name, email, password, points)
| 6 | Create `UserRepository` with `findByEmail` and `existsByEmail
| 7 | Implement `UserService` with `UserDetailsService
| 8 | Implement BCrypt password encryption on register
| 9 | Create `JwtUtil` — token generation and validation
| 10 | Create `JwtAuthFilter` — per-request token validation
| 11 | Configure `SecurityConfig` — stateless JWT security
| 12 | Fix circular dependency in Spring Security config
| 13 | Create `AuthController` — `/api/auth/register` and `/api/auth/login
| 14 | Create `UserController` — `/api/user/profile` GET and PUT
| 15 | Create all DTOs (RegisterRequest, LoginRequest, AuthResponse, UserResponse UpdateProfileRequest)
| 16 | Initialize React project with Vite
| 17 | Set up React Router v6 with all routes
| 18 | Create Axios API service with JWT interceptor
| 19 | Implement `AuthContext` for global auth state
| 20 | Build `ProtectedRoute` component
| 21 | Build `Navbar` component with logout
| 22 | Build `Register` page with form validation
| 23 | Build `Login` page with JWT storage
| 24 | Build `Dashboard` page with eco points and quests display
| 25 | Build `Profile` page with name update feature
| 26 | Apply custom CSS styling (green eco theme, Syne font)
| 27 | Test full registration flow (frontend → backend → database)
| 28 | Test login and JWT authentication flow
| 29 | Test protected routes (Dashboard, Profile)
| 30 | Write `README.md` with full project documentation

IN-PROGRESS


| # | Task | Assigned To | Notes |
|---|---|---|---|
| 31 | Set up React Native mobile project with Expo | - | Folder structure planned |
| 32 | Build mobile Login and Register screens | - | Depends on task 31 |
| 33 | Implement AsyncStorage for JWT on mobile | - | Depends on task 31 |
| 34 | Connect mobile app to Spring Boot backend | - | Need to configure local IP in API service |


TODO

Mobile App
| # | Task |
|---|---|
| 35 | Build mobile Dashboard screen |
| 36 | Build mobile Profile screen |
| 37 | Add React Navigation (stack + tab navigator) |
| 38 | Test mobile app on Android emulator |
| 39 | Test mobile app on physical device via Expo Go |

Backend Enhancements
| # | Task |
|---|---|
| 40 | Create `Quest` entity and table |
| 41 | Build Quest API endpoints (list, complete) |
| 42 | Implement points system — award points on quest completion |
| 43 | Add input validation error handling (global exception handler) |
| 44 | Add refresh token support |
| 45 | Write unit tests for `UserService` |
| 46 | Write integration tests for `AuthController` |

Frontend Enhancements
| # | Task |
|---|---|
| 47 | Add quest completion functionality on Dashboard |
| 48 | Show real-time points update after completing a quest |
| 49 | Add loading skeletons for better UX |
| 50 | Make the app fully responsive for mobile browsers |


Progress Summary

Done  30 
In Progress  4 
Todo  22  
