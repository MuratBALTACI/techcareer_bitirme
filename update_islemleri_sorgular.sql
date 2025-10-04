update Musteri
set email = 'fatma_celik@example.com'
where id = 4

update Musteri
set email = 'elif_ozarslan@gmail.com',sehir = 'İzmir'
where id = 6

update Musteri
set sehir = 'Ankara'

update Urun
set stok = stok+10
where stok<45

update Musteri
set sehir = case
	when sehir = 'İstanbul' Then 'İzmir'
	when sehir = 'İzmir' Then 'İstanbul'
	else sehir
	end;

delete from Musteri
where id in (
    select musteri_id 
    from Siparis 
    where odeme_turu = 'Kapıda Ödeme'
);

TRUNCATE TABLE Siparis;


update Urun
set stok = stok-1
where id = 1
--C. Veri Sorgulama ve Raporlama

--En çok sipariş veren 5 müşteri
select top 5 Musteri.id, Musteri.ad, Musteri.soyad,COUNT(Siparis.id) as toplam_siparis
from Musteri
join Siparis on Musteri.id = Siparis.musteri_id
group by Musteri.id, Musteri.ad, Musteri.soyad
order by toplam_siparis desc

--En çok satılan ürünler
select Urun.id, Urun.ad, SUM(Siparis_Detay.adet) as toplam_satis
from Urun,Siparis_Detay
where Siparis_Detay.id = Urun.id
group by Urun.id, Urun.ad
order by toplam_satis desc;


--En yüksek cirosu olan satıcılar

select Satici.id, Satici.ad, SUM(Siparis_Detay.adet * Urun.fiyat) as toplam_ciro
from Satici,Siparis_Detay,Urun
where Satici.id = Urun.satici_id and Siparis_Detay.urun_id = Urun.id
group by Satici.id, Satici.ad
order by toplam_ciro desc;

--Aggregate & Group By:

--Şehirlere göre müşteri sayısı.
select Musteri.sehir, COUNT(Musteri.sehir) as toplam
from Musteri
group by sehir

--Kategori bazlı toplam satışlar
select Kategori.ad,SUM(Siparis_Detay.adet * Urun.fiyat) as toplam_satis
from Kategori,Urun,Siparis_Detay
Where Urun.kategori_id = Kategori.id and Siparis_Detay.id = Urun.id
group by Kategori.ad

--Aylara göre sipariş sayısı.
select month(Siparis.tarih) as Aylar, COUNT(Siparis.tarih) as siparis_sayisi
from Siparis
group by month(Siparis.tarih)

--Join'ler
--- Siparişlerde müşteri bilgisi + ürün bilgisi + satıcı bilgisi.
select Siparis.id,Musteri.ad as musteri_ad,Urun.ad as urun_ad,Satici.ad as satici_ad,Siparis_Detay.adet
from Siparis_Detay inner join Urun  on Siparis_Detay.urun_id = Urun.id 
inner join Siparis on Siparis_Detay.siparis_id = Siparis.id  inner join Musteri on Siparis.musteri_id = Musteri.id 
inner join Satici on Urun.satici_id = Satici.id;

--Hiç satılmamış ürünler.
select Urun.id, Urun.ad
from Urun left join Siparis_Detay on Urun.id = Siparis_Detay.urun_id
where Siparis_Detay.urun_id is null;

-- Hiç sipariş vermemiş müşteriler.
select Musteri.id, Musteri.ad, Musteri.soyad
from Musteri left join Siparis on Musteri.id = Siparis.musteri_id
where Siparis.id is null;

--D. İleri Seviye Görevler (Opsiyonel)

--En çok kazanç sağlayan ilk 3 kategori.
select Kategori.ad as kategori, SUM(Siparis_Detay.adet * Urun.fiyat) as toplam_ciro
from Kategori,Urun,Siparis_Detay
where Urun.kategori_id = Kategori.id and Siparis_Detay.urun_id = Kategori.id
group by Kategori.ad
order by toplam_ciro DESC


-- En az bir kez elektronik ürün satın alan müşteriler
select distinct Musteri.id, Musteri.ad, Musteri.soyad
FROM Musteri, Siparis, Siparis_Detay, Urun, Kategori
where Musteri.id = Siparis.musteri_id and Siparis.id = Siparis_Detay.siparis_id
and Siparis_Detay.urun_id = Urun.id and Urun.kategori_id = Kategori.id
and Kategori.ad = 'Elektronik';

