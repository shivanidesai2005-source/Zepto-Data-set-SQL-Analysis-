use zepto;

select * from zepto_v1;
select count(*) from zepto_v2;

#differrent product category #
SELECT DISTINCT category
FROM zepto_v1
order by category asc ;

# use case function to find out the three category of products ligh ,low or medium #
select name , mrp ,
case 
	when mrp <= 1000 then "less price product"
    when mrp between 10000 and 20000 then "medium price product"
    else "high price product"
end 
from zepto_v1;

# product in stock vs out of stock # 
select outofstock,count(availablequantity) as available_stock
from zepto_v1
group by outofstock;

#product name present multiple time # 
select distinct name , count(quantity) as orders
from zepto_v1
group by name 
order by orders desc limit 1;

# DATA CLEANING # 
#product with price 0 #
select name , mrp
from zepto_v1 
where mrp = 0
group by name ;

#convert paise into rupees#
update zepto_v1
set mrp=mrp/100.0
where discountedsellingprice;

# find the top 10 best value product based on the discount percentage #
select distinct name,mrp ,discountpercent 
from zepto_v1
group by name ,discountpercent,mrp
order by discountpercent desc limit 10 ;

# what are the product with high mrp but out of stock #
select distinct name ,mrp ,outofstock
from zepto_v1
where outofstock = "true"
order by mrp desc limit 1 ;

# calculate estimated revenue for each category # 
select distinct category , sum(discountedsellingprice * availablequantity) as revenue 
from zepto_v1
group by category ;

# find all products where mrp is greater than $500 and discount is less than 10% #
select name ,mrp ,discountpercent 
from zepto_v1
where mrp > 500 and discountpercent < 10;

# identify the top 5 categories offering the highest average discount percentage # 
select category , avg(discountpercent) as avg_discount
from zepto_v1
group by category
order by avg_discount desc limit 5  ;

# find the price per gram for product above 100g and sort byy best value #
select distinct name ,weightingms ,discountedsellingprice 
from zepto_v1
where weightingms > 100 
group by name , weightingms, discountedsellingprice ;

# group the product into categories like low,medium,bulk #
select distinct name , weightingms ,
case 
	when weightingms <= 1000 then "low"
    when weightingms between 1000 and 5000 then "medium"
    else "bulk"
end 
from zepto_v1;

# what is the total inventory weight per categpry #
select category,sum(weightingms * availablequantity ) as total_weight 
from zepto_v1 
group by category 
order by total_weight ;

# ----------------------------------------------------------------------------------------------------------------------------------------------------#