CREATE DATABASE OgrenciBilgiSistemi ;

CREATE TABLE Fakulteler
(
FakulteID int primary key identity (1,1),
FakulteAdi nvarchar (100) not null,
);

CREATE TABLE Bolumler
(
BolumID int primary key identity,
BolumAdi nvarchar (100) not null,
FakulteID int not null,
FOREIGN KEY (FakulteID) REFERENCES Fakulteler(FakulteID)
);

CREATE TABLE Ogrenciler 
(
OgrenciId int primary key identity(1,1),
OgrenciNo varchar (20) unique,
ad nvarchar (50) not null,
soyad nvarchar (50) not null,
TCNo char(11),
DogumTarihi date,
BolumID int,
KayitTarihi date,
FOREIGN KEY (BolumID) REFERENCES Bolumler(BolumID)
);

CREATE TABLE OgretimElemanlari
(
AkademisyenID int primary key identity (1,1),
ad nvarchar (50),
soyad nvarchar (50),
unvan nvarchar (50),
BolumID int,
FOREIGN KEY (BolumID) REFERENCES Bolumler(BolumID)
);

CREATE TABLE Dersler 
(
DersID int primary key identity (1,1),
DersKodu varchar (20),
DersAdi nvarchar(100),
kredi int,
AKTS int,
BolumID int,
AkademisyenID int,
FOREIGN KEY (BolumID) REFERENCES Bolumler(BolumID),
FOREIGN KEY (AkademisyenID) REFERENCES OgretimElemanlari(AkademisyenID)
);

CREATE TABLE Donemler
(
DonemID int primary key identity (1,1),
DonemAdi varchar (20)
);

CREATE TABLE DersKayitlari 
(
KayitID int primary key identity (1,1),
OgrenciID int,
DersID int,
DonemID int,
FOREIGN KEY (OgrenciID) REFERENCES Ogrenciler(OgrenciID),
FOREIGN KEY (DersID) REFERENCES Dersler(DersID),
FOREIGN KEY (DonemID) REFERENCES Donemler(DonemID)
);

CREATE TABLE Notlar
(
NotID int primary key identity (1,1),
KayitID int,
vize decimal (5,2),
final decimal (5,2),
but decimal (5,2),
BasariNotu decimal (5,2),
HarfNotu varchar (2),
FOREIGN KEY (KayitID) REFERENCES DersKayitlari(KayitID)
);



INSERT INTO Fakulteler (FakulteAdi) VALUES
('mühendislik fakültesi'),('eğitim fakültesi'),('turizm fakültesi'),('eczacılık fakültesi');

SELECT * FROM Fakulteler

INSERT INTO Bolumler VALUES
('bilgisayar mühendisliği',1),('inşaat mühendisliği',1),('elektrik-elektronik mühendisliği',1),('yazılım mühendisliği',1),('kimya mühendisliği',1),('makine mühendisliği',1),
('güzel sanatlar eğitimi bölümü',2),('özel eğitim bölümü',2),('matematik ve fen eğitimi bölümü',2),('türkçe ve sosyal bilimler eğitimi bölümü',2),('yabancı diller eğitimi bölümü',2),
('gastronomi bölümü',3),('turizm işletmeciliği bölümü',3),('turizm rehberliği bölümü',3),
('eczacılık bölümü',4),('eczacılık teknolojisi bölümü',4),('temel eczacılık bölümü',4)


INSERT INTO Ogrenciler (OgrenciNo,ad,soyad,TCNo,DogumTarihi,BolumID,KayitTarihi)
VALUES
(2510002,'ali','yılmaz','11097122710','2006-10-31',4,'2025-09-05'),
(2410001,'ahmet','bayraktar','13457351330','2005-12-01',12,'2024-09-11'),
(2510001,'selen','gürel','11347111962','2004-02-10',5,'2025-10-01'),
(2310001,'jale','ece','13122735487','2005-09-27',15,'2023-09-13'),
(2510003,'duygu','atıl','11677345715','2006-08-10',8,'2025-09-07'),
(2310002,'cemal','altan','11034321811','2004-08-08',9,'2023-09-20'),
(2410003,'aslı','yılmaz','12887378718','2005-11-25',6,'2024-09-17'),
(2410004,'hüseyin','gümüş','34256351711','2005-05-12',13,'2024-09-02'),
(2510011,'bilge','aksoy','23497389700','2006-04-02',10,'2025-09-11'),
(2510012,'deniz','gündüzer','11393301712','2006-03-10',2,'2025-09-14'),
(2310011,'ali','özer','11200351790','2004-02-17',1,'2023-09-17'),
(2410012,'yasemin','mete','25697321122','2005-01-28',5,'2024-09-10');


INSERT INTO OgretimElemanlari VALUES
('ayşe','kaya','Dr. Öğr. Gör.',1),
('erdinç','avaroğlu','Prof. Dr.',1),
('hamza','erol','Prof. Dr.',1),
('deniz','dinç','Dr. Öğr. Gör.',2),
('sinem','aydın','Prof. Dr.',2),
('mehmet','uslu','Öğr. Gör.',2),
('didem','yalın','Prof. Dr.',3),
('ışıl','kobal','Prof. Dr.',3),
('ahmet','turan','Dr. Öğr. Gör.',3),
('bilge','yıldız','Prof. Dr.',4),
('umay','türkoğlu','Dr. Öğr. Gör.',4),
('ahmet','sidar','Öğr. Gör.',4),
('ülkü','pak','Dr. Öğr. Gör.',5),
('bartu','yılmaz','Öğr. Gör.',5),
('hamit','gündüzer','Dr. Öğr. Gör.',6),
('elif','aydın','Prof. Dr.',6),
('ceren','durmuş','Prof. Dr.',7),
('deniz','dinç','Dr. Öğr. Gör.',8),
('hanife','öztürk','Öğr. Gör.',9),
('emre','koç','Öğr. Gör.',9),
('selin','yıldız','Öğr. Gör.',10),
('can','acar','Dr. Öğr. Gör.',11),
('elife','çelik','Dr. Öğr. Gör.',12),
('selim','korkmaz','Öğr. Gör.',12),
('ece','güneş','Dr. Öğr. Gör.',13),
('inci','arslan','Öğr. Gör.',13),
('sıla','ay','Dr. Öğr. Gör.',14),
('emine','soydan','Prof. Dr.',15),
('deniz','elmas','Doç.Dr.',15),
('murat','öztürk','Dr. Öğr. Gör.',15),
('burak','dinç','Dr. Öğr. Gör.',15),
('kenan','toran','Dr. Öğr. Gör.',16),
('tomris','şahin','Öğr. Gör.',17);


INSERT INTO Dersler VALUES
('BM201','Veri Yapıları',4,6,1,1),
('BM202','Algoritma Analizi',4,6,1,2),
('BM203','Bilgisayar Mimarisi',4,6,1,3),
('INS201','Statik',4,6,2,4),
('INS202','Mukavemet',4,6,2,5),
('INS203','Yapı Malzemeleri',3,5,2,6),
('EEM201','Devre Analizi',4,6,3,7),
('EEM202','Elektronik Devreler',4,6,3,8),
('EEM203','Sayısal Tasarım',3,5,3,9),
('YZM201','Nesne Tabanlı Programlama',4,6,4,10),
('YZM202','Veri Yapıları ve Algoritmalar',4,6,4,11),
('YZM203','Yazılım Mühendisliği',4,6,4,12),
('KIM201','Kimyasal Termodinamik',4,6,5,13),
('KIM202','Akışkanlar Mekaniği',4,6,5,14),
('MAK201','Termodinamik',4,6,6,15),
('MAK202','Mukavemet',4,6,6,16),
('GSE201','Temel Sanat Eğitimi',3,5,7,17),
('OZE201','Özel Eğitime Giriş',3,5,8,18),
('MTE201','Analiz I',4,6,9,19),
('MTE202','Lineer Cebir',4,6,9,20),
('MTE202','Lineer Cebir',4,6,10,21),
('YDE201','İngilizce Dilbilgisi',3,5,11,22),
('GAS201','Temel Mutfak Teknikleri',4,6,12,23),
('GAS202','Dünya Mutfakları',3,5,12,24),
('TUR201','Turizm İşletmeciliğine Giriş',3,5,13,25),
('TUR202','Konaklama İşletmeciliği',4,6,13,26),
('TRH202','Anadolu Uygarlıkları',3,5,14,27),
('ECZ201','Farmasötik Kimya',4,6,15,28),
('ECZ202','Farmakoloji',4,6,15,29),
('ECZ203','Farmasötik Teknoloji',4,6,15,30),
('ECZ204','Toksikoloji',4,6,15,28),
('ECZ205','Klinik Eczacılık',4,6,15,29),
('ECZ207','Biyokimya',4,8,15,30),
('ECZ208','Mikrobiyoloji',4,6,15,28),
('ECT201','İlaç Üretim Teknolojileri',4,6,16,31),
('TEB201','Anatomi ve Fizyoloji',4,6,17,32);

INSERT INTO Donemler (DonemAdi) VALUES
('2025 Güz'),
('2026 Bahar'),
('2026 Güz'),
('2027 Bahar');


INSERT INTO DersKayitlari (OgrenciID,dersID,DonemID) VALUES
(5,10,1),(5,11,1),(5,12,1),
(6,23,1),(6,24,1),(6,23,2),
(7,13,1),(7,14,1),(7,13,2),
(8,28,1),(8,29,1),(8,30,1),
(9,18,1),(9,18,2),(9,18,3),
(10,25,1),(10,26,1),(10,25,2),
(11,15,1),(11,16,1),(11,15,2),
(12,27,1),(12,27,2),(12,27,3),
(13,21,1),(13,21,2),(13,21,3),
(14,4,1),(14,5,1),(14,6,1),
(15,1,1),(15,2,1),(15,3,1),
(16,13,1),(16,14,1),(16,13,2);


INSERT INTO Notlar (KayitID,Vize,Final,But,BasariNotu,HarfNotu) VALUES
(1,75,80,NULL,78,'BB'),
(2,90,95,NULL,93,'AA'),
(3,65,70,NULL,68,'CB'),
(4,85,90,NULL,88,'BA'),
(5,55,60,NULL,58,'CC'),
(6,45,50,65,57,'CC'),
(7,78,82,NULL,80,'BB'),
(8,92,94,NULL,93,'AA'),
(9,68,72,NULL,70,'CB'),
(10,88,91,NULL,90,'AA'),
(11,60,65,NULL,63,'CC'),
(12,73,77,NULL,75,'BB'),
(13,81,84,NULL,83,'BA'),
(14,58,62,NULL,60,'CC'),
(15,95,97,NULL,96,'AA'),
(16,66,71,NULL,69,'CB'),
(17,79,85,NULL,82,'BA'),
(18,52,58,NULL,56,'CC'),
(19,87,89,NULL,88,'BA'),
(20,70,75,NULL,73,'BB'),
(21,91,93,NULL,92,'AA'),
(22,64,68,NULL,66,'CB'),
(23,76,80,NULL,78,'BB'),
(24,83,87,NULL,85,'BA'),
(25,48,55,70,59,'CC'),
(26,89,92,NULL,91,'AA'),
(27,72,76,NULL,74,'BB'),
(28,67,73,NULL,70,'CB'),
(29,94,96,NULL,95,'AA'),
(30,57,63,NULL,60,'CC'),
(31,80,85,NULL,83,'BA'),
(32,69,74,NULL,72,'CB'),
(33,86,90,NULL,88,'BA'),
(34,61,66,NULL,64,'CC'),
(35,77,81,NULL,79,'BB'),
(36,93,95,NULL,94,'AA');


SELECT o.ad, o.soyad, b.bolumadi FROM Ogrenciler o INNER JOIN Bolumler b ON o.BolumID=b.BolumID;

SELECT o.ad, o.soyad, d.dersadi, n.basarinotu, n.harfnotu FROM Ogrenciler o
INNER JOIN DersKayitlari dk ON o.ogrenciID=dk.OgrenciID INNER JOIN dersler d
ON dk.dersID = d.dersID INNER JOIN notlar n ON dk.KayitID = n.KayitID ;


SELECT b.bolumadi, AVG(n.basarinotu) AS bolumortalamasi FROM bolumler b
INNER JOIN Ogrenciler o ON b.BolumID = o.BolumID
INNER JOIN DersKayitlari dk ON o.OgrenciID = dk.OgrenciID
INNER JOIN Notlar n ON dk.KayitID = n.KayitID
GROUP BY b.BolumAdi ORDER BY BolumOrtalamasi DESC;

SELECT * FROM ogrenciler WHERE ad LIKE 'a%';

UPDATE ogrenciler SET ad = 'alihan' WHERE OgrenciID = 5;

SELECT * FROM Notlar WHERE BasariNotu BETWEEN 70 AND 90;

SELECT MAX(BasariNotu) FROM Notlar;






















