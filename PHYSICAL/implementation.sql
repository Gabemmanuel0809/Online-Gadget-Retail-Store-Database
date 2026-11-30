CREATE DATABASE gadgetshop_db;
USE gadgetshop_db;

CREATE TABLE locations(
   id INT PRIMARY KEY IDENTITY(1, 1),
   location_name VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE customers(
     id INT PRIMARY KEY IDENTITY(1, 1),
     firstname VARCHAR(50) NOT NULL,
     middlename VARCHAR(50) NULL,
     lastname VARCHAR(50) NOT NULL,
     extension_name VARCHAR(50) NULL,
     bdate DATE NOT NULL,
     profile_path VARCHAR(100) NULL, 
     hashed_password VARCHAR(255) NOT NULL,
     phone_number VARCHAR(15) UNIQUE NULL,
     email VARCHAR(100) UNIQUE NOT NULL,
     facebook_id VARCHAR(50) NULL,
     location_id INT NOT NULL,
     
     CONSTRAINT fk_usr_locId FOREIGN KEY (location_id) REFERENCES locations(id)
        ON DELETE NO ACTION
);

CREATE TABLE brands(
     id INT PRIMARY KEY IDENTITY(1, 1),
     brand_name VARCHAR(120) NOT NULL
);

CREATE TABLE sellers(
     id INT PRIMARY KEY IDENTITY(1, 1),
     firstname VARCHAR(50) NOT NULL,
     middlename VARCHAR(50) NULL,
     lastname VARCHAR(50) NOT NULL,
     extension_name VARCHAR(50) NULL,
     storename VARCHAR(100) NOT NULL,
     bdate DATE NOT NULL,
     image_path VARCHAR(120) NULL,  
     hashed_password VARCHAR(255) NOT NULL,
     phone_number VARCHAR(15) UNIQUE NULL,
     email VARCHAR(100) UNIQUE NOT NULL,
     facebook_id VARCHAR(50) NULL,
     location_id INT NOT NULL,
     
     CONSTRAINT fk_seller_locId FOREIGN KEY (location_id) REFERENCES locations(id)
        ON DELETE NO ACTION 
);

CREATE TABLE seller_association(
    id INT PRIMARY KEY IDENTITY(1, 1),
    seller_id INT NOT NULL,
    brand_id INT NOT NULL,
    UNIQUE(seller_id, brand_id),
    
    CONSTRAINT fk_slr_id FOREIGN KEY (seller_id) REFERENCES sellers(id)
       ON DELETE NO ACTION,
          
    CONSTRAINT fk_brnd_id FOREIGN KEY (brand_id) REFERENCES brands(id)
       ON DELETE NO ACTION
);

CREATE TABLE productTypes(
   id INT PRIMARY KEY IDENTITY(1, 1),
   product_type VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE products(
   id INT PRIMARY KEY IDENTITY(1, 1),
   product_model VARCHAR(150) NOT NULL,
   prodtype_id INT NOT NULL,
   brand_id INT NOT NULL,
   prod_image_path VARCHAR(120) NOT NULL, 
   product_quality VARCHAR(30) CHECK(product_quality IN('Brand New', 'Second Hand')),
   product_price DECIMAL(12, 2) NOT NULL,
   product_quantity INT NOT NULL, 
   product_status AS(
      CASE 
         WHEN product_quantity > 0 THEN 'Available'
      ELSE  'Sold Out'
      END 
   ),
   seller_id INT NOT NULL,
   
   CONSTRAINT fk_prodtype FOREIGN KEY(prodtype_id) REFERENCES productTypes(id)
      ON DELETE NO ACTION,
         
   CONSTRAINT fk_prod_brand FOREIGN KEY(brand_id) REFERENCES brands(id)
      ON DELETE NO ACTION,
   
   CONSTRAINT fk_seller FOREIGN KEY (seller_id) REFERENCES sellers(id)
      ON DELETE NO ACTION
);

CREATE TABLE orders(
   id INT PRIMARY KEY IDENTITY(1, 1),
   customer_id INT NOT NULL,
   location_id INT NOT NULL,
   order_date DATE DEFAULT GETDATE(),

   CONSTRAINT fk_cstmr_id FOREIGN KEY (customer_id) REFERENCES customers(id)
      ON DELETE NO ACTION,

    CONSTRAINT fk_cstmr_loc FOREIGN KEY (location_id) REFERENCES locations(id)
       ON DELETE NO ACTION
);

CREATE NONCLUSTERED INDEX 
idx_ord_date_address
ON orders(order_date, location_id);

CREATE TABLE discounts(
  id INT PRIMARY KEY IDENTITY(1, 1),
  coupon_name VARCHAR(100) NOT NULL,
  availability_start DATE NOT NULL,
  availability_end DATE NOT NULL,
  discount_status AS(
    CASE 
      WHEN GETDATE() BETWEEN availability_start AND availability_end THEN 'Available'
      ELSE 'Expired'
    END
  ),
  discount_price DECIMAL(5,2) NOT NULL
);

CREATE TABLE order_details(
  id INT PRIMARY KEY IDENTITY(1, 1),
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  discount_coupon INT NULL,
  quantity INT NOT NULL,
  price_at_order DECIMAL(12, 2) NOT NULL,
  delivery_type VARCHAR(60) CHECK(delivery_type IN('House Delivery', 'Pick up')),
  total_price AS((price_at_order * quantity) +
     CASE 
       WHEN delivery_type = 'House Delivery' THEN CAST(75.00 AS DECIMAL(12, 2))
       ELSE CAST(0.00 AS DECIMAL(12, 2))
     END 
  ),
  final_discounted_price DECIMAL(12, 2) NOT NULL, 
  order_status VARCHAR(25) CHECK(order_status IN('Pending', 'Completed', 'Shipping', 'Declined', 'Damaged', 'Lost')) DEFAULT 'Pending' NOT NULL,
  payment_type VARCHAR(30) CHECK(payment_type IN('COD', 'Credit Card', 'Debit Card')) NOT NULL,
  payment_status VARCHAR(30) CHECK(payment_status IN('Pending', 'Paid')) DEFAULT 'Pending' NOT NULL,

  CONSTRAINT fk_ordr_id FOREIGN KEY(order_id) REFERENCES orders(id)
     ON DELETE NO ACTION,

  CONSTRAINT fk_prod_id FOREIGN KEY(product_id) REFERENCES products(id)
     ON DELETE NO ACTION,

  CONSTRAINT fk_discount FOREIGN KEY(discount_coupon) REFERENCES discounts(id)
     ON DELETE NO ACTION
);

CREATE NONCLUSTERED INDEX 
idx_ord_item
ON order_details(order_id, product_id);

CREATE TABLE ratings(
  id INT PRIMARY KEY IDENTITY(1, 1), 
  customer_id INT NOT NULL,
  product_id INT NOT NULL,
  order_detail_id INT NOT NULL,
  product_rating TINYINT CHECK(product_rating IN(1, 2, 3, 4, 5)) NOT NULL,
  seller_rating VARCHAR(30) CHECK(seller_rating IN('Scammer', 'Refurbish Store', 'Legit Seller')),
  description NVARCHAR(MAX) NULL,
  rating_date DATE DEFAULT GETDATE(),

  CONSTRAINT fk_cus_id FOREIGN KEY (customer_id) REFERENCES customers(id)
     ON DELETE NO ACTION,
  
  CONSTRAINT fk_prd_id FOREIGN KEY (product_id) REFERENCES products(id)
     ON DELETE NO ACTION,

  CONSTRAINT fk_ord_det_id FOREIGN KEY (order_detail_id) REFERENCES order_details(id)
     ON DELETE NO ACTION 
);
GO

CREATE VIEW vw_customer_orders AS 
SELECT 
   c.firstname AS Firstname,
   c.lastname AS Lastname,
   l.location_name AS Address,
   p.product_model AS Model,
   o.id AS Order_ID,
   o.order_date AS Order_Date,
   d.coupon_name AS Coupon_Name,
   od.product_id AS Product,
   od.order_status AS Order_Status,
   od.payment_status AS Payment_Status,
   od.final_discounted_price AS Final_Price,
   od.discount_coupon AS Coupon_Used
FROM order_details AS od 
LEFT JOIN orders AS o ON o.id = od.order_id
LEFT JOIN customers AS c ON c.id = o.customer_id
LEFT JOIN locations AS l ON l.id = c.location_id
LEFT JOIN products AS p ON p.id = od.product_id
LEFT JOIN discounts AS d ON d.id = od.discount_coupon 
GO 

CREATE VIEW vw_product_ratings AS 
SELECT 
   od.order_id AS Order_ID,
   o.customer_id AS Customer_ID,
   c.email AS Email,
   p.product_model AS Model,
   s.storename AS Shop,
   r.product_rating AS Product_Rating,
   r.seller_rating AS Shop_Rating,
   r.description AS Description
FROM ratings AS r 
LEFT JOIN order_details AS od ON od.id = r.order_detail_id
LEFT JOIN orders AS o ON o.id = od.order_id
LEFT JOIN customers AS c ON c.id = o.customer_id
LEFT JOIN products AS p ON p.id = r.product_id
LEFT JOIN sellers AS s ON s.id = p.seller_id
GO 

CREATE PROCEDURE RequestOrder
    @p_user_id INT,
    @p_product_id INT,
    @p_location_id INT,
    @p_qty INT,
    @p_discount_id INT = NULL,
    @p_price_at_order DECIMAL(12, 2),
    @p_payment_type VARCHAR(60),
    @p_delivery_type VARCHAR(60),
    @p_final_discounted_price DECIMAL(12, 2)
AS 
BEGIN 
   SET NOCOUNT ON

   DECLARE @product_availability VARCHAR(30);
   DECLARE @discount_stat VARCHAR(30);
   DECLARE @discount_price DECIMAL(12, 2) = 0.00;
   DECLARE @delivery_fee DECIMAL(12, 2);
   DECLARE @subtotal DECIMAL(12, 2);
   DECLARE @computed_final_price DECIMAL(12, 2);
   DECLARE @NewOrderID INT; 

   BEGIN TRY
     BEGIN TRANSACTION;
      SELECT @product_availability = product_status 
      FROM products 
      WHERE id = @p_product_id;

      IF @product_availability = 'Sold Out' 
        BEGIN
           THROW 50001, 'Product is not available', 1;
        END
  
         INSERT INTO orders(customer_id, location_id, order_date) VALUES (@p_user_id, @p_location_id, GETDATE());
         SET @NewOrderID = CAST(SCOPE_IDENTITY() AS INT); 
         
         IF @p_discount_id IS NOT NULL 
           BEGIN 
              SELECT 
                 @discount_stat = discount_status,
                 @discount_price = ISNULL(discount_price, 0.00) 
              FROM discounts WHERE id = @p_discount_id;

              IF @discount_stat = 'Expired' 
                BEGIN 
                  THROW 50001, 'Voucher has expired', 1;
                END 
            END
         SET @delivery_fee = CASE 
           WHEN @p_delivery_type = 'House Delivery' THEN CAST(75.00 AS DECIMAL(12, 2))
           ELSE CAST(0.00 AS DECIMAL(12, 2))
        END;
        
        SET @subtotal = (@p_price_at_order * @p_qty) + @delivery_fee;
        SET @computed_final_price = @subtotal - @discount_price;
        IF @computed_final_price < 0  
           SET @computed_final_price = 0.00;

         INSERT INTO order_details(
           order_id, product_id, discount_coupon,
           quantity, price_at_order, delivery_type,
           final_discounted_price, payment_type
         ) VALUES(
            @NewOrderID, @p_product_id, @p_discount_id,
            @p_qty, @p_price_at_order, @p_delivery_type,
            @computed_final_price, @p_payment_type
         );

         UPDATE products 
         SET product_quantity = product_quantity - @p_qty
         WHERE id = @p_product_id;

     COMMIT TRANSACTION;
   END TRY
   BEGIN CATCH 
     IF XACT_STATE() <> 0
       ROLLBACK TRANSACTION;
       SELECT 
         ERROR_NUMBER() AS errornumber,
         ERROR_MESSAGE() AS errormessage
   END CATCH;
END;
GO 