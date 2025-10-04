INSERT INTO [Kategori] ([ad]) VALUES
('Elektronik'),
('Giyim'),
('Kitap'),
('Ev & Yaþam'),
('Spor & Outdoor');

INSERT INTO [Satici] ([ad], [adres]) VALUES
('TeknoMarket', 'Ýstanbul'),
('ModaDükkan', 'Ankara'),
('KitapYurdu', 'Ýzmir'),
('EvTrend', 'Bursa'),
('SporX', 'Antalya');

INSERT INTO [Musteri] ([ad], [soyad], [email], [sehir], [kayit_tarihi]) VALUES
('Ahmet', 'Yýlmaz', 'ahmet.yilmaz@example.com', 'Ýstanbul', '2023-01-10'),
('Ayþe', 'Demir', 'ayse.demir@example.com', 'Ankara', '2023-02-15'),
('Mehmet', 'Kaya', 'mehmet.kaya@example.com', 'Ýzmir', '2023-03-20'),
('Fatma', 'Çelik', 'fatma.celik@example.com', 'Bursa', '2023-04-05'),
('Can', 'Öztürk', 'can.ozturk@example.com', 'Antalya', '2023-05-18'),
('Elif', 'Arslan', 'elif.arslan@example.com', 'Ýstanbul', '2023-06-12');


INSERT INTO [Urun] ([ad], [fiyat], [stok], [kategori_id], [satici_id]) VALUES
('Akýllý Telefon', 15000.00, 50, 1, 1),
('Laptop', 25000.00, 30, 1, 1),
('Tiþört', 250.00, 100, 2, 2),
('Roman Kitabý', 120.00, 200, 3, 3),
('Koltuk Takýmý', 18000.00, 10, 4, 4),
('Koþu Ayakkabýsý', 1200.00, 40, 5, 5);

INSERT INTO [Siparis] ([musteri_id], [tarih], [toplam_tutar], [odeme_turu]) VALUES
(1, '2023-07-01', 15000.00, 'Kredi Kartý'),
(2, '2023-07-03', 25000.00, 'Havale'),
(3, '2023-07-05', 370.00, 'Kapýda Ödeme'),
(4, '2023-07-08', 18000.00, 'Kredi Kartý'),
(5, '2023-07-10', 1200.00, 'Nakit'),
(6, '2023-07-12', 25250.00, 'Kredi Kartý');

INSERT INTO [Siparis_Detay] ([siparis_id], [urun_id], [adet], [fiyat]) VALUES
(1, 1, 1, 15000.00),   -- Ahmet akýllý telefon aldý
(2, 2, 1, 25000.00),   -- Ayþe laptop aldý
(3, 3, 1, 250.00),     -- Mehmet tiþört aldý
(3, 4, 1, 120.00),     -- Mehmet kitap aldý
(4, 5, 1, 18000.00),   -- Fatma koltuk aldý
(5, 6, 1, 1200.00),    -- Can koþu ayakkabýsý aldý
(6, 2, 1, 25000.00),   -- Elif laptop aldý
(6, 3, 1, 250.00);     -- Elif tiþört aldý

