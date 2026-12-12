SELECT COUNT(*) AS Missing_Customerid FROM dbo.RetailCombined WHERE Customer_ID is NULL;
SELECT COUNT(*) AS NegQuantity FROM dbo.RetailCombined WHERE QUANTITY<=0;
SELECT COUNT(*) AS MissingDesc FROM dbo.RetailCombined WHERE Description is NULL;
SELECT
   Invoice, Stockcode,Description,Quantity,Price,InvoiceDate,Customer_ID,Country, COUNT(*) AS ExacDupeCount
FROM dbo.RetailCombined
GROUP BY Invoice, Stockcode,Description,Quantity,Price,InvoiceDate,Customer_ID,Country HAVING COUNT(*)>1;