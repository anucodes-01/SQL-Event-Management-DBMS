CREATE DATABASE EventManagement;
USE EventManagement;

-- Drop tables to avoid errors
DROP TABLE IF EXISTS Conference, Concert, Promotion, Feedback, Review, Payment, Booking, Ticket, Schedule, Category, Event, Venue, Sponsor, Staff, User;

-- 1. User Table
CREATE TABLE User (
    User_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Contact VARCHAR(15) UNIQUE NOT NULL,
    Address TEXT NOT NULL,
    Age INT CHECK (Age >= 18)
);

INSERT INTO User VALUES
(1, 'Anushri Patil', 'anushri@email.com', '9876543210', 'Pune', 20),
(2, 'Rohan Mehta', 'rohan@email.com', '9123456789', 'Mumbai', 25),
(3, 'Sneha Kapoor', 'sneha@email.com', '7890123456', 'Delhi', 22),
(4, 'Amit Joshi', 'amit@email.com', '9988776655', 'Chennai', 30),
(5, 'Priya Sharma', 'priya@email.com', '8877665544', 'Bangalore', 27);

-- ALTER TABLE: Add a column for Gender
ALTER TABLE User ADD COLUMN Gender VARCHAR(10) CHECK (Gender IN ('Male', 'Female', 'Other'));

SELECT * FROM User;

-- 2. Staff Table
CREATE TABLE Staff (
    Staff_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Role VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary > 0)
);

INSERT INTO Staff VALUES
(101, 'Raj Malhotra', 'Event Manager', 50000),
(102, 'Neha Kapoor', 'Technical Head', 60000),
(103, 'Arjun Singh', 'Security Manager', 45000),
(104, 'Pooja Patel', 'Marketing Head', 55000),
(105, 'Kiran Rao', 'Logistics Coordinator', 48000);

SELECT * FROM Staff;

-- 3. Sponsor Table
CREATE TABLE Sponsor (
    Sponsor_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Contribution DECIMAL(10,2) NOT NULL CHECK (Contribution > 0)
);

INSERT INTO Sponsor VALUES
(201, 'Google', 500000),
(202, 'Amazon', 750000),
(203, 'Microsoft', 600000),
(204, 'Tesla', 900000),
(205, 'Sony', 700000);

SELECT * FROM Sponsor;

-- 4. Venue Table
CREATE TABLE Venue (
    Venue_ID INT PRIMARY KEY,
    Name VARCHAR(100) UNIQUE NOT NULL,
    Capacity INT NOT NULL CHECK (Capacity > 0),
    Location VARCHAR(255) NOT NULL
);

INSERT INTO Venue VALUES
(301, 'Mumbai Expo Center', 5000, 'Mumbai'),
(302, 'Pune Stadium', 8000, 'Pune'),
(303, 'Delhi Arena', 6000, 'Delhi'),
(304, 'Chennai Hall', 4500, 'Chennai'),
(305, 'Bangalore Convention Center', 7000, 'Bangalore');

SELECT * FROM Venue;

-- 5. Event Table
CREATE TABLE Event (
    Event_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Date DATE NOT NULL,
    Venue_ID INT NOT NULL,
    Organizer_ID INT NOT NULL,
    FOREIGN KEY (Venue_ID) REFERENCES Venue(Venue_ID),
    FOREIGN KEY (Organizer_ID) REFERENCES User(User_ID)
);

INSERT INTO Event VALUES
(401, 'Tech Conference', '2025-06-15', 301, 1),
(402, 'Music Concert', '2025-07-20', 302, 2),
(403, 'Startup Meetup', '2025-08-10', 303, 3),
(404, 'AI Workshop', '2025-09-05', 304, 4),
(405, 'Gaming Expo', '2025-10-25', 305, 5);

SELECT * FROM Event;

-- 6. Category Table
CREATE TABLE Category (
    Category_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL
);

INSERT INTO Category VALUES
(501, 'Conference'),
(502, 'Concert'),
(503, 'Workshop'),
(504, 'Expo'),
(505, 'Meetup');

SELECT * FROM Category;

-- 7. Schedule Table
CREATE TABLE Schedule (
    Schedule_ID INT PRIMARY KEY,
    Event_ID INT NOT NULL,
    Start_Time TIME NOT NULL,
    End_Time TIME NOT NULL,
    FOREIGN KEY (Event_ID) REFERENCES Event(Event_ID)
);

INSERT INTO Schedule VALUES
(601, 401, '10:00:00', '12:00:00'),
(602, 402, '18:00:00', '21:00:00'),
(603, 403, '15:00:00', '17:00:00'),
(604, 404, '13:00:00', '16:00:00'),
(605, 405, '11:00:00', '14:00:00');

SELECT * FROM Schedule;

-- 8. Ticket Table
CREATE TABLE Ticket (
    Ticket_ID INT PRIMARY KEY,
    Event_ID INT NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    Seat_Number VARCHAR(10) UNIQUE NOT NULL,
    Buyer_ID INT NOT NULL,
    FOREIGN KEY (Event_ID) REFERENCES Event(Event_ID),
    FOREIGN KEY (Buyer_ID) REFERENCES User(User_ID)
);

INSERT INTO Ticket VALUES
(701, 401, 500.00, 'A1', 1),
(702, 402, 800.00, 'B2', 2),
(703, 403, 1000.00, 'C3', 3),
(704, 404, 700.00, 'D4', 4),
(705, 405, 1500.00, 'E5', 5);

SELECT * FROM Ticket;

-- 9. Booking Table
CREATE TABLE Booking (
    Booking_ID INT PRIMARY KEY,
    User_ID INT NOT NULL,
    Event_ID INT NOT NULL,
    Booking_Date DATE NOT NULL,
    FOREIGN KEY (User_ID) REFERENCES User(User_ID),
    FOREIGN KEY (Event_ID) REFERENCES Event(Event_ID)
);

INSERT INTO Booking VALUES
(801, 1, 401, '2025-06-01'),
(802, 2, 402, '2025-07-05'),
(803, 3, 403, '2025-08-01'),
(804, 4, 404, '2025-09-02'),
(805, 5, 405, '2025-10-10');

SELECT * FROM Booking;

-- 10. Payment Table
CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY,
    Booking_ID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0),
    Payment_Date DATE NOT NULL,
    Payment_Mode VARCHAR(50) NOT NULL CHECK (Payment_Mode IN ('Credit Card', 'Debit Card', 'UPI', 'Net Banking', 'Cash')),
    FOREIGN KEY (Booking_ID) REFERENCES Booking(Booking_ID)
);

INSERT INTO Payment VALUES
(901, 801, 500.00, '2025-06-02', 'UPI'),
(902, 802, 800.00, '2025-07-06', 'Credit Card'),
(903, 803, 1000.00, '2025-08-02', 'Debit Card'),
(904, 804, 700.00, '2025-09-03', 'Net Banking'),
(905, 805, 1500.00, '2025-10-11', 'Cash');

SELECT * FROM Payment;

-- 11. Review Table
CREATE TABLE Review (
    Review_ID INT PRIMARY KEY,
    User_ID INT NOT NULL,
    Event_ID INT NOT NULL,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comment TEXT,
    FOREIGN KEY (User_ID) REFERENCES User(User_ID),
    FOREIGN KEY (Event_ID) REFERENCES Event(Event_ID)
);

INSERT INTO Review VALUES
(1001, 1, 401, 5, 'Amazing event!'),
(1002, 2, 402, 4, 'Great concert, but seating was an issue.'),
(1003, 3, 403, 3, 'Informative but could be better organized.'),
(1004, 4, 404, 5, 'Loved the AI workshop!'),
(1005, 5, 405, 4, 'Gaming expo was fun.');

SELECT * FROM Review;

-- 12. Feedback Table
CREATE TABLE Feedback (
    Feedback_ID INT PRIMARY KEY,
    User_ID INT NOT NULL,
    Description TEXT NOT NULL,
    Submission_Date DATE NOT NULL,
    FOREIGN KEY (User_ID) REFERENCES User(User_ID)
);

INSERT INTO Feedback VALUES
(1101, 1, 'Need more networking sessions.', '2025-06-16'),
(1102, 2, 'Better sound system required.', '2025-07-21'),
(1103, 3, 'More guest speakers would be great.', '2025-08-11'),
(1104, 4, 'Venue was excellent.', '2025-09-06'),
(1105, 5, 'Food options could be improved.', '2025-10-26');

SELECT * FROM Feedback;

-- 13. Promotion Table
CREATE TABLE Promotion (
    Promotion_ID INT PRIMARY KEY,
    Event_ID INT NOT NULL,
    Platform VARCHAR(50) NOT NULL CHECK (Platform IN ('Facebook', 'Instagram', 'Twitter', 'LinkedIn', 'Email')),
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    FOREIGN KEY (Event_ID) REFERENCES Event(Event_ID)
);

INSERT INTO Promotion VALUES
(1201, 401, 'Facebook', '2025-06-01', '2025-06-10'),
(1202, 402, 'Instagram', '2025-07-05', '2025-07-15'),
(1203, 403, 'LinkedIn', '2025-08-01', '2025-08-09'),
(1204, 404, 'Twitter', '2025-09-02', '2025-09-12'),
(1205, 405, 'Email', '2025-10-10', '2025-10-20');

SELECT * FROM Promotion;

-- 14. Concert Table
CREATE TABLE Concert (
    Concert_ID INT PRIMARY KEY,
    Event_ID INT NOT NULL,
    Artist VARCHAR(100) NOT NULL,
    Genre VARCHAR(50) NOT NULL,
    Duration INT NOT NULL CHECK (Duration > 0),
    FOREIGN KEY (Event_ID) REFERENCES Event(Event_ID)
);

INSERT INTO Concert VALUES
(1301, 402, 'Arijit Singh', 'Bollywood', 120),
(1302, 405, 'Imagine Dragons', 'Rock', 150),
(1303, 401, 'Taylor Swift', 'Pop', 130),
(1304, 403, 'Linkin Park Tribute', 'Alternative', 140),
(1305, 404, 'Shreya Ghoshal', 'Classical', 110);

SELECT * FROM Concert;

-- 15. Conference Table
CREATE TABLE Conference (
    Conference_ID INT PRIMARY KEY,
    Event_ID INT NOT NULL,
    Speaker VARCHAR(100) NOT NULL,
    Topic VARCHAR(200) NOT NULL,
    Duration INT NOT NULL CHECK (Duration > 0),
    FOREIGN KEY (Event_ID) REFERENCES Event(Event_ID)
);

INSERT INTO Conference VALUES
(1401, 401, 'Dr. Sundar Pichai', 'Future of AI', 90),
(1402, 403, 'Elon Musk', 'SpaceX and Beyond', 120),
(1403, 404, 'Satya Nadella', 'Cloud Computing Trends', 110),
(1404, 402, 'Ratan Tata', 'Entrepreneurship & Startups', 100),
(1405, 405, 'Mark Zuckerberg', 'Metaverse & VR Future', 115);

SELECT * FROM Conference;

-- Queries
-- 1. Fetch all upcoming events
SELECT * FROM Event WHERE Date >= CURDATE();

-- 2. Fetch user bookings with event details
SELECT U.Name, U.Email, E.Name AS Event_Name, B.Booking_Date
FROM User U
JOIN Booking B ON U.User_ID = B.User_ID
JOIN Event E ON B.Event_ID = E.Event_ID;

-- 3. Fetch average rating of events with more than 4 stars
SELECT E.Name, AVG(R.Rating) AS Avg_Rating
FROM Event E
JOIN Review R ON E.Event_ID = R.Event_ID
GROUP BY E.Event_ID
HAVING AVG(R.Rating) > 4;

-- 4. Count transactions per payment mode
SELECT Payment_Mode, COUNT(*) AS Total_Transactions
FROM Payment
GROUP BY Payment_Mode
ORDER BY Total_Transactions DESC;

-- 5. Fetch concert details along with event info
SELECT E.Name, C.Artist, C.Genre, C.Duration
FROM Concert C
JOIN Event E ON C.Event_ID = E.Event_ID;

-- 6. Query: Get all upcoming events
SELECT * FROM Event WHERE Date >= CURDATE();

-- 7. Query: Get all user bookings with event details
SELECT U.Name, U.Email, E.Name AS Event_Name, B.Booking_Date
FROM User U
JOIN Booking B ON U.User_ID = B.User_ID
JOIN Event E ON B.Event_ID = E.Event_ID;

-- 8. Query: Get events with an average rating above 4
SELECT E.Name, AVG(R.Rating) AS Avg_Rating
FROM Event E
JOIN Review R ON E.Event_ID = R.Event_ID
GROUP BY E.Event_ID
HAVING AVG(R.Rating) > 4;

-- 9. Query: Get the count of transactions per payment mode
SELECT Payment_Mode, COUNT(*) AS Total_Transactions
FROM Payment
GROUP BY Payment_Mode
ORDER BY Total_Transactions DESC;

-- 10. Query: Get concert details including artist and genre
SELECT E.Name, C.Artist, C.Genre, C.Duration
FROM Concert C
JOIN Event E ON C.Event_ID = E.Event_ID;

-- normalization

-- 1nf
-- Check if any contact field contains multiple values (which would violate 1NF)
SELECT * FROM User
WHERE Contact LIKE '%,%';

-- 2nf
-- All booking-related user data depends on User_ID (the full primary key here)
SELECT B.Booking_ID, U.Name, U.Email
FROM Booking B
JOIN User U ON B.User_ID = U.User_ID;

-- 3nf
-- 1. Fetch event with its venue's details (no redundancy in Event table)
SELECT E.Name AS Event_Name, V.Name AS Venue_Name, V.Location
FROM Event E
JOIN Venue V ON E.Venue_ID = V.Venue_ID;

-- 2.This query fetches booking details along with associated user and event information
-- It reflects 3NF because data is retrieved from separate normalized tables (User, Event, Booking),
-- and each non-key attribute depends only on the key, the whole key, and nothing but the key.

SELECT 
    B.Booking_ID,              -- Unique ID of each booking (from Booking table)
    U.Name AS User_Name,       -- Name of the user who made the booking (from User table)
    U.Email,                   -- Email of the user (from User table)
    E.Name AS Event_Name,      -- Name of the event booked (from Event table)
    E.Date AS Event_Date       -- Date of the event (from Event table)
FROM 
    Booking B
JOIN User U ON B.User_ID = U.User_ID      -- Joining User table to get user details
JOIN Event E ON B.Event_ID = E.Event_ID;  -- Joining Event table to get event details






