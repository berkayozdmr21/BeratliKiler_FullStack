-- PROJE: Beratlý Kiler E-Ticaret Veri Yönetim Sistemi
-- HAZIRLAYAN: [Adýn Soyadýn]

-- ==========================================
-- BÖLÜM 1: Veri Tabaný Tasarýmý (DDL)
-- ==========================================

-- 1. Veri Tabaný Oluþturma [cite: 173-174]

DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Categories;
GO
CREATE DATABASE BeratliKilerDB;
GO

USE BeratliKilerDB;
GO

-- 2. Tablo Gereksinimleri

-- A. Tablo: Categories (Kategoriler) - Ana Tablo [cite: 176-178]
CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY, -- Otomatik artan (Identity 1,1)
    CategoryName VARCHAR(50) NOT NULL -- Boþ geçilemez
);

-- C. Tablo: Customers (Müþteriler) - Ana Tablo [cite: 185-189]
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY, -- Otomatik artan
    FullName VARCHAR(50) NOT NULL, -- Müþteri adý soyadý
    City VARCHAR(20), -- Þehir bilgisi
    Email VARCHAR(100) UNIQUE -- E-posta adresi benzersiz olmalý
);

-- B. Tablo: Products (Ürünler) - Baðýmlý Tablo [cite: 179-184]
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY, -- Otomatik artan
    ProductName VARCHAR(100) NOT NULL, -- Boþ geçilemez
    Price DECIMAL(10,2), -- Ürün fiyatý
    Stock INT DEFAULT 0, -- Stok adedi (Varsayýlan deðer 0)
    CategoryID INT FOREIGN KEY REFERENCES Categories(CategoryID) -- Categories tablosuna baðlanacak
);

-- D. Tablo: Orders (Sipariþler) - Baðýmlý Tablo [cite: 190-194]
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY, -- Otomatik artan
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID), -- Customers tablosuna baðlanacak
    OrderDate DATETIME DEFAULT GETDATE(), -- Varsayýlan deðer GETDATE()
    TotalAmount DECIMAL(10,2) -- Toplam sipariþ tutarý
);

-- E. Tablo: OrderDetails (Sipariþ Detaylarý - Ara Tablo) [cite: 195-199]
CREATE TABLE OrderDetails (
    DetailID INT IDENTITY(1,1) PRIMARY KEY, -- Otomatik artan
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID), -- Orders tablosuna baðlanacak
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID), -- Products tablosuna baðlanacak
    Quantity INT -- Kaç adet alýndýðý
);
GO

-- ==========================================
-- BÖLÜM 2: Veri Giriþi (DML - Insert)
-- ==========================================

-- Görev 1: 5 Adet Kategori Ekleme
INSERT INTO Categories (CategoryName) VALUES
('Yöresel Ürünler'),
('Fonksiyonel Gýdalar'),
('Tarihi Ýçecekler'),
('Süt Ürünleri'),
('Sýfýr Atýk Ürünleri');

-- Görev 2: 12 Adet Ürün Ekleme (Kategorilere baðlý)
INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES
('Mardin Derik Zeytinyaðý', 250.00, 50, 1),
('Kýzýltepe Kýrmýzý Mercimeði', 120.00, 100, 1),
('Doðal Sumak Ekstresi', 180.00, 40, 2),
('Filizlendirilmiþ Mercimek Unu', 150.00, 30, 2),
('Osmanlý Þerbeti (Demirhindi)', 85.00, 60, 3),
('Geleneksel Reyhan Þerbeti', 75.00, 55, 3),
('Tescilli Afyon Kaymaðý', 300.00, 15, 4), 
('Manda Kaymaðý', 350.00, 10, 4),      
('Meyve Kabuðu Tozu Baharatý', 60.00, 80, 5),
('Kompost Edilebilir Saklama Kabý', 110.00, 100, 5),
('Geleneksel Nar Ekþisi', 200.00, 45, 1),
('Fonksiyonel Probiyotik Yoðurt', 90.00, 25, 4);

-- Görev 3: 6 Adet Müþteri Ekleme
INSERT INTO Customers (FullName, City, Email) VALUES
('Ahmet Yýlmaz', 'Ýstanbul', 'ahmet.yilmaz@email.com'), 
('Ayþe Kaya', 'Gaziantep', 'ayse.kaya@email.com'),
('Mehmet Demir', 'Mardin', 'mehmet.demir@email.com'),
('Fatma Þahin', 'Ankara', 'fatma.sahin@email.com'),
('Ali Can', 'Ýzmir', 'ali.can@email.com'),
('Zeynep Çelik', 'Bursa', 'zeynep.celik@email.com');

-- Görev 4: Sipariþler ve Sipariþ Detaylarý Ekleme
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, GETDATE()-5, 430.00), 
(2, GETDATE()-2, 250.00), 
(3, GETDATE()-10, 180.00),
(1, GETDATE()-1, 150.00), 
(4, GETDATE()-15, 650.00),
(5, GETDATE()-3, 85.00),  
(6, GETDATE(), 300.00),   
(2, GETDATE()-8, 110.00); 

INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES 
(1, 1, 1), (1, 3, 1), 
(2, 1, 1),            
(3, 3, 1),            
(4, 4, 1),            
(5, 7, 1), (5, 8, 1), 
(6, 5, 1),            
(7, 7, 1),            
(8, 10, 1);           
GO

-- ==========================================
-- BÖLÜM 3: Sorgulama ve Analiz (DQL)
-- ==========================================

-- 1. Temel Listeleme: Stok miktarý 20'den az olan ürünler (AZALAN sýra) [cite: 209-211]
SELECT ProductName, Stock
FROM Products
WHERE Stock < 20
ORDER BY Stock DESC;

-- 2. Veri Birleþtirme (JOIN): Müþteri, Þehir, Sipariþ Tarihi ve Toplam Tutar [cite: 212-214]
SELECT c.FullName, c.City, o.OrderDate, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 3. Çoklu Birleþtirme: "Ahmet Yýlmaz" isimli müþterinin aldýðý ürünler [cite: 215-217]
SELECT p.ProductName, p.Price, cat.CategoryName
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Categories cat ON p.CategoryID = cat.CategoryID
WHERE c.FullName = 'Ahmet Yýlmaz';

-- 4. Gruplama: Hangi kategoride toplam kaç adet ürünümüz var? [cite: 218-220]
SELECT cat.CategoryName, COUNT(p.ProductID) AS UrunAdedi
FROM Categories cat
LEFT JOIN Products p ON cat.CategoryID = p.CategoryID
GROUP BY cat.CategoryName;

-- 5. Ciro Analizi (Zor): Müþterilerin kazandýrdýðý toplam ciro [cite: 221-223]
SELECT c.FullName, SUM(o.TotalAmount) AS ToplamCiro
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.FullName
ORDER BY ToplamCiro DESC;

-- 6. Zaman Analizi: Sipariþlerin üzerinden kaç gün geçtiði [cite: 224-226]
SELECT OrderID, OrderDate, DATEDIFF(DAY, OrderDate, GETDATE()) AS GecenGun
FROM Orders;
GO

-- ==========================================
-- BÖLÜM 4: Ýleri Seviye Nesneler
-- ==========================================

-- 1. View (Görünüm) Oluþturma: vw_SiparisOzet [cite: 228-230]
CREATE VIEW vw_SiparisOzet AS
SELECT c.FullName AS MusteriAdi, o.OrderDate AS SiparisTarihi, p.ProductName AS UrunAdi, od.Quantity AS Adet
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID;
GO

-- 2. Yedekleme (Backup) [cite: 231-233]
BACKUP DATABASE BeratliKilerDB 
TO DISK = 'C:\Yedek\BeratliKilerDB.bak';
GO

