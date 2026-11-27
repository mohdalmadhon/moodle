
## id will be a uuid or anything that is not just numbers
CREATE TABLE IF NOT EXISTS users (
    id TEXT PRIMARY KEY, 
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    dob DATE NOT NULL,
    CPR INT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    nationality NOT NULL,
    gender NOT NULL CHECK (LOWER(gender) in ('male', 'female')),
    createed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
);

CREATE TABLE IF NOT EXISTS contacts (
    id INT PRIMARY KEY AURO_INCRECMENT,
    user_id TEXT NOT NULL UNIQUE,
    phone_number TEXT NOT NULL,
    FOREIGN KEY (user_id) REFRENCES users(id)
);

## user can have multiple emergency contacts
CREATE TABLE IF NOT EXISTS emergency_contacts (
    user_id TEXT NOT NULL,
    phone_number TEXT NOT NULL,
    relationship VARCHAR(25) NOT NULL, 
    name VARCHAR2(25) NOT NULL,
    PRIMARY KEY (phone_number, user_id),
    FOREIGN KEY (user_id) REFRENCES users(id)
);

CREATE TABLE IF NOT EXISTS addresses (
    id INT PRIMARY KEY AURO_INCRECMENT,
    user_id TEXT NOT NULL UNIQUE,
    postal_code TEXT NOT NULL,
    country TEXT NOT NULL,
    city TEXT NOT NULL,
    FOREIGN KEY (user_id) REFRENCES users(id)
);

