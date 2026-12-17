CREATE TABLE zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
product_name VARCHAR(150),
mrp NUMERIC(8,2),
discountpercent NUMERIC(5,2),
avilableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGrm INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

--data exploration---

--counts of row --
Select count(*) from zepto;


--sample data --
select * from zepto
limit 10;

--null values--
select * from zepto 
where product_name is null
or category is null
or mrp is null
or discountpercent is null
or avilablequantity is null
or discountedsellingprice is null
or weightingrm is null
or outofstock is null
or quantity is null;


--different category--
Select distinct category
from zepto
order by category;


--product in stock or out of stock
select outofstock,count(sku_id)
from zepto 
group by outofstock;


--product name present in multiple time--
select product_name,count(sku_id)
from zepto
group by product_name
having count(sku_id)>1
order by count(sku_id) desc;

--product with price 0--
select * from zepto
where mrp = 0 
or discountedsellingprice = 0;

--data cleaning ---
DELETE from zepto
where mrp = 0;

---convert paisa in rupees
UPDATE zepto
SET mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

select mrp from zepto
limit 10;


--Q1. find the top 10 bext value products based on teh discount percentage.
select distinct product_name,mrp, discountpercent
from zepto 
order by discountpercent desc
limit 10 ;



--Q2. What are the products with high MRP but out of Stock.
select distinct product_name, mrp
from zepto 
where outofstock = True
and mrp >300
order by mrp desc;


--Q3. Calculate Estimated Revenue for each category.
select category,sum(discountedsellingprice * avilablequantity) as total_revenue
from zepto
group by category
order by total_revenue;


--Q4. Find all products where MRP is greater than 500 rupees and discount is less than 10 %.
select distinct product_name, mrp,discountpercent
from zepto
where mrp>500 and discountpercent < 10
order by mrp desc,discountpercent desc;


--Q5. Identity the top 5 category offering the highest average discount percentage.
select category , round(avg(discountpercent),2) as avg_discount
from zepto
group by category 
order by avg_discount desc
limit 5;


--Q6. Find the price per gram for products above 100g and sort by best value.
select product_name,weightingrm ,discountedsellingprice,
round(discountedsellingprice/weightingrm,2) as price_per_grm
from zepto
where weightingrm >=100
order by price_per_grm;


--Q7. group the products into categories like low,medium,bolk.
select distinct product_name,weightingrm,
case when weightingrm <1000 then 'low'
	 when weightingrm <5000 then 'Medium'
	 else 'Bolk'
end as weight_category
from zepto;


--Q8. What is the total Inventory weight per category.
select category,
sum(weightingrm * avilablequantity) as total_weight
from zepto
group by category
order by total_weight;





















