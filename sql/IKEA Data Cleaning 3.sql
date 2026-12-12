SELECT
   Invoice, Stockcode,Description,Quantity,
   COAlESCE(
     TRY_CONVERT(datetime2,InvoiceDate,120),
     TRY_CONVERT(datetime2,InvoiceDate,105)
   )AS InvoiceDate,
   TRY_CONVERT(decimal(10,2),Price) AS Price,
   Customer_ID,Country,'2009-2010' AS Sourcesheet
INTO dbo.RetailCombined
FROM dbo.[online_retail_II page 1]
UNION ALL
SElECT
Invoice, Stockcode,Description,Quantity,
   COAlESCE(
     TRY_CONVERT(datetime2,InvoiceDate,120),
     TRY_CONVERT(datetime2,InvoiceDate,105)
   )AS InvoiceDate,
   TRY_CONVERT(decimal(10,2),Price) AS Price,
   Customer_ID,Country,'2010-2011' AS Sourcesheet
FROM dbo.[online_retail_II page 2];