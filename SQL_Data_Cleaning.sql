CREATE DATABASE Final_Project;


USE Final_Project;
GO

SELECT TOP 10 *
FROM dbo.Final_Projject;

select count(*) as total_rows 
from Final_Projject

SELECT COUNT(*) AS TotalColumns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Final_Projject';


select top 20 item_id from Final_projject
--Item Id 
select count(*)  as total_rows,
sum(case when item_id is null or ltrim(rtrim(item_id)) = '' then 1 else 0 end) as no_ofnuuls
from Final_projject -- no of nulls 

select count(*) as total_rows,
sum(case when try_cast(item_id as int) is null then 1 else 0 end) as non_numerical_value
from Final_projject -- non numerical value 

select  item_id,count(*) as no_of_duplicates
from Final_projject
group by item_id
having count(item_id)>1
order by no_of_duplicates desc    --number of duplicates 

select *
from Final_projject
where try_cast(item_id as int) is null   -- to show nulls 
   OR ltrim(rtrim(item_id)) = ''    

---cleaining 

DROP TABLE IF EXISTS dbo.clean_ecommerce;
GO
DROP TABLE IF EXISTS clean_ecommerce;
GO
select * 
into clean_ecommerce  -- import not null to the clean table 
from Final_projject
where item_id is  not null 
and ltrim(rtrim(item_id)) <> ' '

select * from clean_ecommerce

select count(*) as dirt
from Final_projject

select count(*) as clean 
from clean_ecommerce

select top 50 * from clean_ecommerce

select * from clean_ecommerce where try_cast(item_id as int ) is null 
 delete from clean_ecommerce where item_id = '(Frozen)_SC4545FRS"'    -- remove non numerical

select count(*) ,
sum(case when item_id is null or ltrim(rtrim(item_id)) = ' ' then 1 else 0 end)
from clean_ecommerce -- check nulls 

select count(*) , sum( case when try_cast(item_id as int ) is null then 1 else 0 end) 
from clean_ecommerce -- check non numerical

select count(*) 
from clean_ecommerce
group by item_id 
having count(*) >1 -- check duplicates 

select top 50 * from clean_ecommerce	
--status 
select count(*) as all_rows , 
sum(case when status is null or ltrim(rtrim(status)) = ' ' then 1 else 0 end) as no_of_nulls 
from clean_ecommerce

select  count(*),status
from clean_ecommerce
group by status
order by count(*) desc

update clean_ecommerce 
set status = ltrim(rtrim(status))

update clean_ecommerce
set status = 
case when status is null or ltrim(rtrim(status)) = ' ' or LTRIM(RTRIM(status)) in ('\N')  then 'Unknown'
when lower(status) in ('complete','paid') then 'Complete'
when lower(status) in('canceled') then 'Canceled'
when lower(status) in ('order_refunded', 'refund') then ('Refunded')
when lower(status) in ('payment_review','pending','processing','received','pending_paypal','holded') then 'In Progress'
when lower(status) in ('cod') then 'Payment Related'
when lower(status) in ('closed') then 'Closed'
when lower(status) in ('fraud') then 'Fraud'
when lower(status) in ('exchange') then 'Exchange'
else status end 

select  count(*),status
from clean_ecommerce
group by status
order by count(*) desc


select top 50 *  from clean_ecommerce
--created at
select count(*) as all_rows , 
sum(case when created_at is null
or ltrim(rtrim(created_at)) = ' ' 
or LTRIM(rtrim(created_at)) = '\N' 
then 1 else 0 end) as no_of_nulls 
from clean_ecommerce

--sku clean
select top 50 sku from clean_ecommerce

select count(*) as all_rows , 
sum(case when sku is null 
or ltrim(rtrim(sku)) = '' 
or LTRIM(rtrim(sku)) = '\N' 
then 1 else 0 end) as no_of_nulls 
from clean_ecommerce


select * -- to show data 
from clean_ecommerce
where sku is null or ltrim(rtrim(sku)) = ' ' or  LTRIM(RTRIM(sku)) = '\N'


update clean_ecommerce
set sku = 'Unkown'
where sku is null or ltrim(rtrim(sku))= ''

select sku , count(*) as count_of_unkown
from clean_ecommerce 
where sku = 'Unkown'
group by sku 

--price 
select top 50 * from clean_ecommerce
select count(*) as all_rows , 
sum(case when price is null 
or ltrim(rtrim(price)) = '' 
or LTRIM(rtrim(price)) = '\N' 
then 1 else 0 end) as no_of_nulls 
from clean_ecommerce

select price 
from clean_ecommerce
where  price is null 
or ltrim(rtrim(price)) = '' 
or LTRIM(rtrim(price)) = '\N' 

select count(*) as non_neumeric        --non numerical price  
from clean_ecommerce
where try_cast(ltrim(rtrim(price)) as float) is null 

select count(*) as negatice_price  --negatice price 
from clean_ecommerce
where try_cast(ltrim(rtrim(price)) as float) <=0

drop table if exists new_clean_ecommerce 


select *
into new_clean_ecommerce 
from clean_ecommerce
where try_cast(ltrim(rtrim(price)) as float ) > 0

select count(*) from new_clean_ecommerce --check non numerical
where try_cast(ltrim(rtrim(price)) as float ) is null 

select count(*) from new_clean_ecommerce --check negative 
where try_cast(ltrim(rtrim(price)) as float ) <=0

--order quantity 
select top 50 * from new_clean_ecommerce

select count(*) , -- numbers of nulls 
sum(case when qty_ordered is null or ltrim(rtrim(qty_ordered)) in ('','\N') then 1 else 0 end)
from new_clean_ecommerce

select count(*) -- non nymerical
from new_clean_ecommerce
where try_cast(ltrim(rtrim(qty_ordered)) as int) is null

select count(*) -- nnegative quantity 
from new_clean_ecommerce
where try_cast(ltrim(rtrim(qty_ordered)) as int) <= 0

select top 50 * from new_clean_ecommerce

--grand total
select count(*) ,  ---nullssss
sum(case when grand_total is null or ltrim(rtrim(grand_total)) in ('','\N') then 1 else 0 end)
from new_clean_ecommerce

select sum( case when try_cast(ltrim(rtrim(grand_total)) as float) is null then 1 else 0 end)
from new_clean_ecommerce  --- non numerical 

select count(*) , grand_total from new_clean_ecommerce
where try_cast(ltrim(rtrim(grand_total)) as float) <=0
group by grand_total   --- check the negative grand total

select status ,       -- to check the negative to the status 
count(*) as total_orders , 
sum(try_cast(ltrim(rtrim(grand_total)) as float)) as total_grand
from new_clean_ecommerce
where try_cast(ltrim(rtrim(grand_total)) as float) <=0
group by status 
order by total_orders desc 

select top 100 * from new_clean_ecommerce
where status = 'Complete' 
and try_cast(ltrim(rtrim(grand_total)) as float) <= 0

--increment id 

select top 50 * from new_clean_ecommerce

select count(*) ,    --nullsss
sum(case when increment_id is null or ltrim(rtrim(increment_id))  in('','\N') then 1 else 0 end)
from new_clean_ecommerce

select count(*),        -- not nummerical
sum(case when try_cast(ltrim(rtrim(increment_id)) as int) is null  then 1 else 0 end)
from new_clean_ecommerce

select increment_id --show non numerical data
from new_clean_ecommerce
where try_cast(ltrim(rtrim(increment_id)) as int) is null

select increment_id ,left(increment_id,charindex('-',increment_id)-1) --clean increment id 
from new_clean_ecommerce
where increment_id like '%-%'

update new_clean_ecommerce --update increment id 
set increment_id = left(increment_id, charindex('-',increment_id)-1) 
where increment_id like '%-%'

-- category name 

select top 50 * from new_clean_ecommerce

select category_name_1 , count(*) as the_count 
from new_clean_ecommerce
group by category_name_1
order by category_name_1 desc

update new_clean_ecommerce
set category_name_1 = 
case when category_name_1 is null 
or ltrim(rtrim(category_name_1)) in ('','\N') then 'Others' else category_name_1 end 

--sales commision code 

select top 50 * from new_clean_ecommerce

select count(*) as no_of_rows, 
sum( case when sales_commission_code is null 
or ltrim(rtrim(sales_commission_code)) in('','\N') then 1 else 0 end) as no_of_nulls 
from new_clean_ecommerce 

update new_clean_ecommerce 
set sales_commission_code = 'Unkown'
where sales_commission_code is null or ltrim(rtrim(sales_commission_code)) in ('','\N') 

--discount amount 
select count(*) as no_of_rows,           --nullss
sum( case when discount_amount is null 
or ltrim(rtrim(discount_amount)) in('','\N') then 1 else 0 end) as no_of_nulls 
from new_clean_ecommerce 

select count(*) , discount_amount                  -- non numerical
from new_clean_ecommerce
where try_cast(ltrim(rtrim(discount_amount)) as float) is null
group by discount_amount

select count(*) , discount_amount                    -- negative
from new_clean_ecommerce
where try_cast(ltrim(rtrim(discount_amount)) as float) < 0
group by discount_amount


drop table if exists new_data_clean_ecommerce;

select *                                     -- impot data
into new_data_clean_ecommerce
from new_clean_ecommerce
where try_cast(ltrim(rtrim(discount_amount)) as float) >= 0
and try_cast(ltrim(rtrim(discount_amount)) as float) is  not null

select count(*) as no_of_rows,           -- check nullss
sum( case when discount_amount is null 
or ltrim(rtrim(discount_amount)) in('','\N') then 1 else 0 end) as no_of_nulls 
from new_data_clean_ecommerce 

select count(*) , discount_amount                  -- check non numerical
from new_data_clean_ecommerce
where try_cast(ltrim(rtrim(discount_amount)) as float) is null
group by discount_amount

select count(*) , discount_amount                    --  check negative
from new_data_clean_ecommerce
where try_cast(ltrim(rtrim(discount_amount)) as float) < 0
group by discount_amount


--payment method 
select top 50 * from new_data_clean_ecommerce
select payment_method from new_data_clean_ecommerce

select count(*) as no_of_rows,           -- check nullss
sum( case when payment_method is null 
or ltrim(rtrim(payment_method)) in('','\N') then 1 else 0 end) as no_of_nulls 
from new_data_clean_ecommerce

select count(*) , payment_method  --show data 
from new_data_clean_ecommerce
group by payment_method
order by count(*) desc 

update new_data_clean_ecommerce
SET payment_method = LTRIM(RTRIM(payment_method));


update new_data_clean_ecommerce
set payment_method = 
case        
        when ltrim(rtrim(payment_method)) = 'cod'
        then 'Cash on Delivery'

        when ltrim(rtrim(payment_method)) IN ('payaxis', 'easypay', 'easypay_ma', 'jazzwallet', 'jazzvoucher', 'bankalfalah', 'ublcreditcard', 'internetbanking', 'mcblite')
        then 'Online Payment'

        when ltrim(rtrim(payment_method)) IN ('customercredit', 'productcredit')
        then 'Credit'

        when ltrim(rtrim(payment_method)) IN ('cashatdoorstep')
        then 'Cash at Doorstep'

        else 'Other' end 
    
-- working date 
select top 50 * from new_data_clean_ecommerce
select top 50 [Working Date] from new_data_clean_ecommerce

select count(*)  as total_nulls ,
sum(case when [Working Date] is null or ltrim(rtrim([Working Date])) in ('','\N') then 1 else 0 end) 
from new_data_clean_ecommerce

select count(*) as non_date  , 
sum(case when try_cast(ltrim(rtrim([Working Date])) as date) is null then 1 else 0 end)
from new_data_clean_ecommerce

update new_data_clean_ecommerce
set [Working Date] = try_cast(ltrim(rtrim([Working Date])) as date )

--bi status 
select top 50 * from new_data_clean_ecommerce

select count(*)  as total_nulls ,
sum(case when [BI Status] is null or ltrim(rtrim([BI Status])) in ('','\N') then 1 else 0 end) 
from new_data_clean_ecommerce

select count(*) , [BI Status]
from new_data_clean_ecommerce
group by [BI Status]
order by [BI Status] desc

select * from new_data_clean_ecommerce
where [BI Status] = '#REF!'

update new_data_clean_ecommerce
set [BI Status] = 'Unkown'
where [BI Status] = '#REF!'

--MV
select top 50 * from new_data_clean_ecommerce

alter table new_data_clean_ecommerce
add Clean_MV  float ;
go

update new_data_clean_ecommerce
set Clean_MV = 
try_cast(ltrim(rtrim(price)) as float) 
* try_cast(ltrim(rtrim(qty_ordered)) as float) 

select Clean_MV from new_data_clean_ecommerce

--alter table new_data_clean_ecommerce drop column MV

update new_data_clean_ecommerce
set price = try_cast(ltrim(rtrim(price)) as float)

--year 
select count(*) ,   -- to check if working date colunm = created at column or not
sum( case when try_cast([Working Date] as date) = try_cast(created_at as date ) then 1 else 0 end)
from new_data_clean_ecommerce
/*alter table new_data_clean_ecommerce drop column [Working Date]*/

select top 50 year , month ,[Customer Since], [M-Y] , fy, [customer id]  from new_data_clean_ecommerce

select top 50 * from new_data_clean_ecommerce

alter table new_data_clean_ecommerce add Clean_Year int 

update new_data_clean_ecommerce
set Clean_Year = year(try_cast(ltrim(rtrim(created_at)) as date))

select Clean_Year from new_data_clean_ecommerce

select count(*) , 
sum(case when Clean_Year is null or  ltrim(rtrim(Clean_Year)) in ('','\N') then 1 else 0 end )  
from new_data_clean_ecommerce

select count(*) as count_of_each_years , Clean_Year
from new_data_clean_ecommerce
group by Clean_Year

--month
select top 50 year , month ,[Customer Since], [M-Y] , fy, [customer id]  from new_data_clean_ecommerce

select top 50 * from new_data_clean_ecommerce

alter table new_data_clean_ecommerce add Clean_Month varchar(20)
alter table new_data_clean_ecommerce add Clean_Month_No int

update new_data_clean_ecommerce
set Clean_Month_No = month(try_cast(ltrim(rtrim(created_at)) as date))

update new_data_clean_ecommerce
set Clean_Month = DATENAME(month,(try_cast(ltrim(rtrim(created_at)) as date)))

select Clean_Month from new_data_clean_ecommerce

select count(*) , 
sum(case when Clean_Month is null or  ltrim(rtrim(Clean_Month)) in ('','\N') then 1 else 0 end )  
from new_data_clean_ecommerce

select count(*) as count_of_each_years , Clean_Month
from new_data_clean_ecommerce
group by Clean_Month

--customer since 
select top 50 year , month ,[Customer Since], [M-Y] , fy, [customer id]  from new_data_clean_ecommerce

select top 50 * from new_data_clean_ecommerce
select count(*), [Customer Since] 
from new_data_clean_ecommerce
group by [Customer Since]

select count(*) 
from new_data_clean_ecommerce
where [Customer Since]  in ('12' , '7','8','5','1','9','10','4','11','6','3','2017','2016','2','2018')


--my 
select top 50 * from new_data_clean_ecommerce
alter table new_data_clean_ecommerce add  MY_clean varchar(20)
update new_data_clean_ecommerce
set MY_clean = CONCAT(Clean_Year,'-', Clean_Month_No)

select count(*), MY_clean 
from new_data_clean_ecommerce
group by MY_clean

--fy 
select top 50 * from new_data_clean_ecommerce

update new_data_clean_ecommerce 
set FY = [Customer ID]
where [Customer ID] like 'FY%'

select count(*), FY 
from new_data_clean_ecommerce
group by FY

select top 100 fy
from new_data_clean_ecommerce
where MY_clean in ('2016-8','2017-4','2016-11','2017-6','2016-7')

update new_data_clean_ecommerce
set fy =
case when ltrim(rtrim(MY_clean)) in ('2016-8','2017-4','2016-11','2017-6','2016-7')
 then 'FY17' else fy end 

update new_data_clean_ecommerce
set FY = 'FY17'
where ltrim(rtrim(FY)) = '2016-11';

select count(*) as count_of_fy, FY 
from new_data_clean_ecommerce
group by FY

--customer id 

select top 50 * from new_data_clean_ecommerce

select count(*) , [customer id]
from new_data_clean_ecommerce
group by [customer id]
order by count(*)

update new_data_clean_ecommerce
SET [Customer ID] = [Column 21]
WHERE LTRIM(RTRIM([Customer ID])) LIKE 'FY%'
  AND [Column 21] IS NOT NULL
  AND LTRIM(RTRIM([Column 21])) <> '';

update new_data_clean_ecommerce
set [Customer ID] = ltrim([Customer ID])

select [Customer ID] from new_data_clean_ecommerce

select count(*) ,
sum(case when item_id is null or ltrim(rtrim([Customer ID])) = ' ' then 1 else 0 end)
from new_data_clean_ecommerce -- check nulls

 select count(*) 
from new_data_clean_ecommerce
where try_cast(ltrim(rtrim([Customer ID])) as int) <0   -- check negative customer id 



select top 50 * from new_data_clean_ecommerce

alter table new_data_clean_ecommerce drop column [Column 21],[Column 22],[Column 23],[Column 24],[Column 25]
/*update new_data_clean_ecommerce
set qty_ordered = try_cast(ltrim(rtrim(qty_ordered)) as float) */

USE Final_Project;
GO


select 
    count(*) as clean_rows,
    sum(case when item_id is null then 1 else 0 end) as missing_item_id,
    sum(case when try_cast(price as float) <= 0 then 1 else 0 end) as invalid_price,
    sum(case when try_cast(qty_ordered as int) <= 0 then 1 else 0 end) as invalid_quantity,
    sum(case when status is null or ltrim(rtrim(status)) = '' then 1 else 0 end) as missing_status
from new_data_clean_ecommerce;