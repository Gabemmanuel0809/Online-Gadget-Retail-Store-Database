## My Desicions

# Locations To Customers/Sellers[Relationship: One-to-Many]
A Customer/Seller can only have one location but a location can be used by
many Customers/Sellers at a time

# Sellers to Brand[Relationship: Many-to-Many] 
A Seller can be associated with one or many brands and a brand 
can also be associated with one or many sellers in order to make 
this a clean one-to-many relationship I created the junction table
named seller_association to handle it.

# Sellers to Product[Relationship: One-to-Many]
A Seller can have one or many Products but a Product can only have one Seller 

# Product to Brands[Relationship: One-to-Many]
A Product can only be linked to one Brand, but a Brand can be linked to many Products

# Customer to Order[Relationship: One-to-Many]
A Customer can have one or many orders over time but an order can only belong to a 
single customer

# Order to Order Details[Relationship: One-to-Many]
An Order can be connected to one or many Order Detail, but An Order Detail can only
point to a single Order

# Discount to Order Details[Relationship: One-to-Many]
A Discount can be linked to one or many orders at a time, but an order can only use 
one voucher at a time

# Ratings To Seller & Product[Relationship: One-to-Many]
A Customer Rating can be linked to a single Seller and Product but a Seller and Product 
can be rated many times over time 

# Index & Views 
I created two views named "vw_customer_orders" and vw_product_ratings so 
it could be easily reused by any one using this database, for the indexes I 
added two non clustered index named "idx_ord_item" and "idx_ord_date_address"
to speed up querying order_id, product_id, order_date, and location_id

# Stored Procedures and Transactions 
I created a stored procedure named RequestOrder to easily handle multi table updates
and wrapped it inside a transaction so if anything happens the Database could just rollback
the changes made safely.