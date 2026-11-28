CREATE TABLE IF NOT EXISTS students (
    user_id VARCHAR(36) NOT NULL UNIQUE,
    student_id CHAR(9) PRIMARY KEY,
    program_id INTEGER NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    enrollment_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    graduation_date DATE DEFAULT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (program_id) REFERENCES programs(id)
);

CREATE TABLE IF NOT EXISTS staff (
    user_id VARCHAR(36) NOT NULL UNIQUE,
    staff_id CHAR(10) PRIMARY KEY,
    hired_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    department_id INTEGER NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

## need completion
DROP TRIGGER IF EXISTS trg_students_id;

CREATE TRIGGER trg_students_id
BEFORE INSERT ON students
FOR EACH ROW
BEGIN    
    DECLARE next_num INT;
    DECLARE current_year INT;

    SET current_year = YEAR(NEW.enrollment_date);

    SELECT IFNULL(MAX(CAST(SUBSTRING(student_id, 5) AS UNSIGNED)), 0) + 1
    INTO next_num
    FROM students
    WHERE student_id LIKE CONCAT(current_year, '%');

    IF next_num > 99999 THEN 
    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'students limit reached';
    END IF;

    SET NEW.student_id = CONCAT(current_year, LPAD(next_num, 5, '0'));
END;

DROP TRIGGER IF EXISTS trg_staff_id;

CREATE TRIGGER trg_staff_id
BEFORE INSERT ON staff
FOR EACH ROW
BEGIN    
    DECLARE next_num INT;
    DECLARE current_year INT;

    SET current_year = YEAR(NEW.hired_date);

    SELECT IFNULL(MAX(CAST(SUBSTRING(staff_id, 5) AS UNSIGNED)), 0) + 1
    INTO next_num
    FROM staff
    WHERE staff_id LIKE CONCAT(current_year, '%');

    IF next_num > 999999 THEN 
    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'staff limit reached';
    END IF;

    SET NEW.staff_id = CONCAT(current_year, LPAD(next_num, 6, '0'));
END;