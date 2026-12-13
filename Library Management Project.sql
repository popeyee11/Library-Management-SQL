create table Books (
Book_ID serial primary key,
Title varchar(100),
Author varchar(100),
Genre varchar(100),
Published_Year int,
Price numeric(10,2),
Stock int
);

create table customers (
Customer_ID serial primary key,
Name varchar(100),
Email varchar(100),
Phone varchar(15),
City varchar(50),
Country varchar(100)
);

create table orders (
Order_ID serial primary key,
Customer_ID int references customers(Customer_ID),
Book_ID int references Books(Book_ID),
Order_Date date,
Quantity int,
Total_Amount numeric(10,2)
);

select * from books;
select * from customers;
select * from orders;

-- importing data into books table
copy Books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock)
from 'E:\IBM data analysis\SQL\SQL by Satish Dhawale\30 Day - SQL Practice Files\Books.csv'
CSV Header;

--importing data into customers table
copy Customers(Customer_ID,Name,Email,Phone,City,Country)
from 'E:\IBM data analysis\SQL\SQL by Satish Dhawale\30 Day - SQL Practice Files\Customers.csv'
CSV Header;

--importing data into orders table
copy Orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount)
from 'E:\IBM data analysis\SQL\SQL by Satish Dhawale\30 Day - SQL Practice Files\Orders.csv'
CSV Header;

-- Retriving all books in the 'fiction' genre

select title, author,genre
from Books
where genre='Fiction';

select * from books;

-- finding books published after the year 1950
select * from books
where published_year >=1950;

--listing all customrs from the canada and Denmark
select * from Customers
where country in('Canada','Denmark');

--show orders placed in november 2023
select * from orders
where extract(year from order_date)=2023
	and extract(month from order_date)=11;

-- retrieving the total stock of books available
select sum(stock) as total_stock
from books

-- finding the details of the most expensive book

select * from books
order by price desc
limit 1;

--showing all customers who orderd more than 1 quantity of a book
select c.customer_id,c.name,c.email,c.phone,c.city,c.country,o.order_id,o.customer_id,o.book_id,o.quantity
from customers c
left join
orders o on 
c.customer_id=o.customer_id
where o.quantity > 1 or 
	o.order_id is not null
order by o.customer_id desc;

-- retrieving all orders whre the total amount exceeds $20
select * from orders
where total_amount>20
order by total_amount desc;

-- listing all genres available in the books table
select genre, count(*) as total_books from books
group by genre;

select * from books
where genre ='Romance'

--find the book with the lowest stock

select title,author,stock from books
order by stock asc
limit 6;

--calculate the total revenue generated from all orders
select round(sum(total_amount),1) from orders

--Advance Analysis

--retrieve the total numbers of books sold for each genre

select b.genre,sum(o.quantity)
from books b
join
orders o
on b.book_id=o.book_id
group by b.genre


select * from orders

-- finding the average price of books in the fantase genre
select genre, avg(price) from books
where genre='Fantasy'
group by genre;

--listing customers who have placed at least 2 orders
select  c.name, c.email, o.total_orders
from customers c
join
		(select customer_id,count(order_id) as total_orders 
			from orders
			group by customer_id
			having count(order_id) >=2
) o
on 
c.customer_id=o.customer_id
order by o.total_orders desc;

-- find the most frequently orderd book
select b.title,o.total_orders
from books b
join
		(select book_id,count(order_id) as total_orders
		from orders
		group by book_id
		) o
on
b.book_id=o.book_id
order by total_orders desc
limit 1;

-- showing the top 3 most expensive books of fantasy genre

select title,price,genre from books
where genre='Fantasy'
order by price desc
limit 3

--retrieving the total quantity of books sold by each author

select b.Author,sum(o.quantity) as total_count
from books b
join
orders o 
on
b.book_id=o.book_id
group by b.Author
order by total_count desc

--listing the cities where customers who spent over $30 are located
select c.city, sum(o.total_amount) as total_sold
from customers c
join
orders o
on
c.customer_id=o.customer_id
where o.total_amount>130
group by c.city;

--finding the customers who spent the most on orders
select c.name,c.email,o.total_spent from customers c
join
		(select c.customer_id,sum(o.total_amount) as total_spent
		from customers c
		join
		orders o 
		on 
		c.customer_id=o.customer_id
		group by c.customer_id
		) o
on 
c.customer_id=o.customer_id
order by o.total_spent desc;
-- same answer but with different solution 
select c.name,c.email,o.total_spent from customers c
join
		(select customer_id,sum(total_amount) as total_spent
		from orders
		group by customer_id
		) o
on 
c.customer_id=o.customer_id
order by o.total_spent desc;

--calculate the stock remaining after fulfilling all orders
select b.book_id,b.title,b.stock,coalesce(sum(o.quantity),0) as ordered_quantity,
b.stock-coalesce(sum(o.quantity),0) as remaining_quantity
from books b
left join
orders o
on
b.book_id=o.book_id
group by b.book_id
order by b.book_id;
