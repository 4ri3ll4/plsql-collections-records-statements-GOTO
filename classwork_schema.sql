SET DEFINE OFF;

BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Order_items';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Orders';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Customer';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
CREATE TABLE Customer (
  customer_id   NUMBER PRIMARY KEY,
  customer_name VARCHAR2(100) NOT NULL,
  email         VARCHAR2(100)
);

CREATE TABLE Orders (
  order_id      NUMBER PRIMARY KEY,
  customer_id   NUMBER NOT NULL,
  order_date    DATE DEFAULT SYSDATE,
  total_amount  NUMBER(10,2),
  CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE Order_items (
  order_item_id NUMBER PRIMARY KEY,
  order_id      NUMBER NOT NULL,
  product_name  VARCHAR2(100) NOT NULL,
  quantity      NUMBER NOT NULL,
  unit_price    NUMBER(10,2) NOT NULL,
  CONSTRAINT fk_items_orders FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

COMMIT;
