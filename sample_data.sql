INSERT INTO Customer (customer_id, customer_name, email) VALUES (1, 'Ariella Ampoze', 'ariella@example.com');
INSERT INTO Customer (customer_id, customer_name, email) VALUES (2, 'Ben Turing', 'ben@example.com');
INSERT INTO Customer (customer_id, customer_name, email) VALUES (3, 'Clara Oswald', 'clara@example.com');

INSERT INTO Orders (order_id, customer_id, order_date, total_amount)
VALUES (1001, 1, DATE '2025-11-01', 250.00);

INSERT INTO Orders (order_id, customer_id, order_date, total_amount)
VALUES (1002, 2, DATE '2025-11-02', 420.00);

INSERT INTO Orders (order_id, customer_id, order_date, total_amount)
VALUES (1003, 1, DATE '2025-11-03', 80.00);

INSERT INTO Orders (order_id, customer_id, order_date, total_amount)
VALUES (1004, 3, DATE '2025-11-04', 150.00);

INSERT INTO Order_items (order_item_id, order_id, product_name, quantity, unit_price)
VALUES (1, 1001, 'Notebook', 2, 50.00);

INSERT INTO Order_items (order_item_id, order_id, product_name, quantity, unit_price)
VALUES (2, 1001, 'Pen Set', 5, 10.00);

INSERT INTO Order_items (order_item_id, order_id, product_name, quantity, unit_price)
VALUES (3, 1002, 'Wireless Mouse', 2, 60.00);

INSERT INTO Order_items (order_item_id, order_id, product_name, quantity, unit_price)
VALUES (4, 1002, 'Keyboard', 1, 80.00);

INSERT INTO Order_items (order_item_id, order_id, product_name, quantity, unit_price)
VALUES (5, 1003, 'USB Cable', 4, 5.00);

INSERT INTO Order_items (order_item_id, order_id, product_name, quantity, unit_price)
VALUES (6, 1004, 'Desk Lamp', 1, 150.00);

COMMIT;

