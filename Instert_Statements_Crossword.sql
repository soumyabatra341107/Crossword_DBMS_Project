USE mydb;

-- ========= AUTHORS =========
INSERT INTO authors (author_id, name, country) VALUES
(1, 'J.K. Rowling',        'United Kingdom'),
(2, 'George R.R. Martin',  'United States'),
(3, 'James Clear',         'United States'),
(4, 'Paulo Coelho',        'Brazil'),
(5, 'Haruki Murakami',     'Japan');

-- ========= PUBLISHERS =========
INSERT INTO publishers (publisher_id, name, city, country) VALUES
(1, 'Bloomsbury Publishing',  'London',   'United Kingdom'),
(2, 'Bantam Books',           'New York', 'United States'),
(3, 'Penguin Random House',   'Delhi',    'India'),
(4, 'HarperCollins',          'Mumbai',   'India');

-- ========= CATEGORIES =========
INSERT INTO categories (category_id, name, description) VALUES
(1, 'Fantasy',      'Fantasy fiction and magical worlds'),
(2, 'Self-Help',    'Personal development and productivity'),
(3, 'Fiction',      'General fiction / novels'),
(4, 'Classics',     'Classic and literary works');

-- ========= BOOKS =========
INSERT INTO books 
(book_id, title, isbn, author_id, publisher_id, category_id, price, publication_year, language, pages)
VALUES
(1, 'Harry Potter and the Philosopher''s Stone', '9780747532699', 1, 1, 1, 499.00, 1997, 'English', 320),
(2, 'Harry Potter and the Chamber of Secrets',   '9780747538493', 1, 1, 1, 499.00, 1998, 'English', 341),
(3, 'A Game of Thrones',                         '9780553103540', 2, 2, 1, 699.00, 1996, 'English', 694),
(4, 'Atomic Habits',                             '9781847941831', 3, 3, 2, 599.00, 2018, 'English', 320),
(5, 'The Alchemist',                             '9780061122415', 4, 4, 3, 399.00, 1988, 'English', 208),
(6, 'Norwegian Wood',                            '9780375704024', 5, 3, 3, 450.00, 1987, 'English', 296),
(7, 'Harry Potter and the Prisoner of Azkaban',  '9780747542155', 1, 1, 1, 499.00, 1999, 'English', 435),
(8, 'A Clash of Kings',                          '9780006479895', 2, 2, 1, 699.00, 1998, 'English', 768);

-- ========= CUSTOMERS =========
INSERT INTO customers 
(customer_id, first_name, last_name, email, phone, city, state)
VALUES
(1, 'Aarav',  'Sharma',  'aarav.sharma@example.com',  '9876543210', 'Mumbai',    'Maharashtra'),
(2, 'Isha',   'Verma',   'isha.verma@example.com',    '9876501234', 'Delhi',     'Delhi'),
(3, 'Kabir',  'Singh',   'kabir.singh@example.com',   '9823456712', 'Bengaluru', 'Karnataka'),
(4, 'Sara',   'Khan',    'sara.khan@example.com',     '9811122233', 'Pune',      'Maharashtra'),
(5, 'Rohan',  'Mehta',   'rohan.mehta@example.com',   '9898989898', 'Chennai',   'Tamil Nadu');

-- ========= STORES =========
INSERT INTO stores (store_id, name, city, state, address, phone) VALUES
(1, 'Crossword - Phoenix Mall',   'Mumbai',    'Maharashtra', 'Phoenix Marketcity, Kurla',     '02211112222'),
(2, 'Crossword - Connaught Place','Delhi',     'Delhi',       'Block A, Connaught Place',      '01122223333'),
(3, 'Crossword - Orion Mall',     'Bengaluru', 'Karnataka',   'Dr. Rajkumar Road, Rajajinagar','08033334444');

-- ========= INVENTORY (store-book stock) =========
INSERT INTO inventory (store_id, book_id, stock_qty) VALUES
(1, 1, 20),
(1, 2, 15),
(1, 4, 10),
(1, 5, 12),
(2, 1, 10),
(2, 3, 8),
(2, 4, 5),
(2, 6, 7),
(3, 3, 9),
(3, 4, 6),
(3, 5, 10),
(3, 7, 8);

-- ========= ORDERS =========
-- totals are consistent with order_items below
INSERT INTO orders 
(order_id, customer_id, store_id, order_date, total_amount, status)
VALUES
(1, 1, 1, '2024-11-20 11:00:00', 898.00, 'Completed'),
(2, 2, 2, '2024-11-21 15:30:00', 1298.00, 'Completed'),
(3, 3, 3, '2024-11-22 17:45:00',  599.00, 'Pending'),
(4, 4, 1, '2024-11-23 12:10:00', 1098.00, 'Completed'),
(5, 5, 2, '2024-11-24 18:20:00',  399.00, 'Completed');

-- ========= ORDER ITEMS =========
-- Order 1: Book 1 + Book 5
-- 499 + 399 = 898
INSERT INTO order_items (order_id, book_id, quantity, unit_price) VALUES
(1, 1, 1, 499.00),
(1, 5, 1, 399.00),

-- Order 2: Book 3 + Book 4 (699 + 599 = 1298)
(2, 3, 1, 699.00),
(2, 4, 1, 599.00),

-- Order 3: Only Book 4 (599)
(3, 4, 1, 599.00),

-- Order 4: Book 1 + Book 2 (499 + 599? no, we set both 499 → 998, so make 1098 using 599 on 2nd)
(4, 1, 1, 499.00),
(4, 2, 1, 599.00),

-- Order 5: Only Book 5 (399)
(5, 5, 1, 399.00);

-- ========= PAYMENTS =========
INSERT INTO payments 
(payment_id, order_id, amount, payment_date, payment_mode, payment_status)
VALUES
(1, 1,  898.00, '2024-11-20 11:05:00', 'Card',  'Success'),
(2, 2, 1298.00, '2024-11-21 15:35:00', 'UPI',   'Success'),
(3, 3,  599.00, '2024-11-22 17:50:00', 'Wallet','Pending'),
(4, 4, 1098.00, '2024-11-23 12:15:00', 'Cash',  'Success'),
(5, 5,  399.00, '2024-11-24 18:25:00', 'Card',  'Success');
