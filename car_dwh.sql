CREATE DATABASE car_dwh;

CREATE TABLE dim_vehicle(
vehicle_id int identity(000000,2) primary key,
manufacturer varchar(50),
model varchar(100),
year int
);

CREATE TABLE dim_color(
color_id int identity(100000,2) primary key,
interior_color varchar(100),
exterior_color varchar(100)
);

CREATE TABLE dim_power_train(
power_train_id int identity(200000,2) primary key,
engine varchar(255),
mpg varchar(50),
drivetrain varchar(100),
transmission varchar(150),
fuel_type varchar(100)
);

CREATE TABLE dim_seller(
seller_id int identity(300000,2) primary key,
seller_name varchar(200),
);

CREATE TABLE dim_date(
date_id int identity(400000,2) primary key,
sales_date varchar(150),
year int,
month int,
month_name varchar(50),
day int,
day_of_week varchar(50),
time varchar(100),
hour int,
minute int
);

CREATE TABLE fact_car_sales(
car_id int identity(500000,2) primary key,
mileage int,
accidents_or_damage int,
one_owner int,
personal_use_only int,
seller_rating float NULL,
driver_rating float,
driver_reviews_num int,
price_drop int NULL,
price int,
vehicle_id int,
color_id int,
power_train_id int,
seller_id int,
date_id int,

FOREIGN KEY (vehicle_id) references dim_vehicle(vehicle_id),
FOREIGN KEY (color_id) references dim_color(color_id),
FOREIGN KEY (power_train_id) references dim_power_train(power_train_id),
FOREIGN KEY (seller_id) references dim_seller(seller_id),
FOREIGN KEY (date_id) references dim_date(date_id)
);



SELECT * FROM dim_vehicle;
SELECT * FROM dim_color;
SELECT * FROM dim_power_train;
SELECT * FROM dim_seller;
SELECT * FROM dim_date;
SELECT * FROM fact_car_sales;


