CREATE TABLE superstore (
    State VARCHAR(50),
    Postal_Code INT,
    Region VARCHAR(20),
    Product_ID VARCHAR(20),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(255),
    Sales DECIMAL(10,3),
    Quantity INT,
    Discount DECIMAL(4,2),
    Profit DECIMAL(10,4)
);

INSERT INTO superstore
(State, Postal_Code, Region, Product_ID, Category, Sub_Category,
 Product_Name, Sales, Quantity, Discount, Profit)
VALUES
('California', 94109, 'West', 'OFF-BI-10002026',
 'Office Supplies', 'Binders',
 'Ibico Recycled Linen-Style Covers', 62.496, 2, 0.20, 21.8736),

('California', 94109, 'West', 'TEC-AC-10000844',
 'Technology', 'Accessories',
 'Logitech Gaming G510s - Keyboard', 339.96, 4, 0.00, 122.3856),

('California', 94109, 'West', 'OFF-BI-10001575',
 'Office Supplies', 'Binders',
 'GBC Linen Binding Covers', 49.568, 2, 0.20, 17.3488),

('Pennsylvania', 19140, 'East', 'OFF-BI-10004632',
 'Office Supplies', 'Binders',
 'Ibico Hi-Tech Manual Binding System', 274.491, 3, 0.70, -228.7425),

('New York', 10035, 'East', 'TEC-PH-10000193',
 'Technology', 'Phones',
 'Jensen SMPS-640 - speaker phone', 137.94, 3, 0.00, 35.8644),

('Illinois', 60623, 'Central', 'TEC-AC-10003441',
 'Technology', 'Accessories',
 'Kingston Digital DataTraveler 32GB USB 2.0', 40.68, 3, 0.20, -7.119),

('California', 94122, 'West', 'FUR-FU-10000073',
 'Furniture', 'Furnishings',
 'Deflect-O Glassique Clear Desk Accessories', 30.8, 4, 0.00, 10.164);
 
 with product_wise_sales as(
 select product_ID, Product_Name, sum(Sales) as Product_Sales from superstore group by product_ID, Product_Name order by Product_Sales desc),
 running_sales as(
 select *, sum(Product_Sales) over(order by Product_Sales desc rows between unbounded preceding and 0 preceding) as running_sum,
 0.8*sum(Product_Sales) over() as total_sales
 from product_wise_Sales)
 select * from running_sales where running_sum <= total_sales;
 
 