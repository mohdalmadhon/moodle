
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

