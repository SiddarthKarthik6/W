# W Tracking Application

A Spring Boot application for tracking workouts and walking activities with a modern web interface.

## Features

- **Workout Tracking**: Track different types of workouts (Strength Training, Cardio, HIIT, Yoga, etc.)
- **Walking Tracking**: Track daily walking activities with steps, distance, and duration
- **Modern UI**: Bootstrap-based responsive interface with tabbed navigation
- **Full CRUD Operations**: Create, Read, Update, and Delete activities
- **Database Storage**: H2 in-memory database with web console access

## Prerequisites

- Java 11 or higher
- Maven 3.6 or higher

## How to Run

### Option 1: Using the batch file (Windows)
```bash
start.bat
```

### Option 2: Using Maven command
```bash
mvn spring-boot:run
```

### Option 3: Using Java directly
```bash
mvn clean package
java -jar target/w-tracking-0.0.1-SNAPSHOT.jar
```

## Access the Application

- **Main Application**: http://localhost:8080
- **H2 Database Console**: http://localhost:8080/h2-console
  - JDBC URL: `jdbc:h2:file:./data/wtracking`
  - Username: `sa`
  - Password: `password`

## API Endpoints

### Workout Endpoints
- `GET /api/workout` - Get all workouts
- `POST /api/workout` - Create a new workout
- `GET /api/workout/{id}` - Get workout by ID
- `PUT /api/workout/{id}` - Update workout
- `DELETE /api/workout/{id}` - Delete workout
- `GET /api/workout/range?startDate={date}&endDate={date}` - Get workouts by date range
- `GET /api/workout/type/{type}` - Get workouts by type

### Walking Endpoints
- `GET /api/walking` - Get all walking activities
- `POST /api/walking` - Create a new walking activity
- `GET /api/walking/{id}` - Get walking activity by ID
- `PUT /api/walking/{id}` - Update walking activity
- `DELETE /api/walking/{id}` - Delete walking activity
- `GET /api/walking/range?startDate={date}&endDate={date}` - Get walking activities by date range

## Project Structure

```
src/
├── main/
│   ├── java/com/example/wtracking/
│   │   ├── controller/          # REST Controllers
│   │   ├── model/              # JPA Entities
│   │   ├── repository/         # Data Access Layer
│   │   ├── service/            # Business Logic
│   │   └── WTrackingApplication.java
│   └── resources/
│       ├── static/             # Frontend files
│       │   ├── index.html      # Main web page
│       │   ├── script.js       # JavaScript functionality
│       │   └── styles.css      # Custom styles
│       └── application.properties
```

## Technologies Used

- **Backend**: Spring Boot 2.7.5, Spring Data JPA, H2 Database
- **Frontend**: HTML5, CSS3, JavaScript (jQuery), Bootstrap 5.3.0
- **Build Tool**: Maven
- **Database**: H2 (in-memory/file-based)

## Development

The application uses Spring Boot's development features:
- Hot reloading with Spring DevTools
- H2 console for database inspection
- CORS enabled for cross-origin requests
- Static resource serving for the frontend

## Database Schema

### Workouts Table
- `id` (Primary Key)
- `type` (VARCHAR)
- `date` (DATE)
- `duration` (INTEGER)
- `calories` (INTEGER)
- `notes` (VARCHAR)

### Walking Activities Table
- `id` (Primary Key)
- `date` (DATE)
- `steps` (INTEGER)
- `distance` (DOUBLE)
- `duration` (INTEGER)
- `calories` (INTEGER)
- `notes` (VARCHAR)

