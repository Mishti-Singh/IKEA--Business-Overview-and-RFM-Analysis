SELECT COUNT(*) AS TotalRows FROM dbo.RetailCombined;
SELECT COUNT(*) AS FailedDates FROM dbo.RetailCombined WHERE InvoiceDate is NULL;
SELECT COUNT(*) AS FailedPrices FROM dbo.RetailCombined WHERE Price is NULL;