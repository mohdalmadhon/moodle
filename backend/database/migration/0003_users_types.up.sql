CREATE TABLE IF NOT EXISTS students (
    user_id TEXT NOT NULL UNIQUE,
    student_id CHAR(9) NOT PRIMARY KEY,
    program_id INTEGER NOT NULL,
    enrollment_date DATE NOT NULL DECLARE CURRENT_TIMESTAMP,
    gradutaion_date DATE DEFAULT NULL,
    FOREIGN KEY (user_id) REFRENCES users(id),
    FOREIGN KEY (program_id) REFRENCES programs(id)
);

CREATE TABLE IF NOT EXISTS staff (
    user_id TEXT NOT NULL UNIQUE,
    staff_id PRIMARY KEY,
    hired_date DATE NOT NULL DECLARE CURRENT_TIMESTAMP,
    department_id INTEGER NOT NULL,
    FOREIGN KEY (department_id) REFRENCES departments(id)
);

## need completion
CREATE TRIGGER IF NOT EXISTS trg_students_id 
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

CREATE TRIGGER IF NOT EXISTS trg_staff_id 
BEFORE INSERT ON staff
FOR EACH ROW
BEGIN    
    DECLARE next_num INT;
    DECLARE current_year INT;

    SET current_year = YEAR(NEW.hired_date);

    SELECT IFNULL(MAX(CAST(SUBSTRING(staff_id, 6) AS UNSIGNED)), 0) + 1
    INTO next_num
    FROM staff
    WHERE staff_id LIKE CONCAT(current_year, '%');

    IF next_num > 999999 THEN 
    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'staff limit reached';
    END IF;

    SET NEW.staff_id = CONCAT(current_year, LPAD(next_num, 6, '0'));
END;