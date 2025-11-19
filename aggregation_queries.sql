CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Country VARCHAR(50)
);

CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(150),
    AuthorID INT,
    PublishedYear INT,
    Genre VARCHAR(50),
    Price DECIMAL(10, 2), -- New column for SUM/AVG tasks
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);


INSERT INTO Authors (Name, Country) VALUES 
('J.K. Rowling', 'UK'), ('George Orwell', 'UK'), ('Jane Austen', 'UK');

INSERT INTO Books (Title, AuthorID, PublishedYear, Genre, Price) VALUES 
('Harry Potter 1', 1, 1997, 'Fantasy', 20.00),
('Harry Potter 2', 1, 1998, 'Fantasy', 25.00),
('1984', 2, 1949, 'Dystopian', 15.50),
('Animal Farm', 2, 1945, 'Satire', 12.00),
('Pride and Prejudice', 3, 1813, 'Romance', 10.00);


SELECT COUNT(*) AS TotalBooks FROM Books;


SELECT SUM(Price) AS TotalValue FROM Books;


SELECT AVG(Price) AS AveragePrice FROM Books;

SELECT MIN(PublishedYear) AS OldestBook, MAX(PublishedYear) AS NewestBook 
FROM Books;

SELECT Genre, COUNT(*) AS NumberOfBooks 
FROM Books 
GROUP BY Genre;

SELECT AuthorID, AVG(Price) AS AvgAuthorPrice 
FROM Books 
GROUP BY AuthorID;


SELECT Genre, COUNT(*) AS BookCount 
FROM Books 
GROUP BY Genre 
HAVING COUNT(*) > 1;
