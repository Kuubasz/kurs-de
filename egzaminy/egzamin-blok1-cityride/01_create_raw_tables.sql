CREATE TABLE raw.cities (
	city_id 	INT PRIMARY KEY,
	city_name 	VARCHAR(50) NOT NULL,
	country 	VARCHAR(50) NOT NULL
);

CREATE TABLE raw.drivers (
	driver_id 	INT PRIMARY KEY,
	full_name 	VARCHAR(50) NOT NULL,
	city_id 	INT NOT NULL REFERENCES raw.cities(city_id),
	car_class 	VARCHAR(50) NOT NULL,
	signup_date DATE NOT NULL
);

CREATE TABLE raw.riders (
	rider_id 	INT PRIMARY KEY,
	full_name 	VARCHAR(50) NOT NULL,
	city_id 	INT NOT NULL REFERENCES raw.cities(city_id),
	signup_date DATE NOT NULL
);

CREATE TABLE raw.rides (
	ride_id 		INT PRIMARY KEY,
	rider_id 		INT NOT NULL REFERENCES raw.riders(rider_id),
	driver_id 		INT NOT NULL REFERENCES raw.drivers(driver_id),
	city_id 		INT NOT NULL REFERENCES raw.cities(city_id),
	request_time 	TIMESTAMP NOT NULL,
	pickup_time 	TIMESTAMP,
	dropoff_time 	TIMESTAMP,
	distance_km 	NUMERIC(10,2),
	fare 			NUMERIC(10,2),
	status 			VARCHAR(50) NOT NULL,
	payment_method 	VARCHAR(50)
	
);

CREATE TABLE raw.ratings (
	rating_id 	INT PRIMARY KEY,
	ride_id 	INT NOT NULL REFERENCES raw.rides(ride_id),
	rating 		INT NOT NULL
);