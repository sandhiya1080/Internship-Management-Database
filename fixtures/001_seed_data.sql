INSERT INTO companies (company_name)
VALUES
('ABC Technologies'),
('XYZ Solutions');

INSERT INTO students (student_name, email)
VALUES
('Sandhiya', 'sandhiya@example.com'),
('Priya', 'priya@example.com');

INSERT INTO internships (company_id, internship_title, start_date, end_date)
VALUES
(1, 'Web Development Intern', '2026-12-10', '2027-01-10'),
(2, 'Java Developer Intern', '2026-12-15', '2027-01-15');

INSERT INTO applications (student_id, internship_id, application_status)
VALUES
(1, 1, 'Applied'),
(2, 2, 'Accepted');