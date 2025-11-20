select count(*) from northwind.suppliers;
select sum(Salary) from northwind.employees;
select min(unitprice) from northwind.products;
select avg(unitprice) from northwind.products;
select max(unitprice) from northwind.products;
select SupplierID, count(*) from northwind.products group by SupplierID;
select categoryID, avg(UnitPrice) from northwind.products group by CategoryID;
select SupplierID, count(*) from northwind.products group by SupplierID having count(*) >= 5;
select productID, productName, unitprice * unitsinstock from northwind.products order by UnitPrice * UnitsInStock desc, productname asc;