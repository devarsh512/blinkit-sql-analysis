create database dev02;

use dev02;
show tables;

select * from groceries;

#1. Import dataset

#2. Write an SQL query to show all Item_Identifier.
select item_identifier from groceries;

#3. Write an SQL query to show count of total Item_Identifier.
select count(item_identifier) as Total_Item_Identifier from groceries; #8523

#4. Write an SQL query to show maximum Item Weight.
select max(item_weight) as Max_Item_Weight from groceries; #21.35

#5. Write an SQL query to show minimum Item Weight.
select min(item_weight) as Min_Item_Weight from groceries; #4.555

#6. Write an SQL query to show average Item_Weight.
select round(avg(item_weight),2) as Avg_Item_Weight from groceries; #12.86

/*7. Write an SQL query to show count of Item_Fat_Content
 *   WHERE Item_Fat_Content is Low Fat. */
select * from groceries;

select distinct item_fat_content from groceries;

select count(item_fat_content) as LowFat_Count
from groceries 
where item_fat_content in ('Low Fat','lf'); #5517

/*8. Write an SQL query to show count of Item_Fat_Content
 *   WHERE Item_Fat_Content is Regular */
select count(item_fat_content) as RegFat_Count
from groceries 
where item_fat_content in ('Regular','reg'); #3006

#9. Write an SQL query to show maximum Item_MRP.
select max(item_MRP) as Max_Item_MRP from groceries; #266.8884

#10. Write an SQL query to show minimum Item_MRP.
select min(item_MRP) as Min_Item_MRP from groceries; #31.29

/*11. Write an SQL query to show Item_Identifier, Item_Fat_Content,
 *    Item_Type, Item_MRP whose Item_MRP is greater than 200. */
select item_identifier,
	   item_fat_content,
	   item_type,
	   item_MRP
from groceries
where item_MRP > 200;

/*12. Write an SQL query to show maximum Item_MRP
 *    WHERE Item_Fat_Content is Low Fat */
select max(item_MRP) as Max_Item_MRP,
       item_fat_content as ItemFat_Type
from groceries
where item_fat_content in ('low fat','lf')
group by item_fat_content;

/*13. Write an SQL query to show minimum Item_MRP
* whose Item_Fat_Content is Low Fat. */
select min(item_MRP) as Max_Item_MRP,
       item_fat_content as ItemFat_Type
from groceries
where item_fat_content in ('low fat','lf')
group by item_fat_content;

#14. Write an SQL query to show ALL DATA WHERE item MRP is BETWEEN 50 to 100.
select *
from groceries
where item_MRP between 50 and 100;

#15. Write an SQL query to show ALL UNIQUE value of Item_Fat_Content
 select distinct item_fat_content from groceries;

#16. Write an SQL query to show ALL UNIQUE value of Item_Type
select distinct item_type from groceries;
#17. Write an SQL query to show ALL DATA in descending ORDER by Item MRP
select *
from groceries 
order by item_MRP desc;
#limit 10;

#18. Write an SQL query to show ALL DATA in ascending ORDER by Item_Outlet_Sales 
select *
from groceries
order by item_outlet_sales;
#limit 10;

#19. Write an SQL query to show ALL DATA in ascending by Item_Type
select *
from groceries
order by item_type;

#20. Write an SQL query to show DATA of item_type dairy & Meat
select *
from groceries 
where item_type in ('Dairy','Meat')
order by item_type;

#21. Write an SQL query to show ALL UNIQUE value of Outlet_Size
select distinct outlet_size from groceries;

#22. Write an SQL query to show ALL UNIQUE value of Outlet_Location_Type
select distinct outlet_location_type from groceries;

#23. Write an SQL query to show ALL UNIQUE value of Outlet_Type
select distinct outlet_type from groceries;

/*24. Write an SQL query to show count of number of items 
*     by Item_Type and order it in
*     descending order */
select * from groceries;

select item_type,
	   count(*) as Item_Count
from groceries
group by item_type 
order by item_count desc;

/*25. Write an SQL query to show count of number of items by 
*     Outlet_Size and ordered it in ascending order */
select outlet_size,
	   count(*) as Item_Count
from groceries
group by outlet_size 
order by Item_Count asc;

/*26. Write an SQL query to show count of number of items by 
 *    Outlet_Type and ordered it in descending order.  */
select outlet_type,
       count(*) as Total_Items
from groceries
group by outlet_type
order by Total_Items desc;

/*27. Write an SQL query to show count of items by Outlet_Location_Type and order it
      in descending order */
select outlet_location_type,
       count(*) as Total_Items
from groceries
group by outlet_location_type
order by Total_Items desc;

#28. Write an SQL query to show maximum MRP by Item_Type
select max(item_MRP) as MAX_MRP,
       item_type
from groceries 
group by item_type
order by MAX_MRP desc;

#29. Write an SQL query to show minimum MRP by Item_Type
select min(item_MRP) as MAX_MRP,
       item_type
from groceries 
group by item_type
order by MAX_MRP desc;

/*30. Write an SQL query to show minimum MRP by Outlet_Establishment_Year and order it in
      descending order.*/
select outlet_establishment_year,
       min(item_MRP) as MIN_MRP
from groceries
group by outlet_establishment_year
order by MIN_MRP desc;

/*31. Write an SQL query to show maximum MRP by Outlet_Establishment_Year and order it in
      descending order*/
select outlet_establishment_year,
       max(item_MRP) as MIN_MRP
from groceries
group by outlet_establishment_year
order by MIN_MRP desc;

#32. Write an SQL query to show average MRP by Outlet_Size and order it in descending order
select outlet_size,
       round(avg(item_mrp),3) as Avg_Item_MRP
from groceries
group by outlet_size 
order by round(avg(item_MRP),3) desc;

#33. Write an SQL query to Average MRP by Outlet_Type and ordered in ascending order
select outlet_type,
       round(avg(item_mrp),3) as Avg_Item_MRP
from groceries
group by outlet_type
order by round(avg(item_MRP),3) desc;

#34. Write an SQL query to show maximum MRP by Outlet_Type
select outlet_type,
       max(item_mrp) Max_Item_MRP
from groceries
group by outlet_type 
order by max_item_mrp desc;

#35. Write an SQL query to show maximum Item_Weight by Item_Type
select item_type,
       max(item_weight) as Max_Item_Weight
from groceries 
group by item_type
order by max_item_weight desc;

#36. Write an SQL query to show maximum Item_Weight by Outlet_Establishment_Year
select outlet_establishment_year,
       max(item_weight) as Max_Item_Weight
from groceries 
group by outlet_establishment_year 
order by max_item_weight desc;

#37. Write an SQL query to show minimum Item_Weight by Outlet_Type
select outlet_type,
       min(item_weight) as Min_Item_Weight
from groceries 
group by outlet_type
order by min_item_weight desc;

/*38. Write an SQL query to show average Item_Weight by Outlet_Location_Type and arrange it by
*     descending order */
select outlet_location_type,
       round(avg(item_weight),3) as Avg_Item_Weight
from groceries 
group by outlet_location_type
order by avg_item_weight desc;

#39. Write an SQL query to show maximum Item_Outlet_Sales by Item_Type
select item_type,
       max(item_outlet_sales) as max_sales
from groceries 
group by item_type;

#40. Write an SQL query to show minimum Item_Outlet_Sales by Item_Type
select item_type,
       min(item_outlet_sales) as min_sales
from groceries 
group by item_type;

#41. Write an SQL query to show minimum Item_Outlet_Sales by Outlet_Establishment_Year 
select outlet_establishment_year,
       min(item_outlet_sales) as min_sales
from groceries
group by outlet_establishment_year;

/* 42. Write an SQL query to show maximum Item_Outlet_Sales by Outlet_Establishment_Year and
       order it by descending order */
select outlet_establishment_year,
       max(item_outlet_sales) as max_sales
from groceries
group by outlet_establishment_year
order by max_sales desc;

/* 43. Write an SQL query to show average Item_Outlet_Sales by Outlet_Size and order it it
       descending order */
select outlet_size, 
       round(avg(item_outlet_sales),3) as avg_sales
from groceries
group by outlet_size
order by avg_sales desc;

#44. Write an SQL query to show average Item_Outlet_Sales by Outlet_Type
select outlet_type, 
       round(avg(item_outlet_sales),3) as avg_sales
from groceries
group by outlet_type;

#45. Write an SQL query to show maximum Item_Outlet_Sales by Outlet_Type
select outlet_type, 
       max(item_outlet_sales) as avg_sales
from groceries
group by outlet_type;

#46. Write an SQL query to show total Item_Outlet_Sales by Item_Type
select item_type, 
       round(sum(item_outlet_sales),3) as Total_sales
from groceries
group by item_type;

#47. Write an SQL query to show total Item_Outlet_Sales by Item_Fat_Content
select item_fat_content, 
       round(sum(item_outlet_sales),3) as Total_sales
from groceries
group by item_fat_content;

#48. Write an SQL query to show maximum Item_Visibility by Item_Type
select item_type,
       max(item_visibility) as Max_Visibility
from groceries
group by item_type
order by max_visibility desc;

#49. Write an SQL query to show Minimum Item_Visibility by Item_Type
select item_type,
       min(item_visibility) as Min_Visibility
from groceries
group by item_type
order by min_visibility desc;

/*50. Write an SQL query to show total Item_Outlet_Sales by Item_Type but only WHERE
      Outlet_Location_Type is Tier 1 */
select item_type,
       outlet_location_type,
       round(sum(item_outlet_sales),3) as Total_Sales
from groceries
where outlet_location_type = 'Tier 1'
group by item_type
order by total_sales desc;

/*51. Write an SQL query to show total Item_Outlet_Sales by Item_Type WHERE Item_Fat_Content
      is ONLY Low Fat & LF */

select item_type,
       item_fat_content,
       round(sum(item_outlet_sales),3) as Total_Sales
from groceries
where item_fat_content in ('low fat','lf')
group by item_type, item_fat_content 
order by total_sales desc;
