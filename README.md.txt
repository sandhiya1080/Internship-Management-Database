
# Internship Management System

## Project Overview
This project implements a relational database for an Internship Management System using PostgreSQL.

## Technologies Used
- PostgreSQL 17
- SQL
- dbdiagram.io
- Visual Studio Code

## Database Tables
1. Companies
2. Students
3. Internships
4. Applications

## Business Rules
1. Every student must have a unique email.
2. Every internship must have a valid company.
3. Internship start date must be before end date.
4. A student cannot apply twice for the same internship.
5. Application status must be valid.

## Project Structure
- docs – ER Diagram and rule matrix
- migrations – Database schema
- fixtures – Sample data
- tests – Negative SQL tests

## Test Results
All five negative SQL tests passed successfully.

## Author
Internship Project – Rab Tech Academy
