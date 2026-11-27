
## id will be a uuid or anything that is not just numbers
CREATE TABLE IF NOT EXISTS users (
    id VARCHAR(36) PRIMARY KEY, 
    full_name TEXT NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    dob DATE NOT NULL,
    CPR CHAR(9) NOT NULL UNIQUE,
    password TEXT NOT NULL,
    nationality VARCHAR(50) NOT NULL,
    gender VARCHAR(10) NOT NULL CHECK (LOWER(gender) in ('male', 'female')),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS contacts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(36) NOT NULL UNIQUE,
    phone_number TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

## user can have multiple emergency contacts
CREATE TABLE IF NOT EXISTS emergency_contacts (
    user_id VARCHAR(36) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    relationship VARCHAR(25) NOT NULL, 
    name VARCHAR(25) NOT NULL,
    PRIMARY KEY (phone_number, user_id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS addresses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(36) NOT NULL UNIQUE,
    postal_code TEXT NOT NULL,
    country TEXT NOT NULL,
    city TEXT NOT NULL,
    address TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

