DROP DATABASE IF EXISTS Airline_Reservation_System;
CREATE DATABASE Airline_Reservation_System;
USE Airline_Reservation_System;

-- Airline TABLE--------------------------------------------
CREATE TABLE Airline (
    AirlineID INT PRIMARY KEY,
    Name VARCHAR(100),
    Country VARCHAR(50)
);
INSERT INTO Airline VALUES (1, 'Pakistan International Airlines', 'Pakistan');
INSERT INTO Airline VALUES (2,'Air Arabia','UAE');
INSERT INTO Airline VALUES (3,'Emirates','UAE');
SELECT * FROM Airline;



-- Airport TABLE---------------------------------------------
CREATE TABLE Airport (
    AirportID   INT PRIMARY KEY,
    AirportName VARCHAR(100) NOT NULL,
    City        VARCHAR(50)  NOT NULL,
    Country     VARCHAR(50)  NOT NULL,
    IATA_Code   CHAR(3)      NOT NULL UNIQUE
);
INSERT INTO Airport VALUES (1,'Jinnah International Airport','Karachi','Pakistan','KHI'); 
INSERT INTO Airport VALUES (2,'Allama Iqbal International Airport','Lahore','Pakistan','LHE'); 
INSERT INTO Airport VALUES (3,'Islamabad International Airport','Islamabad','Pakistan','ISB'); 
INSERT INTO Airport VALUES (4,'Dubai International Airport','Dubai','UAE','DXB');
SELECT * FROM Airport;



-- Flights TABLE--------------------------------------------
CREATE TABLE Flight (
FlightID        INT PRIMARY KEY, 
FlightNumber    VARCHAR(10)  NOT NULL, 
AirlineID       INT          NOT NULL, 
OriginAirportID INT          NOT NULL, 
DestAirportID   INT          NOT NULL, 
DepartureTime   DATETIME     NOT NULL, 
ArrivalTime     DATETIME     NOT NULL, 
Status          VARCHAR(20)  NOT NULL DEFAULT 'On-Time', 
TotalSeats      INT          NOT NULL, 
FOREIGN KEY (AirlineID)       REFERENCES Airline(AirlineID), 
FOREIGN KEY (OriginAirportID) REFERENCES Airport(AirportID), 
FOREIGN KEY (DestAirportID)   REFERENCES Airport(AirportID)
);
INSERT INTO Flight VALUES (1,'PK-302',1,1,2,'2024-12-01 08:00:00','2024-12-01 10:00:00','On-Time',150);
INSERT INTO Flight VALUES (2,'PK-201',1,2,3,'2024-12-01 14:00:00','2024-12-01 17:00:00','On-Time',180);
INSERT INTO Flight VALUES (3,'EK-601',3,1,4,'2024-12-02 02:00:00','2024-12-02 06:00:00','On-Time',300);
SELECT * FROM Flight;
-- update query------
UPDATE Flight SET Status = 'Delayed' WHERE FlightID = 1;
SELECT * FROM Flight;



-- Passenger TABLE--------------------------------------------
CREATE TABLE Passenger ( 
PassengerID INT PRIMARY KEY, 
Name        VARCHAR(100) NOT NULL, 
CNIC        VARCHAR(15)  NOT NULL UNIQUE, 
Email       VARCHAR(100) NOT NULL UNIQUE, 
Phone       VARCHAR(20)  NOT NULL
); 
INSERT INTO Passenger VALUES (1,'Ahmed Ali','42101-12345671','ahmed@email.com','03001234567'); 
INSERT INTO Passenger VALUES (2,'Sara Khan','35202-98765432','sara@email.com','03219876543'); 
INSERT INTO Passenger VALUES (3,'Usman Tariq','37405-11223343','usman@email.com','03331122334');
SELECT * FROM Passenger;

-- update query----
UPDATE Passenger SET Phone = '03001111222' WHERE PassengerID = 1; 
SELECT * FROM Passenger;

-- view query----
CREATE VIEW PassengerView AS
SELECT Name, Email
FROM Passenger;
SELECT * FROM PassengerView;



-- Bookings TABLE--------------------------------------------
CREATE TABLE Booking ( 
BookingID     INT PRIMARY KEY, 
PassengerID   INT           NOT NULL, 
FlightID      INT           NOT NULL, 
SeatNumber    VARCHAR(5)    NOT NULL, 
Class         VARCHAR(20)   NOT NULL, 
BookingDate   DATE          NOT NULL, 
TotalFare     DECIMAL(10,2) NOT NULL, 
BookingStatus VARCHAR(20)   NOT NULL DEFAULT 'Confirmed', 
FOREIGN KEY (PassengerID) REFERENCES Passenger(PassengerID), 
FOREIGN KEY (FlightID)    REFERENCES Flight(FlightID) 
); 
INSERT INTO Booking VALUES (1,1,1,'1A','Business','2024-11-20',25000.00,'Confirmed'); 
INSERT INTO Booking VALUES (2,2,2,'10C','Economy','2024-11-21',18000.00,'Confirmed'); 
INSERT INTO Booking VALUES (3,3,3,'2A','First','2024-11-22',75000.00,'Confirmed');
SELECT * FROM Booking;



-- Payment TABLE--------------------------------------------
CREATE TABLE Payment ( 
PaymentID     INT PRIMARY KEY, 
BookingID     INT           NOT NULL, 
Amount        DECIMAL(10,2) NOT NULL, 
PaymentDate   DATE          NOT NULL, 
PaymentMethod VARCHAR(30)   NOT NULL, 
PaymentStatus VARCHAR(20)   NOT NULL DEFAULT 'Paid', 
FOREIGN KEY (BookingID) REFERENCES Booking(BookingID) 
);
INSERT INTO Payment VALUES (1,1,25000.00,'2024-11-20','Card','Paid'); 
INSERT INTO Payment VALUES (2,2,18000.00,'2024-11-21','Online','Paid'); 
INSERT INTO Payment VALUES (3,3,75000.00,'2024-11-22','Card','Paid');
SELECT * FROM Payment;
-- Delete query
DELETE FROM Payment
WHERE PaymentID = 1;
SELECT * FROM Payment;


-- join query-- 
SELECT P.Name, P.Email,B.BookingID,B.SeatNumber,
B.Class,B.TotalFare
FROM Passenger P
INNER JOIN Booking B
ON P.PassengerID = B.PassengerID;







