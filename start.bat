@echo off
echo Starting W Tracking Application...
echo.
echo Make sure you have Java 11+ installed and Maven available.
echo.
echo The application will start on: http://localhost:8080
echo H2 Database Console: http://localhost:8080/h2-console
echo.
echo Press Ctrl+C to stop the application.
echo.

mvn spring-boot:run

