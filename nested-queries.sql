SELECT productname,
       unitprice
FROM   northwind.products
WHERE  unitprice = (SELECT Max(unitprice)
                    FROM   northwind.products); 


SELECT orderid,
       shipname,
       shipaddress,
       shipvia
FROM   northwind.orders
WHERE  shipvia = (SELECT shipperid
                  FROM   northwind.shippers
                  WHERE  companyname = "federal shipping"); 


SELECT orderid
FROM   northwind.`order details`
WHERE  productid = (SELECT productid
                    FROM   northwind.products
                    WHERE  productname = 'Sasquatch Ale'); 


SELECT employeeid,
       firstname,
       lastname
FROM   northwind.employees
WHERE  employeeid = (SELECT employeeid
                     FROM   northwind.orders
                     WHERE  orderid = 10266); 


SELECT customerid,
       companyname,
       contactname
FROM   northwind.customers
WHERE  customerid = (SELECT customerid
                     FROM   northwind.orders
                     WHERE  orderid = 10266); 
