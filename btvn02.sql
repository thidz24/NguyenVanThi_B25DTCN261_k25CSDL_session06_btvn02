create database quanan_management;
use quanan_management;
create table Restaurants(
	restaurant_id int auto_increment primary key,
    restaurant_name varchar(100) not null,
    address varchar(200) not null,
    rating decimal(2,1),
    district varchar(100),
    create_at date default (current_date)
);
select restaurant_name, create_at
from Restaurants
order by create_at desc
limit 5;