create database hotel_management;
use hotel_management;
create table rooms(
	room_id int primary key,
    hotel_id int,
    room_name varchar(100) not null,
    price_per_night decimal(18,2) check(price_per_night>=0)
);
select r.hotel_id, r.room_name, r.price_per_night
from rooms
where r.price_per_night = (select min(price_per_night) from rooms where hotel_id = r.hotel_id);
