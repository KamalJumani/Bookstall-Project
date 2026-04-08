create table books
(Book_ID int primary key,
Title varchar (50) not null,
Author varchar (50) not null,
Genre varchar (50) not null,
Published_Year date ,
Price numeric (10,2),
Stock int 
);

copy books (Book_ID,Title,Genre,Published_Year,Price,Stock)
FROM 'C:\\Users\kamal\Desktop\AI course materail\SQL\ST - SQL ALL PRACTICE FILES SD61\ST - SQL ALL PRACTICE FILES-2\All Excel Practice Files\Books.csv'
DELIMITER ','
CSV HEADER;


select* from customers
select* from books
select* from orders

alter table books
alter column title type varchar (100)

alter table customers
alter column country type varchar (100)

--Simple quaries
---1 retrieve all books in the fiction genre

select title,author,genre
from books
where genre = 'Fiction'

select count (genre) as total_fiction
from books
where genre = 'Fiction'


--2 find books published after 1950

select * from books
where published_year > '1950'

select count(*) from books
where published_year > '1950'


--3 list all customers from canada

select * from customers
where country = 'Canada'

--4 show orders placed in november 2023

select * from orders
where order_date between '1-11-2023' and '30-11-2023'

---5 total stock of book available

select count (*) from books --count of books

select sum(stock) from books -- quantity of books

--6 find the details of most expensive book

select * from books 
order by price desc
limit 1

--7 show all customers who orders more than 1 book

select c.customer_id,c.name,o.quantity from orders o join customers c
on o.customer_id = c.customer_id

where quantity =010 

select * from orders
where quantity >1

--8 all orders where total amount exceeds 20
SELECT * FROM orders
where total_amount > 20

--9 list all genre from books

select distinct genre from books

--10 find book with lowest stock

select * from books order by stock asc limit10

--11 calculate the total revenue generate from all orders

select sum(total_amount)  as total_revenue

from orders



--Advanced quaries

--1 retrieve the total number of books sold for each genre

select b.genre, sum(o.quantity)
from orders o
join books b
on o.book_id = b.book_id
group by genre


--2 find the average price of books in the fantacy genre

select avg (price) from books
where genre = 'Fantasy'


--3 list customers who have placed at least 2 orders (number of orders placed by each customer)

select * from orders
select * from customers
select * from books

select o.customer_id,c.name,count (o.order_id) as number_orders
from customers c
join orders o
on c.customer_id = o.customer_id
group by o.customer_id, name
having count (o.order_id) >= 2

--4 find most frequently order book

select book_id, count(order_id) as order_count
from orders
group by book_id
order by order_count desc

select  o.book_id, b.title, count(o.order_id) as order_count
from orders o
join books b
on o.book_id = b.book_id
group by o.book_id,b.title
order by order_count desc limit 1

select o.book_id, b.title,  count(o.order_id) as order_count
from orders o
join books b
on o.book_id = b.book_id
group by b.title, o.book_id
order by order_count desc , book_id asc limit 1


--5 find most frequently order genre
select b.genre, count(o.order_id) as order_count

from books b
join orders o
on b.book_id = o.book_id
group by genre

--6 show the top 3 most expensive books of genre

select genre,price from books
order by price desc limit 3

--7 show the top 3 most expensive books of 'Fantasy' genre

select title,genre,price from books
where genre = 'Fantasy'
order by price desc limit 3

--8 retrieve the total quantity of books sold by each author

select b.author , sum(o.quantity)
from books b
join orders o
on b.book_id = o.book_id
group by author

--9 list the cities where customers who spent over 30 are located

select distinct (c.city), o.total_amount
from customers c
join orders o
on o.customer_id = c.customer_id

group by city,o.total_amount
having total_amount > 30
--or--
select distinct (c.city), o.total_amount
from customers c
join orders o
on o.customer_id = c.customer_id
where o.total_amount >= 30

 --10 find the customer who spent on most the orders
 select c.name,c.customer_id,sum(o.total_amount) as total_spent
 from customers c
 join orders o
 on c.customer_id = o.customer_id
 group by c.customer_id,c.name
 order by total_spent desc limit 1

 --11 calculating all stocks after fullfilling all orders

 select b.book_id,b.stock,coalesce (sum(O.quantity),0) as ordered_book,b.STOCK- coalesce (sum(o.quantity),0)
 from books b
 left join orders o
 on b.book_id = o.book_id
 group by b.book_id,o.quantity
 
 