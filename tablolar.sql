CREATE DATABASE techcareer_bitirme;

CREATE TABLE [Musteri](
    [id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    [ad] VARCHAR(255) NOT NULL,
    [soyad] VARCHAR(255) NOT NULL,
    [email] VARCHAR(255) NOT NULL,
    [sehir] VARCHAR(255) NOT NULL,
    [kayit_tarihi] DATE NOT NULL
);
ALTER TABLE [Musteri] ADD CONSTRAINT [musteri_email_unique] UNIQUE ([email]);

CREATE TABLE [Urun](
    [id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    [ad] VARCHAR(255) NOT NULL,
    [fiyat] DECIMAL(8,2) NOT NULL,
    [stok] INT NOT NULL DEFAULT 0,
    [kategori_id] INT NOT NULL,
    [satici_id] INT NOT NULL
);

CREATE TABLE [Kategori](
    [id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    [ad] VARCHAR(255) NOT NULL
);

CREATE TABLE [Satici](
    [id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    [ad] VARCHAR(255) NOT NULL,
    [adres] VARCHAR(255) NULL
);

CREATE TABLE [Siparis](
    [id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    [musteri_id] INT NOT NULL,
    [tarih] DATETIME NOT NULL,
    [toplam_tutar] DECIMAL(8,2) NOT NULL,
    [odeme_turu] VARCHAR(255) NOT NULL
);

CREATE TABLE [Siparis_Detay](
    [id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    [siparis_id] INT NOT NULL,
    [urun_id] INT NOT NULL,
    [adet] INT NOT NULL,
    [fiyat] DECIMAL(8,2) NOT NULL
);

ALTER TABLE [Siparis_Detay] 
    ADD CONSTRAINT [siparis_detay_siparis_id_foreign] FOREIGN KEY([siparis_id]) REFERENCES [Siparis]([id]);

ALTER TABLE [Urun] 
    ADD CONSTRAINT [urun_satici_id_foreign] FOREIGN KEY([satici_id]) REFERENCES [Satici]([id]);

ALTER TABLE [Siparis_Detay] 
    ADD CONSTRAINT [siparis_detay_urun_id_foreign] FOREIGN KEY([urun_id]) REFERENCES [Urun]([id]);

ALTER TABLE [Urun] 
    ADD CONSTRAINT [urun_kategori_id_foreign] FOREIGN KEY([kategori_id]) REFERENCES [Kategori]([id]);

ALTER TABLE [Siparis] 
    ADD CONSTRAINT [siparis_musteri_id_foreign] FOREIGN KEY([musteri_id]) REFERENCES [Musteri]([id]);

ALTER TABLE [Urun]
ADD CONSTRAINT [chk_urun_fiyat_pozitif] CHECK ([fiyat] >= 0);

ALTER TABLE [Urun]
ADD CONSTRAINT [chk_urun_stok_pozitif] CHECK ([stok] >= 0);

