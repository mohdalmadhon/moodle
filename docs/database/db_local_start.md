# Local Database Setup

This guide creates a local MySQL database called `moodle` and a user called `admin` that the app uses to connect.

## Prerequisites

- MySQL Server 8.x installed and running
- The password for the MySQL `root` user

Check that MySQL is installed:

```bash
mysql --version
```

## 1. Log in to MySQL

Open a terminal and log in as `root`:

```bash
mysql -u root -p
```

Enter your root password when asked. You should see the `mysql>` prompt.

> **Ubuntu/Debian:** if `root` access is denied, try `sudo mysql` instead.

## 2. Create the database and user

Run these commands at the `mysql>` prompt:

```sql
-- Create the database
CREATE DATABASE moodle CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create the app user
CREATE USER 'admin'@'localhost' IDENTIFIED BY 'admin';

-- Give the user full access to the moodle database only
GRANT ALL PRIVILEGES ON moodle.* TO 'admin'@'localhost';

-- Apply the changes
FLUSH PRIVILEGES;
```

## 3. Verify the setup

Exit the root session:

```sql
EXIT;
```

Log back in as the new user:

```bash
mysql -u admin -p moodle
```

Enter the password `admin`. If you reach the `mysql>` prompt, the setup worked. You can confirm the database with:

```sql
SHOW DATABASES;
```

## Connection details

| Setting  | Value       |
| -------- | ----------- |
| Host     | `127.0.0.1` |
| Port     | `3306`      |
| Database | `moodle`    |
| User     | `admin`     |
| Password | `admin`     |

Go connection string (DSN):

```
admin:admin@tcp(127.0.0.1:3306)/moodle?parseTime=true&charset=utf8mb4
```

## Troubleshooting

| Error | Fix |
| ----- | --- |
| `Can't connect to MySQL server` / `connection refused` | The MySQL server isn't running. Start it (`brew services start mysql` on macOS, `sudo systemctl start mysql` on Linux). |
| `Access denied for user 'admin'@'localhost'` | Wrong password, or the user wasn't created. Log in as root and rerun step 2. |
| `ERROR 1007: database exists` | The database is already there, so you can skip `CREATE DATABASE`. |
| `ERROR 1396: Operation CREATE USER failed` | The user already exists. Skip `CREATE USER`, or drop it first with `DROP USER 'admin'@'localhost';`. |

## Reset (start over)

To delete everything and run the setup again:

```sql
DROP DATABASE IF EXISTS moodle;
DROP USER IF EXISTS 'admin'@'localhost';
```

> ⚠️ **Local development only.** `admin` / `admin` is a weak password. Use a strong password for any shared or production server, and keep credentials out of git (for example, in a `.env` file).