DO $$
BEGIN
    INSERT INTO students (student_name, email)
    VALUES ('Test Student', 'sandhiya@example.com');

    RAISE EXCEPTION 'Test failed: Duplicate email accepted';
EXCEPTION
    WHEN unique_violation THEN
        RAISE NOTICE 'PASS: Duplicate email rejected';
END $$;

DO $$
BEGIN
    INSERT INTO internships
    (company_id, internship_title, start_date, end_date)
    VALUES (9999, 'Test Internship', '2026-12-10', '2027-01-10');

    RAISE EXCEPTION 'Test failed: Invalid company accepted';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'PASS: Invalid company rejected';
END $$;

DO $$
BEGIN
    INSERT INTO internships
    (company_id, internship_title, start_date, end_date)
    VALUES (1, 'Test Internship', '2027-01-10', '2026-12-10');

    RAISE EXCEPTION 'Test failed: Invalid dates accepted';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'PASS: Invalid dates rejected';
END $$;

DO $$
BEGIN
    INSERT INTO applications
    (student_id, internship_id, application_status)
    VALUES (1, 1, 'Applied');

    RAISE EXCEPTION 'Test failed: Duplicate application accepted';
EXCEPTION
    WHEN unique_violation THEN
        RAISE NOTICE 'PASS: Duplicate application rejected';
END $$;

DO $$
BEGIN
    INSERT INTO applications
    (student_id, internship_id, application_status)
    VALUES (1, 2, 'Pending');

    RAISE EXCEPTION 'Test failed: Invalid status accepted';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'PASS: Invalid status rejected';
END $$;