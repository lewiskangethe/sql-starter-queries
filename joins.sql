use northwind;

-- 1. List the product id, product name, unit price and category name of all
-- products. Order by category name and within that, by product name.
select productID, productName, unitPrice, products.CategoryID, categories.CategoryID, categoryName 
from products 
inner join categories
on products.CategoryID = categories.CategoryID
order by CategoryName, ProductName;


-- 2. List the product id, product name, unit price and supplier name of all
-- products that cost more than $75. Order by product name.
select productID, productName, unitPrice, products.supplierID, suppliers.SupplierID, companyName, contactName
from products
inner join suppliers
on products.SupplierID = suppliers.SupplierID
where UnitPrice > 75
order by ProductName;

-- 3. List the product id, product name, unit price, category name, and supplier
-- name of every product. Order by product name.
select productID, productName, unitPrice, products.SupplierID, products.CategoryID, categoryName, companyName as supplier_name, contactName
from products
inner join categories
on products.categoryID = categories.categoryID
inner join suppliers
on products.SupplierID = suppliers.SupplierID
order by ProductName;

-- 4. What is the product name(s) and categories of the most expensive
-- products? HINT: Find the max price in a subquery and then use that in
-- your more complex query that joins products with categories
select productName, products.CategoryID, unitPrice, categoryName
from products
inner join categories
on products.CategoryID = categories.CategoryID
where UnitPrice = (select max(UnitPrice)
                   from products);
                   
-- 5. List the order id, ship name, ship address, and shipping company name of
-- every order that shipped to Germany.
select orderID, shipName, shipAddress, shipVia, shipperID, companyName, ShipCountry
from orders
inner join shippers
on orders.ShipVia = shippers.ShipperID
where ShipCountry = 'Germany';

-- 6. List the order id, order date, ship name, ship address of all orders that
-- ordered "Sasquatch Ale"?
select orders.orderID, orderDate, shipName, shipAddress, productID
from orders
inner join `order details`
on orders.OrderID = `order details`.OrderID
where productID = (select ProductID
                   from products
                   where ProductName = 'Sasquatch Ale');