# Internship Management System
## Business Rule to Constraint Matrix

| Rule ID | Business Rule | Database Enforcement |
|---|---|---|
| BR-01 | Every student must have a unique email. | UNIQUE constraint on students.email |
| BR-02 | Every internship must have a valid company. | Foreign Key on internships.company_id |
| BR-03 | Internship start date must be before end date. | CHECK constraint on dates |
| BR-04 | A student cannot apply twice for the same internship. | UNIQUE constraint on student_id and internship_id |
| BR-05 | Application status must be valid. | CHECK constraint on application_status |

## Entities
1. Students
2. Companies
3. Internships
4. Applications

## Relationships
- One company can offer many internships.
- One internship can receive many applications.
- One student can submit many applications.