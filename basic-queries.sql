products;
select ProductID, ProductName, UnitPrice from northwind.products;
select ProductID, ProductName, UnitPrice from northwind.products order by UnitPrice;
select ProductName, UnitPrice from northwind.products where UnitPrice < 7.50;
select ProductName, UnitsInStock, UnitPrice from northwind.products where UnitsInStock > 100 order by UnitPrice desc;
select ProductName, UnitsInStock, UnitPrice from northwind.products where UnitsInStock > 100 order by UnitPrice desc, ProductName asc;
select ProductName, UnitsinStock, UnitsOnOrder from northwind.products where UnitsInStock = 0 and UnitsOnOrder > 1 order by ProductName;
categories;
select * from northwind.categories;
select * from northwind.products where CategoryID = 8;
select FirstName, LastName from northwind.employees;
select FirstName, LastName, Title from northwind.employees where title like '%manager%';
select distinct title from northwind.employees;
select EmployeeID, FirstName, LastName, Salary from northwind.employees where salary between 2000 and 2500;
select * from northwind.suppliers;
select * from northwind.products where SupplierID = 4;



