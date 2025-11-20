use northwind;
INSERT INTO suppliers(SupplierID, CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage)
VALUES(30, 'Stack Chasers Inc.', 'Lewis Kangethe', 'CEO', '123 Trap House', 'Buford', 'Georgia', 35400, 'USA', 5559876987, 5559876987, 'www.stackchasers.com');
select * from suppliers;

INSERT INTO products(ProductID, ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
VALUES(78, 'Borewors', 30, 6, '8 pieces', 15.000, 35, 50, 15, 0 );
select * from products;

select productID, productName, products.supplierID, companyName, contactName
from products
inner join suppliers
on products.supplierID = suppliers.SupplierID;

update products 
set unitPrice = unitPrice * 1.15
where productID = 78;

select * from products
where ProductID = 78;


delete from products
where productID = 78;

delete from suppliers 
where supplierID = 30;

select * from products;
select * from suppliers;



