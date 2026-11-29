DEFINE CSVLoader org.apache.pig.piggybank.storage.CSVExcelStorage(',', 'YES_MULTILINE', 'NOCHANGE', 'SKIP_INPUT_HEADER');

retail = LOAD 'B6.input' USING CSVLoader AS (InvoiceNo:chararray, StockCode:chararray, Description:chararray, Quantity:int, InvoiceDate:chararray, UnitPrice:double, CustomerID:chararray, Country:chararray);

uk = FILTER retail BY Country == 'United Kingdom' AND CustomerID IS NOT NULL AND CustomerID != '';
uk_ids = FOREACH uk GENERATE CustomerID;
uk_unique = DISTINCT uk_ids;
uk_group = GROUP uk_unique ALL;
uk_count = FOREACH uk_group GENERATE COUNT(uk_unique) AS TotalUniqueCustomers;
DUMP uk_count;

in_2009 = FILTER retail BY InvoiceDate MATCHES '.*2009.*';
invoice_ids = FOREACH in_2009 GENERATE InvoiceNo;
unique_invoices = DISTINCT invoice_ids;
invoice_group = GROUP unique_invoices ALL;
invoice_count = FOREACH invoice_group GENERATE COUNT(unique_invoices) AS TotalInvoices;
DUMP invoice_count;

france = FILTER retail BY Country == 'France';
revenue = FOREACH france GENERATE Quantity * UnitPrice AS Revenue;
revenue_group = GROUP revenue ALL;
total_revenue = FOREACH revenue_group GENERATE SUM(revenue.Revenue) AS TotalRevenue;
DUMP total_revenue;

by_country = GROUP retail BY Country;
country_items = FOREACH by_country GENERATE group AS Country, SUM(retail.Quantity) AS TotalQuantity;
all_countries = GROUP country_items ALL;
max_country = FOREACH all_countries GENERATE FLATTEN(TOP(1, 1, country_items));
DUMP max_country;
