use pubs
go

--1--

select title,price,type
from titles
--2--
select count(*) as TotalAnthor
from authors
--3--
SELECT DISTINCT pub_id FROM titles;
--4--

select top 1 titles.title,price from titles order by price DESC;
--5--
select titles.title,price
from titles
where price<10
order by price DESC
--6--
select
authors.au_fname+''+authors.au_lname,authors.city
from authors
--7--
select type,count(*) as total from titles
group by type
--8--
SELECT COUNT(*) FROM sales;


--9--
select stor_name From stores
--10--
SELECT au_lname as lastname, au_fname as firstname FROM authors ORDER BY au_lname;
--11--
select AVG(price) as AVG_BOOK
from titles
--12--
select sales.title_id,sum(qty*price) as revenue
from sales
inner join titles
on titles.title_id=sales.title_id
group by sales.title_id
--13-- 
select top 5 titles.title,sum(qty) as totalsolad
from sales
inner join titles
on sales.title_id=titles.title_id
group by titles.title
--14--
SELECT title, COUNT(au_id) AS author_count
from titleauthor as ta 
join titles as t
on ta.title_id=t.title_id
GROUP BY title
--15--
SELECT DISTINCT authors.au_fname,authors.au_lname
from authors
join titleauthor 
on authors.au_id=titleauthor.au_id
--16--
select pub_id,Count(*) as total_books
from titles
group by pub_id

--17--
select pub_id,count(*) as ToTalbooks
from titles
group by pub_id
--18--
SELECT TOP 5 title, SUM(qty) AS total_sold
FROM sales s
JOIN titles t ON s.title_id = t.title_id
GROUP BY title
ORDER BY total_sold;
--18--
select top 5 title,sum(qty) as totalsold
from sales as s
join titles as t
on s.title_id=t.title_id
group by title
order by totalsold
--19--
select* from authors
where city='San Francisco';

--20--
SELECT title, price, price * 0.3 AS estimated_profit
FROM titles;

--21--
select stor_name,sum(qty * price) as revenue
from sales as s
join stores as st
on st.stor_id=s.stor_id
join titles as t
on s.title_id=t.title_id
group by stor_name;

--22--
WITH sale_stats as(
select type,sum(qty) as total
from sales as s
join titles as t on s.title_id=t.title_id
group by type
)
select*from sale_stats ORDER BY total DESC;

--23--
SELECT TOP 1 au.au_fname, au.au_lname, SUM(qty) AS sold
from titleauthor as ta
join authors au
on au.au_id=ta.au_id
join sales as s
on s.title_id=ta.title_id
GROUP BY au.au_fname, au.au_lname
order by sold DESC;
--24--
SELECT title
FROM titles
WHERE title_id NOT IN (SELECT DISTINCT title_id FROM sales);
--24--
select title
from titles
where title_id not in (select DISTINCT title_id from sales);
--25--
SELECT title, SUM(qty) AS total_sold,
RANK() OVER (ORDER BY SUM(qty) DESC) AS ranking
FROM sales
JOIN titles ON sales.title_id = titles.title_id
GROUP BY title;

--26--


WITH avg_price AS (
    SELECT AVG(price) AS avg_p FROM titles
)
SELECT title, price
FROM titles, avg_price
WHERE price > avg_price.avg_p;
--27--



























 



