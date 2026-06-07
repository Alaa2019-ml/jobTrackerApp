CREATE TABLE users(
   user_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    password_hash TEXT NOT NULL, 
    age INT CHECK(age >= 12),
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- dummy data 
-- INSERT INTO USERS (first_name, last_name, age, email, phone) VALUES ('Sarah', 'Ali', 25, 'sarah.ali@example.com', '+31612345678'),
-- ('John', 'Smith', 31, 'john.smith@example.com', '+31623456789'),
-- ('Emma', 'Johnson', 22, 'emma.johnson@example.com', '+31634567890'),
-- ('Ahmed', 'Hassan', 28, 'ahmed.hassan@example.com', '+31645678901'),
-- ('Sophia', 'Brown', 19, 'sophia.brown@example.com', '+31656789012'),
-- ('Liam', 'Wilson', 35, 'liam.wilson@example.com', '+31667890123'),
-- ('Noah', 'Davis', 27, 'noah.davis@example.com', '+31678901234'),
-- ('Olivia', 'Miller', 24, 'olivia.miller@example.com', '+31689012345'),
-- ('Mason', 'Taylor', 18, 'mason.taylor@example.com', '+31690123456'),
-- ('Ava', 'Anderson', 30, 'ava.anderson@example.com', '+31601234567');


-- -- print the table values 
-- SELECT * FROM users;