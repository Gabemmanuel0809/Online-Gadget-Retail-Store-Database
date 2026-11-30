# Online Gadget Retail Store Database

## Requirements 
A Gadget Retail Store business wants to create an application where<br>
their sellers and customers can easily setup their accounts and <br>
get into business immediately, they also wants to keep track of order<br>
status per orders and its price snapshot history and date of orders so<br>
sellers can easily track whether their business performance raises or not<br>

## Identities and Attributes 
Location = [Location Name]<br>
Customer = [Fullname, Location Name, birthdate, phone number, email, facebook account id]<br>
Seller = [Fullname, Location Name, birthdate, Store Name, email, facebook account id]<br>
Brands = [Brand Name]<br>
Seller & Brands Association = [Seller, Brand]<br>
ProductTypes = [Product Type]<br>
Products = [Product model, Product type, quality, price, quantity, product status, seller]<br>
Order = [Customer, Location, Order Date]<br>
Discounts = [Discount Name, Availability Start, Availability End, Discount Status, Discount Price]<br>
Order Details = [Order, Product, Discount Coupon, Quantity, Price Snapshot, Delivery Type, Final Price, Order Status, Payment Type, Payment Status]<br>

## Defining Relationships
1.) A Customer/Sellers can only have one Location<br>
2.) A Location can be used by many Customer/Sellers<br>
3.) A Seller can be associated to one or many brands<br>
4.) A Brand can be associated to one or many seller<br> 
5.) A Product can be associated to one Seller and Brands<br>
6.) A Seller could have one or many Products<br>
7.) A Customer can be linked into one or many orders<br>
8.) An Order can only be linked to a single customer<br>
9.) An Order detail can only be linked to one order per time<br>
10.) An Order Detail can have none or one discount per time<br>
11.) A Discount can be used by one or many order per time<br> 
12.) A Customer can rate a Product and Seller per order<br> 
13.) A Product and Seller can be rated by one or many customers over time<br>

## ERD Table 
![ERD Diagram](LOGICAL/ERD.png)

## Features 
1.) Stored Procedure with a transaction inside<br>
2.) Indexes and Views<br>

## How to run 
1.) Import either implementation.sql or schema.dbml in your corresponding database application program<br>
2.) run the seeding.sql to populate the Database<br>
3.) Try the sample queries provided<br>
