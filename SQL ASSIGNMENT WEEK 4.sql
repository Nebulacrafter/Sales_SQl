--Creating sales column
select OrderID,
OrderDate,
ProductName,
Category,
Quantity,
UnitPrice,
ExpensesPerunit, 
SalesRep,
Region,
(quantity*UnitPrice) as Sales
From Sales_order;
Go
--Creating expenses column
select OrderID,
OrderDate,
ProductName,
Category,
Quantity,
UnitPrice,
ExpensesPerunit, 
SalesRep,
Region,
(Quantity*UnitPrice) as Sales,
(Quantity*ExpensesPerUnit) as Expenses
From Sales_order;
Go


select OrderID,
OrderDate,
ProductName,
Category,
Quantity,
UnitPrice,
ExpensesPerunit, 
SalesRep,
Region,
(quantity*UnitPrice) as Sales,
(Quantity*ExpensesPerUnit) as Expenses,
(quantity*UnitPrice)-(Quantity*ExpensesPerUnit) as Profit
From Sales_order;
Go


select OrderID,
OrderDate,
ProductName,
Category,
Quantity,
UnitPrice,
ExpensesPerunit, 
SalesRep,
Region,
(quantity*UnitPrice) as Sales,
(Quantity*ExpensesPerUnit) as Expenses,
(quantity*UnitPrice)-(Quantity*ExpensesPerUnit) as Profit,
((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 as ProfitPercentage
From Sales_order;
Go


select*
From ( Select OrderID,
OrderDate,
ProductName,
Category,
Quantity,
UnitPrice,
ExpensesPerunit, 
SalesRep,
Region,
(quantity*UnitPrice) as Sales,
(Quantity*ExpensesPerUnit) as Expenses,
(quantity*UnitPrice)-(Quantity*ExpensesPerUnit) as Profit,
((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 as ProfitPercentage,
   Case
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 < 5 Then 'low'
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 BETWEEN 5 AND 15 Then 'Average'
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 > 15 Then 'High'
   Else 'N/A'
   End as ProfitCategory
From sales_order) as subquery
Where ProfitCategory='High'
AND Region='North';
Go


select*
From ( Select OrderID,
OrderDate,
ProductName,
Category,
Quantity,
UnitPrice,
ExpensesPerunit, 
SalesRep,
Region,
(quantity*UnitPrice) as Sales,
(Quantity*ExpensesPerUnit) as Expenses,
(quantity*UnitPrice)-(Quantity*ExpensesPerUnit) as Profit,
((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 as ProfitPercentage,
   Case
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 < 5 Then 'low'
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 BETWEEN 5 AND 15 Then 'Average'
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 > 15 Then 'High'
   Else 'N/A'
   End as ProfitCategory
From sales_order) as subquery
Where ProfitCategory='High'
AND Region='North'
AND OrderDate > '2024-06-01';
Go

select*
From ( Select OrderID,
OrderDate,
ProductName,
Category,
Quantity,
UnitPrice,
ExpensesPerunit, 
SalesRep,
Region,
(quantity*UnitPrice) as Sales,
(Quantity*ExpensesPerUnit) as Expenses,
(quantity*UnitPrice)-(Quantity*ExpensesPerUnit) as Profit,
((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 as ProfitPercentage,
   Case
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 < 5 Then 'low'
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 BETWEEN 5 AND 15 Then 'Average'
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 > 15 Then 'High'
   Else 'N/A'
   End as ProfitCategory
From sales_order) as subquery
Where SalesRep='John Doe'
OR ProfitPercentage>20;
Go


select*
From ( Select OrderID,
OrderDate,
ProductName,
Category,
Quantity,
UnitPrice,
ExpensesPerunit, 
SalesRep,
Region,
(quantity*UnitPrice) as Sales,
(Quantity*ExpensesPerUnit) as Expenses,
(quantity*UnitPrice)-(Quantity*ExpensesPerUnit) as Profit,
((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 as ProfitPercentage,
   Case
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 < 5 Then 'low'
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 BETWEEN 5 AND 15 Then 'Average'
   When ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 > 15 Then 'High'
   Else 'N/A'
   End as ProfitCategory
From sales_order) as subquery
Where Profit<500
AND Region='South';
Go


Select 
      Region,
      Sum(Sales) as TotalSales,
	  Sum(Profit) as TotalProfit,
	  Avg(ProfitPercentage) as AverageProfitPercentage
From( Select Region,
             (quantity*UnitPrice) as Sales,
             (Quantity*ExpensesPerUnit) as Expenses,
             (quantity*UnitPrice)-(Quantity*ExpensesPerUnit) as Profit,
             ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 as ProfitPercentage
        From sales_order) as SubQuery
        Group By Region
        Having Sum(Sales) > 50000;
Go


Select 
      SalesRep,
	  Avg(ProfitPercentage) as AverageProfitPercentage,
      Case
      when Avg(ProfitPercentage) > 15 then 'Outstanding'
      When Avg(ProfitPercentage) BETWEEN 10 AND 15 Then 'Good'
      When Avg(ProfitPercentage) < 10 Then 'NeedsImprovement'
      Else 'N/A'
      End as Performance_Label
From( Select SalesRep,
             ((quantity*UnitPrice)-(Quantity*ExpensesPerUnit))/(quantity*UnitPrice)*100 as ProfitPercentage
        From sales_order) as SubQuery
    Group By SalesRep;
Go


Select Top 5
       Sum(Quantity) as TotalQuantity,
       ProductName
From( Select Quantity,
             ProductName
      From sales_order) as subquery
 Group By ProductName
 Order By Sum(Quantity) DESC;
 Go
 

 Select Top 5
        ProductName,
        Sum((Sales + Profit)) as combinedRevenue
From(Select  ProductName,
             (quantity*UnitPrice) as Sales,
              (quantity*UnitPrice)-(Quantity*ExpensesPerUnit) as Profit
        From sales_order) as subquery
    Group By ProductName
    Order By combinedRevenue;
    Go