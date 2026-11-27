## which staff teach each section
CREATE TABLE IF NOT EXISTS staff_courses (
    staff_id CHAR(10) NOT NULL,
    course_section_id INTEGER NOT NULL,
    teaching_role ENUM('Instructor', 'Assistant', 'Coordinator', 'Lab Instructor') NOT NULL DEFAULT 'Instructor',
    PRIMARY KEY (staff_id, course_section_id),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (course_section_id) REFERENCES course_sections(id) ON DELETE CASCADE ON UPDATE CASCADE
);

## a student can enroll in the same section only once
## grade is a letter grade like A or B+, NULL until graded
CREATE TABLE IF NOT EXISTS enrollments (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    student_id CHAR(9) NOT NULL,
    course_section_id INTEGER NOT NULL,
    enrollment_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    status ENUM('Enrolled', 'Dropped', 'Completed', 'Failed') NOT NULL DEFAULT 'Enrolled',
    grade VARCHAR(2) DEFAULT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE (student_id, course_section_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (course_section_id) REFERENCES course_sections(id) ON DELETE RESTRICT ON UPDATE CASCADE
);
