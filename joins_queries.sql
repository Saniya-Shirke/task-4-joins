1.INNER JOIN: Customers and Invoices
SELECT
  c.CustomerId,
  c.FirstName,
  c.LastName,
  i.InvoiceId,
  i.InvoiceDate,
  i.Total
FROM customer c
INNER JOIN invoices i
ON c.CustomerId = i.CustomerId;

2.LEFT JOIN: Customers with no orders
SELECT
  c.CustomerId,
  c.FirstName,
  c.LastName
FROM customer c
LEFT JOIN invoices i
ON c.CustomerId = i.CustomerId
WHERE i.InvoiceId IS NULL;

3.Revenue per Track
SELECT
  t.TrackId,
  t.Name AS TrackName,
  SUM(ii.UnitPrice * ii.Quantity) AS Revenue
FROM invoice_items ii
JOIN tracks t ON ii.TrackId = t.TrackId
GROUP BY t.TrackId, t.Name
ORDER BY Revenue DESC;

4.Revenue per Genre
SELECT
  g.Name AS Genre,
  SUM(ii.UnitPrice * ii.Quantity) AS Revenue
FROM invoice_items ii
JOIN tracks t ON ii.TrackId = t.TrackId
JOIN genres g ON t.GenreId = g.GenreId
GROUP BY g.Name
ORDER BY Revenue DESC;
