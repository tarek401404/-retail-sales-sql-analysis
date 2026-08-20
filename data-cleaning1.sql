-- customers table cleaning

update customers
	set birthdate = STR_TO_DATE(trim(birthdate), '%Y-%m-%d'),
		joindate = str_to_date(trim(joindate), '%Y-%m-%d');
        
alter table customers
modify column birthdate date,
modify column joindate date;

select*
from customers;

with duplicates as (
select*,
row_number() over(partition by  FirstName, LastName, Gender, BirthDate, City, JoinDate) as row_num
from customers)

select*
 from duplicates 
where row_num > 1;

select*
from customers 
where customerid is null
or firstname is null
or lastname is null
or gender is null
or birthdate is null
or city is null
or joindate is null;

select distinct gender
from customers;

alter table customers
modify customerid varchar(20);

alter table customers
add primary key (customerid);

		-- products table cleaning

select* 
from products
where CostPrice < 0
or UnitPrice < 0;

alter table products
	modify ProductID varchar(20);
    
    alter table products
    add primary key (productid);
    
    with duplicates as (
    select *,
    row_number() over(partition by ProductName, Category, SubCategory, UnitPrice, CostPrice order by ProductID) as row_num
    from products) 
    
    select* from duplicates
    where row_num >1;
    
		-- stores table cleaning
    
SELECT * FROM stores;

alter table stores
modify storeid varchar(20);

alter table stores 
add primary key (storeid);

select*,
row_number() over(partition by  StoreName, City, Region ) as row_num
from stores;

-- transaction table cleaning

update transaction
	set date = str_to_date(date, '%Y-%m-%d');

alter table transaction
modify column date date
;

with duplicates as(
select*,
		row_number() over(partition by TransactionID, Date, CustomerID, ProductID, StoreID, Quantity, Discount, PaymentMethod) as row_num
from transaction)

select *
from duplicates
where row_num >1;

select*
	from transaction
		where TransactionID is null
		or Date is null 
		or CustomerID is null 
		or ProductID is null 
		or StoreID is null 
		or Quantity is null 
		or Discount is null 
		or PaymentMethod is null;

ALTER TABLE transaction
modify column transactionid varchar(20) not NULL;

alter table transaction
add primary key (transactionid);

select *
	from transaction 
		where Quantity < 0
		or discount <0
        or discount >1;

select *
from transaction as tran
left join customers as cust
on tran.CustomerID = cust.CustomerID
where cust.customerid is null;

select *
from transaction as tran
left join products as pro
on tran.productid = pro.ProductID
where pro.ProductID is null;

select *
from transaction as tran
left join stores as store
on store.storeid = tran.StoreID
where store.storeid is null;
