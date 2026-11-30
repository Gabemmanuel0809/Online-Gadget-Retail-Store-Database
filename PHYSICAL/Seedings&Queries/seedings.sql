INSERT INTO locations (location_name) VALUES
('North Harbor'), ('Maple Heights'), ('Cedar Point'), ('Westfield'), ('Pinecrest'),
('Lakeview'), ('Brookside'), ('Riverside'), ('Hilltop'), ('Oakwood'),
('Eastgate'), ('Fairview'), ('Meadow Park'), ('Silver Springs'), ('Greenfield'),
('Stonebridge'), ('Sunrise Village'), ('Willow Creek'), ('Highland Park'), ('Garden District');

INSERT INTO brands (brand_name) VALUES
('Aster'), ('Boreal'), ('Cobalt'), ('Delta'), ('Everest'),
('Fable'), ('Grove'), ('Helix'), ('Indigo'), ('Juniper'),
('Kestrel'), ('Lumen'), ('Meridian'), ('Noble'), ('Orion'),
('Pioneer'), ('Quartz'), ('Raven'), ('Summit'), ('Terra');

INSERT INTO productTypes (product_type) VALUES
('Smartphone'), ('Laptop'), ('Tablet'), ('Headphones'), ('Smartwatch'),
('Camera'), ('Speaker'), ('Monitor'), ('Keyboard'), ('Mouse'),
('Router'), ('Printer'), ('Gaming Console'), ('Microphone'), ('Projector'),
('External Drive'), ('Power Bank'), ('Webcam'), ('Graphics Tablet'), ('E-reader');

INSERT INTO discounts (coupon_name, availability_start, availability_end, discount_price) VALUES
('WELCOME01', '2020-01-01', '2099-12-31', 5.00),
('SAVE10', '2020-01-01', '2099-12-31', 10.00),
('DEAL15', '2020-01-01', '2099-12-31', 15.00),
('SPRING20', '2020-01-01', '2099-12-31', 20.00),
('TECH25', '2020-01-01', '2099-12-31', 25.00),
('BONUS06', '2020-01-01', '2099-12-31', 6.00),
('WEEKEND07', '2020-01-01', '2099-12-31', 7.00),
('FLASH08', '2020-01-01', '2099-12-31', 8.00),
('MEMBER09', '2020-01-01', '2099-12-31', 9.00),
('VALUE11', '2020-01-01', '2099-12-31', 11.00),
('EXTRA12', '2020-01-01', '2099-12-31', 12.00),
('STORE13', '2020-01-01', '2099-12-31', 13.00),
('CART14', '2020-01-01', '2099-12-31', 14.00),
('MIDYEAR16', '2020-01-01', '2099-12-31', 16.00),
('CLEAR17', '2020-01-01', '2099-12-31', 17.00),
('LOYAL18', '2020-01-01', '2099-12-31', 18.00),
('PICKUP19', '2020-01-01', '2099-12-31', 19.00),
('HOLIDAY21', '2020-01-01', '2099-12-31', 21.00),
('BUNDLE22', '2020-01-01', '2099-12-31', 22.00),
('FINAL23', '2020-01-01', '2099-12-31', 23.00);

INSERT INTO customers (firstname, middlename, lastname, extension_name, bdate, profile_path, hashed_password, phone_number, email, facebook_id, location_id) VALUES
('Avery', NULL, 'Adams', NULL, '1990-01-15', NULL, 'hash_customer_01', '5551000001', 'avery.adams@example.com', NULL, 1),
('Blake', 'M', 'Bennett', NULL, '1988-02-20', NULL, 'hash_customer_02', '5551000002', 'blake.bennett@example.com', NULL, 2),
('Casey', NULL, 'Carter', NULL, '1992-03-12', NULL, 'hash_customer_03', '5551000003', 'casey.carter@example.com', NULL, 3),
('Drew', 'A', 'Diaz', NULL, '1985-04-08', NULL, 'hash_customer_04', '5551000004', 'drew.diaz@example.com', NULL, 4),
('Emery', NULL, 'Evans', NULL, '1995-05-23', NULL, 'hash_customer_05', '5551000005', 'emery.evans@example.com', NULL, 5),
('Finley', 'J', 'Foster', NULL, '1991-06-17', NULL, 'hash_customer_06', '5551000006', 'finley.foster@example.com', NULL, 6),
('Gray', NULL, 'Garcia', NULL, '1989-07-05', NULL, 'hash_customer_07', '5551000007', 'gray.garcia@example.com', NULL, 7),
('Harper', 'L', 'Hayes', NULL, '1993-08-29', NULL, 'hash_customer_08', '5551000008', 'harper.hayes@example.com', NULL, 8),
('Indigo', NULL, 'Irwin', NULL, '1987-09-14', NULL, 'hash_customer_09', '5551000009', 'indigo.irwin@example.com', NULL, 9),
('Jordan', 'K', 'Jones', NULL, '1994-10-02', NULL, 'hash_customer_10', '5551000010', 'jordan.jones@example.com', NULL, 10),
('Kai', NULL, 'Kim', NULL, '1986-11-11', NULL, 'hash_customer_11', '5551000011', 'kai.kim@example.com', NULL, 11),
('Logan', 'R', 'Lewis', NULL, '1996-12-03', NULL, 'hash_customer_12', '5551000012', 'logan.lewis@example.com', NULL, 12),
('Morgan', NULL, 'Morris', NULL, '1990-01-27', NULL, 'hash_customer_13', '5551000013', 'morgan.morris@example.com', NULL, 13),
('Noel', 'S', 'Nelson', NULL, '1984-02-09', NULL, 'hash_customer_14', '5551000014', 'noel.nelson@example.com', NULL, 14),
('Oakley', NULL, 'Owens', NULL, '1997-03-30', NULL, 'hash_customer_15', '5551000015', 'oakley.owens@example.com', NULL, 15),
('Parker', 'T', 'Price', NULL, '1992-04-19', NULL, 'hash_customer_16', '5551000016', 'parker.price@example.com', NULL, 16),
('Quinn', NULL, 'Quinn', NULL, '1988-05-06', NULL, 'hash_customer_17', '5551000017', 'quinn.quinn@example.com', NULL, 17),
('Reese', 'V', 'Reed', NULL, '1991-06-25', NULL, 'hash_customer_18', '5551000018', 'reese.reed@example.com', NULL, 18),
('Sage', NULL, 'Stone', NULL, '1993-07-16', NULL, 'hash_customer_19', '5551000019', 'sage.stone@example.com', NULL, 19),
('Taylor', 'W', 'Turner', NULL, '1989-08-21', NULL, 'hash_customer_20', '5551000020', 'taylor.turner@example.com', NULL, 20);

INSERT INTO sellers (firstname, middlename, lastname, extension_name, storename, bdate, image_path, hashed_password, phone_number, email, facebook_id, location_id) VALUES
('Alex', NULL, 'Allen', NULL, 'Aster Outlet', '1980-01-10', NULL, 'hash_seller_01', '5552000001', 'seller01@example.com', NULL, 1),
('Bailey', 'C', 'Brooks', NULL, 'Boreal Market', '1982-02-11', NULL, 'hash_seller_02', '5552000002', 'seller02@example.com', NULL, 2),
('Cameron', NULL, 'Cole', NULL, 'Cobalt Corner', '1984-03-12', NULL, 'hash_seller_03', '5552000003', 'seller03@example.com', NULL, 3),
('Devon', 'D', 'Dunn', NULL, 'Delta Devices', '1981-04-13', NULL, 'hash_seller_04', '5552000004', 'seller04@example.com', NULL, 4),
('Elliot', NULL, 'Ellis', NULL, 'Everest Electronics', '1979-05-14', NULL, 'hash_seller_05', '5552000005', 'seller05@example.com', NULL, 5),
('Frankie', 'G', 'Ford', NULL, 'Fable Tech', '1983-06-15', NULL, 'hash_seller_06', '5552000006', 'seller06@example.com', NULL, 6),
('Gale', NULL, 'Grant', NULL, 'Grove Goods', '1985-07-16', NULL, 'hash_seller_07', '5552000007', 'seller07@example.com', NULL, 7),
('Hayden', 'H', 'Hill', NULL, 'Helix Hub', '1986-08-17', NULL, 'hash_seller_08', '5552000008', 'seller08@example.com', NULL, 8),
('Jamie', NULL, 'James', NULL, 'Indigo Imports', '1987-09-18', NULL, 'hash_seller_09', '5552000009', 'seller09@example.com', NULL, 9),
('Kendall', 'J', 'Jenkins', NULL, 'Juniper Junction', '1988-10-19', NULL, 'hash_seller_10', '5552000010', 'seller10@example.com', NULL, 10),
('Lane', NULL, 'Knight', NULL, 'Kestrel Kiosk', '1989-11-20', NULL, 'hash_seller_11', '5552000011', 'seller11@example.com', NULL, 11),
('Micah', 'L', 'Long', NULL, 'Lumen Shop', '1990-12-21', NULL, 'hash_seller_12', '5552000012', 'seller12@example.com', NULL, 12),
('Nico', NULL, 'Mills', NULL, 'Meridian Mart', '1981-01-22', NULL, 'hash_seller_13', '5552000013', 'seller13@example.com', NULL, 13),
('Ollie', 'N', 'Nash', NULL, 'Noble Electronics', '1982-02-23', NULL, 'hash_seller_14', '5552000014', 'seller14@example.com', NULL, 14),
('Peyton', NULL, 'Page', NULL, 'Orion Outlet', '1983-03-24', NULL, 'hash_seller_15', '5552000015', 'seller15@example.com', NULL, 15),
('Robin', 'P', 'Parks', NULL, 'Pioneer Products', '1984-04-25', NULL, 'hash_seller_16', '5552000016', 'seller16@example.com', NULL, 16),
('Shiloh', NULL, 'Sharp', NULL, 'Quartz Quality', '1985-05-26', NULL, 'hash_seller_17', '5552000017', 'seller17@example.com', NULL, 17),
('Terry', 'R', 'Ross', NULL, 'Raven Retail', '1986-06-27', NULL, 'hash_seller_18', '5552000018', 'seller18@example.com', NULL, 18),
('Val', NULL, 'Vaughn', NULL, 'Summit Store', '1987-07-28', NULL, 'hash_seller_19', '5552000019', 'seller19@example.com', NULL, 19),
('Wren', 'S', 'West', NULL, 'Terra Trading', '1988-08-29', NULL, 'hash_seller_20', '5552000020', 'seller20@example.com', NULL, 20);

INSERT INTO seller_association (seller_id, brand_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
(6, 6), (7, 7), (8, 8), (9, 9), (10, 10),
(11, 11), (12, 12), (13, 13), (14, 14), (15, 15),
(16, 16), (17, 17), (18, 18), (19, 19), (20, 20);

INSERT INTO products (product_model, prodtype_id, brand_id, prod_image_path, product_quality, product_price, product_quantity, seller_id) VALUES
('Aster One', 1, 1, 'products/aster-one.jpg', 'Brand New', 499.99, 12, 1),
('Boreal Book 14', 2, 2, 'products/boreal-book.jpg', 'Brand New', 899.99, 8, 2),
('Cobalt Tab S', 3, 3, 'products/cobalt-tab.jpg', 'Second Hand', 249.50, 5, 3),
('Delta Sound Pro', 4, 4, 'products/delta-sound.jpg', 'Brand New', 129.99, 20, 4),
('Everest Watch 2', 5, 5, 'products/everest-watch.jpg', 'Brand New', 179.99, 15, 5),
('Fable Cam X', 6, 6, 'products/fable-cam.jpg', 'Second Hand', 349.00, 4, 6),
('Grove Speaker Mini', 7, 7, 'products/grove-speaker.jpg', 'Brand New', 59.99, 30, 7),
('Helix View 27', 8, 8, 'products/helix-view.jpg', 'Brand New', 229.99, 10, 8),
('Indigo Keys 87', 9, 9, 'products/indigo-keys.jpg', 'Second Hand', 74.99, 6, 9),
('Juniper Mouse Air', 10, 10, 'products/juniper-mouse.jpg', 'Brand New', 39.99, 25, 10),
('Kestrel Router AX', 11, 11, 'products/kestrel-router.jpg', 'Brand New', 119.99, 14, 11),
('Lumen Print 200', 12, 12, 'products/lumen-print.jpg', 'Second Hand', 89.50, 7, 12),
('Meridian Play 5', 13, 13, 'products/meridian-play.jpg', 'Brand New', 399.99, 9, 13),
('Noble Mic USB', 14, 14, 'products/noble-mic.jpg', 'Brand New', 84.99, 18, 14),
('Orion Beam HD', 15, 15, 'products/orion-beam.jpg', 'Second Hand', 279.00, 3, 15),
('Pioneer Drive 1TB', 16, 16, 'products/pioneer-drive.jpg', 'Brand New', 69.99, 22, 16),
('Quartz Power 20K', 17, 17, 'products/quartz-power.jpg', 'Brand New', 49.99, 40, 17),
('Raven Webcam HD', 18, 18, 'products/raven-webcam.jpg', 'Second Hand', 54.99, 11, 18),
('Summit Draw Pad', 19, 19, 'products/summit-pad.jpg', 'Brand New', 159.99, 13, 19),
('Terra Reader 6', 20, 20, 'products/terra-reader.jpg', 'Brand New', 139.99, 16, 20);

INSERT INTO orders (customer_id, location_id, order_date) VALUES
(1, 1, '2025-01-01'), (2, 2, '2025-01-02'), (3, 3, '2025-01-03'), (4, 4, '2025-01-04'), (5, 5, '2025-01-05'),
(6, 6, '2025-01-06'), (7, 7, '2025-01-07'), (8, 8, '2025-01-08'), (9, 9, '2025-01-09'), (10, 10, '2025-01-10'),
(11, 11, '2025-01-11'), (12, 12, '2025-01-12'), (13, 13, '2025-01-13'), (14, 14, '2025-01-14'), (15, 15, '2025-01-15'),
(16, 16, '2025-01-16'), (17, 17, '2025-01-17'), (18, 18, '2025-01-18'), (19, 19, '2025-01-19'), (20, 20, '2025-01-20');

INSERT INTO order_details (order_id, product_id, discount_coupon, quantity, price_at_order, delivery_type, final_discounted_price, order_status, payment_type, payment_status) VALUES
(1, 1, 1, 1, 499.99, 'House Delivery', 569.99, 'Completed', 'Credit Card', 'Paid'),
(2, 2, 2, 1, 899.99, 'Pick up', 889.99, 'Completed', 'Debit Card', 'Paid'),
(3, 3, 3, 1, 249.50, 'House Delivery', 309.50, 'Shipping', 'COD', 'Pending'),
(4, 4, 4, 2, 129.99, 'Pick up', 239.98, 'Completed', 'Credit Card', 'Paid'),
(5, 5, 5, 1, 179.99, 'House Delivery', 229.99, 'Shipping', 'Debit Card', 'Paid'),
(6, 6, 6, 1, 349.00, 'Pick up', 343.00, 'Pending', 'COD', 'Pending'),
(7, 7, 7, 3, 59.99, 'House Delivery', 242.97, 'Completed', 'Credit Card', 'Paid'),
(8, 8, 8, 1, 229.99, 'Pick up', 221.99, 'Completed', 'Debit Card', 'Paid'),
(9, 9, 9, 1, 74.99, 'House Delivery', 140.99, 'Shipping', 'COD', 'Pending'),
(10, 10, 10, 2, 39.99, 'Pick up', 69.98, 'Completed', 'Credit Card', 'Paid'),
(11, 11, 11, 1, 119.99, 'House Delivery', 182.99, 'Pending', 'Debit Card', 'Pending'),
(12, 12, 12, 1, 89.50, 'Pick up', 77.50, 'Completed', 'COD', 'Paid'),
(13, 13, 13, 1, 399.99, 'House Delivery', 460.99, 'Shipping', 'Credit Card', 'Paid'),
(14, 14, 14, 2, 84.99, 'Pick up', 155.98, 'Completed', 'Debit Card', 'Paid'),
(15, 15, 15, 1, 279.00, 'House Delivery', 337.00, 'Pending', 'COD', 'Pending'),
(16, 16, 16, 2, 69.99, 'Pick up', 123.98, 'Completed', 'Credit Card', 'Paid'),
(17, 17, 17, 1, 49.99, 'House Delivery', 105.99, 'Shipping', 'Debit Card', 'Paid'),
(18, 18, 18, 1, 54.99, 'Pick up', 36.99, 'Completed', 'COD', 'Paid'),
(19, 19, 19, 1, 159.99, 'House Delivery', 215.99, 'Pending', 'Credit Card', 'Pending'),
(20, 20, 20, 1, 139.99, 'Pick up', 116.99, 'Completed', 'Debit Card', 'Paid');

INSERT INTO ratings (customer_id, product_id, order_detail_id, product_rating, seller_rating, description, rating_date) VALUES
(1, 1, 1, 5, 'Legit Seller', N'Excellent product and fast service.', '2025-01-05'),
(2, 2, 2, 4, 'Legit Seller', N'Works well and arrived as described.', '2025-01-06'),
(3, 3, 3, 4, 'Refurbish Store', N'Good value for a used tablet.', '2025-01-07'),
(4, 4, 4, 5, 'Legit Seller', N'Clear sound and easy setup.', '2025-01-08'),
(5, 5, 5, 5, 'Legit Seller', N'Comfortable and reliable watch.', '2025-01-09'),
(6, 6, 6, 3, 'Refurbish Store', N'Camera is in acceptable condition.', '2025-01-10'),
(7, 7, 7, 5, 'Legit Seller', N'Great speaker for its size.', '2025-01-11'),
(8, 8, 8, 4, 'Legit Seller', N'Bright display with good colors.', '2025-01-12'),
(9, 9, 9, 4, 'Refurbish Store', N'Keyboard works as expected.', '2025-01-13'),
(10, 10, 10, 5, 'Legit Seller', N'Lightweight and responsive mouse.', '2025-01-14'),
(11, 11, 11, 5, 'Legit Seller', N'Easy to configure router.', '2025-01-15'),
(12, 12, 12, 3, 'Refurbish Store', N'Printer is useful for home projects.', '2025-01-16'),
(13, 13, 13, 5, 'Legit Seller', N'Console performs great.', '2025-01-17'),
(14, 14, 14, 4, 'Legit Seller', N'Microphone produces clear audio.', '2025-01-18'),
(15, 15, 15, 3, 'Refurbish Store', N'Projector works well in a dark room.', '2025-01-19'),
(16, 16, 16, 5, 'Legit Seller', N'Fast and dependable storage.', '2025-01-20'),
(17, 17, 17, 4, 'Legit Seller', N'Good battery capacity.', '2025-01-21'),
(18, 18, 18, 4, 'Refurbish Store', N'Webcam gives a clear picture.', '2025-01-22'),
(19, 19, 19, 5, 'Legit Seller', N'Great drawing tablet for the price.', '2025-01-23'),
(20, 20, 20, 4, 'Legit Seller', N'Reader is light and easy to use.', '2025-01-24');
 