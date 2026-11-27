CREATE TABLE IF NOT EXISTS students (
    user_id TEXT NOT NULL UNIQUE,
    student_id INTEGER NOT NULL UNIQUE,
    program_id INTEGER NOT NULL,
    enrollment_date DATE NOT NULL,
    gradutaion_date DATE DEFAULT NULL,
    FOREIGN KEY (user_id) REFRENCES users(id),
    FOREIGN KEY (program_id) REFRENCES programs(id)
);

CREATE TABLE IF NOT EXISTS staff (
    user_id TEXT NOT NULL UNIQUE,
    staff_id INTEGER NOT NULL UNIQUE,
    department_id INTEGER NOT NULL,
    FOREIGN KEY (department_id) REFRENCES departments(id)
);

## need completion
CREATE TRIGGER IF NOT EXISTS trg_students_id 
BEFORE INSERT ON students
FOR EACH ROW
BEGIN
    
END;

CREATE TRIGGER IF NOT EXISTS trg_staff_id
BEFORE INSERT ON staff
FOR EACH ROW
BEGIN
END;