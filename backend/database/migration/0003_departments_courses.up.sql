CREATE TABLE IF NOT EXISTS departments (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    code VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    office_location TEXT,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS courses (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    department_id INTEGER NOT NULL,
    code VARCHAR(25) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    credit_hours INT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE IF NOT EXISTS programs (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    department_id INTEGER NOT NULL,
    name VARCHAR(150) NOT NULL,
    code VARCHAR(25) NOT NULL UNIQUE,
    description TEXT,
    degree_level ENUM('Bachelor''s', 'Master''s', 'PhD') NOT NULL,
    duration_years TINYINT UNSIGNED NOT NULL,
    total_credits SMALLINT UNSIGNED NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE IF NOT EXISTS course_sections (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    course_id INTEGER NOT NULL,
    section_number VARCHAR(25) NOT NULL,
    capacity INTEGER NOT NULL,
    status ENUM('Open', 'Closed', 'Cancelled') NOT NULL DEFAULT 'Open',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE (course_id, section_number),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

## courses that belong to each program
CREATE TABLE IF NOT EXISTS program_courses (
    program_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    PRIMARY KEY (program_id, course_id),
    FOREIGN KEY (program_id) REFERENCES programs(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE ON UPDATE CASCADE
);

## a course can have many prerequisites and be a prerequisite of many courses
CREATE TABLE IF NOT EXISTS course_prerequisites (
    course_id INTEGER NOT NULL,
    prerequisite_course_id INTEGER NOT NULL,
    PRIMARY KEY (course_id, prerequisite_course_id),
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (prerequisite_course_id) REFERENCES courses(id) ON DELETE CASCADE ON UPDATE CASCADE
);

## MySQL doesn't allow a CHECK on columns used in CASCADE foreign keys,
## so these triggers stop a course from being its own prerequisite
DROP TRIGGER IF EXISTS trg_course_prerequisites_insert;

CREATE TRIGGER trg_course_prerequisites_insert
BEFORE INSERT ON course_prerequisites
FOR EACH ROW
BEGIN
    IF NEW.course_id = NEW.prerequisite_course_id THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'a course cannot be its own prerequisite';
    END IF;
END;

DROP TRIGGER IF EXISTS trg_course_prerequisites_update;

CREATE TRIGGER trg_course_prerequisites_update
BEFORE UPDATE ON course_prerequisites
FOR EACH ROW
BEGIN
    IF NEW.course_id = NEW.prerequisite_course_id THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'a course cannot be its own prerequisite';
    END IF;
END;

## when and where each section meets (replaces the old schedule column)
## a location can't be booked twice for the same day, start and end time
CREATE TABLE IF NOT EXISTS section_schedules (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    course_section_id INTEGER NOT NULL,
    day ENUM('Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday') NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    location VARCHAR(100) NOT NULL,
    UNIQUE (day, start_time, end_time, location),
    CHECK (end_time > start_time),
    FOREIGN KEY (course_section_id) REFERENCES course_sections(id) ON DELETE CASCADE ON UPDATE CASCADE
);
