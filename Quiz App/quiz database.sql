-- Create database
CREATE DATABASE quiz_game_pp;
USE quiz_game_pp;

-- Create questions table
CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_option CHAR(1) NOT NULL
);

-- Insert sample MCQ questions
INSERT INTO questions (question, option_a, option_b, option_c, option_d, correct_option) VALUES
('What is the capital city of India?', 'Delhi', 'Mumbai', 'Chennai', 'Kolkata', 'A'),
('Which is the smallest continent?', 'Asia', 'Europe', 'Australia', 'Africa', 'C'),
('Which gas do plants inhale during photosynthesis?', 'Oxygen', 'Carbon Dioxide', 'Nitrogen', 'Hydrogen', 'B'),
('Which planet is known as the Red Planet?', 'Earth', 'Venus', 'Mars', 'Jupiter', 'C'),
('Who invented the light bulb?', 'Thomas Edison', 'Albert Einstein', 'Isaac Newton', 'Nikola Tesla', 'A'),
('Which is the largest ocean?', 'Indian Ocean', 'Pacific Ocean', 'Atlantic Ocean', 'Arctic Ocean', 'B'),
('Which animal is known as the King of the Jungle?', 'Tiger', 'Elephant', 'Lion', 'Cheetah', 'C'),
('How many days are there in a leap year?', '364', '365', '366', '367', 'C'),
('Which fruit is known as the King of Fruits?', 'Banana', 'Apple', 'Mango', 'Orange', 'C'),
('Which country gifted the Statue of Liberty to the USA?', 'France', 'Germany', 'India', 'Russia', 'A');

INSERT INTO questions (question, option_a, option_b, option_c, option_d, correct_option) VALUES

-- General Knowledge
('Who is known as the Father of the Nation in India?', 'Jawaharlal Nehru', 'Mahatma Gandhi', 'Subhash Chandra Bose', 'Bhagat Singh', 'B'),
('Which is the national animal of India?', 'Tiger', 'Lion', 'Elephant', 'Leopard', 'A'),
('Which is the national bird of India?', 'Peacock', 'Parrot', 'Sparrow', 'Crow', 'A'),
('Which is the tallest mountain in the world?', 'K2', 'Mount Everest', 'Kangchenjunga', 'Lhotse', 'B'),
('Which river is known as the longest river in the world?', 'Amazon', 'Nile', 'Ganga', 'Yangtze', 'B'),

-- Science
('What is the chemical symbol of Gold?', 'Au', 'Ag', 'Gd', 'Go', 'A'),
('What is H2O commonly known as?', 'Hydrogen Peroxide', 'Salt', 'Water', 'Oxygen', 'C'),
('How many bones are there in an adult human body?', '206', '210', '201', '196', 'A'),
('Which organ purifies blood in the human body?', 'Heart', 'Liver', 'Kidney', 'Lungs', 'C'),
('What is the speed of light?', '3 x 10^8 m/s', '3 x 10^6 m/s', '3 x 10^5 km/s', '300 m/s', 'A'),

-- Computer
('Who is known as the father of computer?', 'Alan Turing', 'Charles Babbage', 'Bill Gates', 'Steve Jobs', 'B'),
('What does CPU stand for?', 'Central Process Unit', 'Central Processing Unit', 'Computer Processing Unit', 'Control Processing Unit', 'B'),
('Which language is used for web development?', 'Python', 'HTML', 'C++', 'Java', 'B'),
('Which company developed Windows OS?', 'Apple', 'Google', 'Microsoft', 'IBM', 'C'),
('Which of the following is an input device?', 'Monitor', 'Printer', 'Keyboard', 'Speaker', 'C'),

-- Geography
('Which is the largest desert in the world?', 'Sahara', 'Gobi', 'Kalahari', 'Thar', 'A'),
('Which country has the largest population?', 'USA', 'India', 'China', 'Russia', 'B'),
('Which continent is known as the Dark Continent?', 'Asia', 'Africa', 'Europe', 'Australia', 'B'),
('Which is the longest river in India?', 'Yamuna', 'Godavari', 'Ganga', 'Krishna', 'C'),
('Which is the smallest state in India by area?', 'Goa', 'Sikkim', 'Tripura', 'Manipur', 'A'),

-- History
('Who was the first Prime Minister of India?', 'Mahatma Gandhi', 'Dr. Rajendra Prasad', 'Jawaharlal Nehru', 'Sardar Patel', 'C'),
('In which year did India gain independence?', '1945', '1947', '1950', '1942', 'B'),
('Who built the Taj Mahal?', 'Akbar', 'Shah Jahan', 'Babur', 'Aurangzeb', 'B'),
('Who was the first President of India?', 'Jawaharlal Nehru', 'Dr. Rajendra Prasad', 'APJ Abdul Kalam', 'Indira Gandhi', 'B'),
('Who discovered America?', 'Vasco da Gama', 'Christopher Columbus', 'Marco Polo', 'Magellan', 'B'),

-- Sports
('How many players are there in a cricket team?', '10', '11', '12', '9', 'B'),
('Which country won the Cricket World Cup 2011?', 'Australia', 'India', 'England', 'Pakistan', 'B'),
('Which sport uses a shuttlecock?', 'Tennis', 'Badminton', 'Squash', 'Table Tennis', 'B'),
('Which country hosts Wimbledon?', 'USA', 'France', 'UK', 'Australia', 'C'),
('How many rings are there in the Olympic symbol?', '4', '5', '6', '7', 'B'),

-- Mathematics
('What is 15 x 3?', '30', '35', '45', '50', 'C'),
('What is the square root of 64?', '6', '7', '8', '9', 'C'),
('What is 100 divided by 4?', '20', '25', '30', '40', 'B'),
('What is 12 + 28?', '30', '40', '45', '50', 'B'),
('What is the value of Pi (approx)?', '3.14', '2.14', '4.13', '3.41', 'A'),

-- Current Affairs Type
('Who is the current President of India (2025)?', 'Ram Nath Kovind', 'Droupadi Murmu', 'Narendra Modi', 'Amit Shah', 'B'),
('Which is India’s space agency?', 'NASA', 'ISRO', 'ESA', 'SpaceX', 'B'),
('Which country launched Chandrayaan-3?', 'USA', 'Russia', 'India', 'China', 'C'),

-- Mixed GK
('Which is the hardest natural substance?', 'Gold', 'Iron', 'Diamond', 'Silver', 'C'),
('Which blood group is known as universal donor?', 'A', 'B', 'O Negative', 'AB Positive', 'C'),
('Which festival is known as the festival of lights?', 'Holi', 'Diwali', 'Eid', 'Christmas', 'B'),
('Which instrument measures temperature?', 'Barometer', 'Thermometer', 'Hygrometer', 'Altimeter', 'B'),
('Which vitamin is obtained from sunlight?', 'Vitamin A', 'Vitamin B', 'Vitamin C', 'Vitamin D', 'D'),

-- Extra Logical
('Which number comes next in the series: 2, 4, 8, 16, ?', '18', '24', '32', '20', 'C'),
('If 5 + 3 = 28 and 9 + 1 = 810, then 8 + 6 = ?', '148', '146', '142', '486', 'A'),
('Which day comes after Friday?', 'Thursday', 'Saturday', 'Sunday', 'Monday', 'B'),
('Which shape has 3 sides?', 'Square', 'Triangle', 'Rectangle', 'Circle', 'B'),
('Which month has 28 days?', 'February', 'All months', 'April', 'June', 'B');