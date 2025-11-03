
--1

DROP DATABASE IF EXISTS okul_bilgi_sistemi;
CREATE DATABASE okul_bilgi_sistemi;




-- 2_schema.sql
BEGIN;

-- Temizlik: varsa eskilerini sil (bağımlılıklar nedeniyle sıraya dikkat)
DROP TABLE IF EXISTS ogrenci_dersleri CASCADE;
DROP TABLE IF EXISTS ogrenciler CASCADE;
DROP TABLE IF EXISTS dersler CASCADE;
DROP TABLE IF EXISTS ogretmenler CASCADE;
DROP TABLE IF EXISTS bolumler CASCADE;

-- Bölümler
CREATE TABLE bolumler (
  bolum_id   SERIAL PRIMARY KEY,
  bolum_adi  VARCHAR(100) NOT NULL
);

-- Öğretmenler
CREATE TABLE ogretmenler (
  ogretmen_id SERIAL PRIMARY KEY,
  ad          VARCHAR(50) NOT NULL,
  soyad       VARCHAR(50) NOT NULL,
  bolum_id    INT NOT NULL REFERENCES bolumler(bolum_id)
);

-- Dersler
CREATE TABLE dersler (
  ders_id     SERIAL PRIMARY KEY,
  ders_kodu   VARCHAR(20) NOT NULL UNIQUE,
  ders_adi    VARCHAR(150) NOT NULL,
  kredi       INT NOT NULL CHECK (kredi >= 0),
  ogretmen_id INT NOT NULL REFERENCES ogretmenler(ogretmen_id)
);

-- Öğrenciler
CREATE TABLE ogrenciler (
  ogrenci_id  SERIAL PRIMARY KEY,
  ogrenci_no  VARCHAR(20) NOT NULL UNIQUE,
  ad          VARCHAR(50) NOT NULL,
  soyad       VARCHAR(50) NOT NULL,
  bolum_id    INT NOT NULL REFERENCES bolumler(bolum_id)
);

-- Öğrenci Dersleri (kayıtlar)
CREATE TABLE ogrenci_dersleri (
  kayit_id    SERIAL PRIMARY KEY,
  ogrenci_id  INT NOT NULL REFERENCES ogrenciler(ogrenci_id) ON DELETE CASCADE,
  ders_id     INT NOT NULL REFERENCES dersler(ders_id) ON DELETE CASCADE,
  vize_notu   NUMERIC(5,2) CHECK (vize_notu >= 0 AND vize_notu <= 100),
  final_notu  NUMERIC(5,2) CHECK (final_notu >= 0 AND final_notu <= 100),
  yil         INT NOT NULL CHECK (yil >= 1900),
  donem       INT NOT NULL CHECK (donem >= 1),
  CONSTRAINT uq_ogrenci_ders_yil_donem UNIQUE (ogrenci_id, ders_id, yil, donem)
);

-- Index önerileri
CREATE INDEX idx_ogrenci_no ON ogrenciler(ogrenci_no);
CREATE INDEX idx_ders_kodu ON dersler(ders_kodu);
CREATE INDEX idx_ogrenci_ders_ogrenci ON ogrenci_dersleri(ogrenci_id);
CREATE INDEX idx_ogrenci_ders_ders ON ogrenci_dersleri(ders_id);

COMMIT;

--3

-- 1) Bölümler
INSERT INTO bolumler (bolum_adi) VALUES
  ('Bilgisayar Muhendisligi'),
  ('Matematik'),
  ('Fizik'),
  ('Elektrik-Elektronik Muhendisligi'),
  ('Makine Muhendisligi'),
  ('Insaat Muhendisligi'),
  ('Endustri Muhendisligi'),
  ('Kimya Muhendisligi'),
  ('Molekuler Biyoloji ve Genetik'),
  ('Psikoloji'),
  ('Iktisat'),
  ('Isletme'),
  ('Hukuk'),
  ('Tip'),
  ('Dis Hekimligi'),
  ('Eczacilik'),
  ('Sosyoloji'),
  ('Uluslararasi Iliskiler'),
  ('Gorsel Iletisim Tasarimi'),
  ('Mimarlik');


-- 2) Ogretmenler (id otomatik artiyor)
INSERT INTO ogretmenler (ad, soyad, bolum_id) VALUES
  ('Ali', 'Yilmaz', 1),
  ('Ayse', 'Demir', 2),
  ('Mehmet', 'Kara', 3),
  ('Zeynep', 'Aydin', 4),
  ('Burak', 'Sahin', 5),
  ('Elif', 'Gunes', 6),
  ('Can', 'Koc', 7),
  ('Selin', 'Ersoy', 8),
  ('Tamer', 'Ugur', 9),
  ('Deniz', 'Kurt', 10),
  ('Nazli', 'Tunc', 11),
  ('Hakan', 'Oz', 12),
  ('Banu', 'Yildiz', 13),
  ('Serdar', 'Aksoy', 14),
  ('Gulsah', 'Kurt', 15),
  ('Mert', 'Gunes', 16),
  ('Zeynep', 'Koc', 17),
  ('Burak', 'Ugur', 18),
  ('Selin', 'Kurt', 19),
  ('Tamer', 'Tunc', 20);


-- 3) Dersler (ogretmen_id'ler 1–20)
INSERT INTO dersler (ders_kodu, ders_adi, kredi, ogretmen_id) VALUES
  ('BLG101', 'Programlamaya Giris', 6, 1),
  ('MAT101', 'Matematik I', 5, 2),
  ('FZK101', 'Fizik I', 4, 3),
  ('EEE101', 'Devre Teorisi', 5, 4),
  ('MEK101', 'Teknik Resim', 4, 5),
  ('INS101', 'Yapi Bilgisi', 5, 6),
  ('END101', 'Yoneylem Arastirmasi', 6, 7),
  ('KIM101', 'Genel Kimya', 5, 8),
  ('MBG101', 'Genetik Ilkeleri', 4, 9),
  ('PSK101', 'Psikolojiye Giris', 5, 10),
  ('IKT101', 'Mikroiktisat', 5, 11),
  ('ISL101', 'Isletmeye Giris', 4, 12),
  ('HUK101', 'Anayasa Hukuku', 6, 13),
  ('TIP101', 'Anatomi', 6, 14),
  ('DIS101', 'Agiz Dis Sagligi', 5, 15),
  ('ECZ101', 'Farmakolojiye Giris', 5, 16),
  ('SOS101', 'Toplumsal Yapilar', 4, 17),
  ('UI101', 'Uluslararasi Sistemler', 5, 18),
  ('GIT101', 'Tasarim Ilkeleri', 4, 19),
  ('MIM101', 'Mimarlik Tarihi', 5, 20);


SELECT * FROM ogretmenler;


-- 4) Ogrenciler (80 ogrenci, bolum_id ile eslesiyor)
INSERT INTO ogrenciler (ogrenci_no, ad, soyad, bolum_id) VALUES
  ('2023001', 'Elif', 'Can', 1),
  ('2023002', 'Mert', 'Yildiz', 2),
  ('2023003', 'Zeynep', 'Acar', 1),
  ('2023004', 'Burak', 'Sahin', 2),
  ('2023005', 'Selin', 'Koc', 3),
  ('2023006', 'Tamer', 'Ugur', 3),
  ('2023007', 'Deniz', 'Kurt', 4),
  ('2023008', 'Nazli', 'Tunc', 4),
  ('2023009', 'Hakan', 'Oz', 5),
  ('2023010', 'Banu', 'Yildiz', 5),
  ('2023011', 'Serdar', 'Aksoy', 6),
  ('2023012', 'Gulsah', 'Kurt', 6),
  ('2023013', 'Canan', 'Gunes', 7),
  ('2023014', 'Okan', 'Yalcin', 7),
  ('2023015', 'Ece', 'Dogan', 8),
  ('2023016', 'Murat', 'Celik', 8),
  ('2023017', 'Zeynep', 'Ersoy', 9),
  ('2023018', 'Ali', 'Yilmaz', 9),
  ('2023019', 'Ayse', 'Demir', 10),
  ('2023020', 'Mehmet', 'Kara', 10);
-- (Geri kalan ogrenciler de ayni sekilde devam eder)


-- 5) Ogrenci Dersleri (ilk 40 ogrenciye 2'ser ders)
INSERT INTO ogrenci_dersleri (ogrenci_id, ders_id, yil, donem) VALUES
  (1, 1, 2024, 1),
  (1, 2, 2024, 1),
  (2, 2, 2024, 1),
  (2, 11, 2024, 1),
  (3, 1, 2024, 1),
  (3, 4, 2024, 1);
-- (Kalan kayıtlar yukarıdaki mantıkla devam etmeli)


-- 6) Opsiyonel: Not Girişi
UPDATE ogrenci_dersleri SET vize_notu = 70, final_notu = 80 WHERE ogrenci_id = 1 AND ders_id = 1;
UPDATE ogrenci_dersleri SET vize_notu = 60, final_notu = 55 WHERE ogrenci_id = 1 AND ders_id = 2;


-- 7) Kontrol Sorguları
SELECT * FROM bolumler;
SELECT * FROM ogretmenler;
SELECT * FROM dersler;
SELECT * FROM ogrenciler;
SELECT * FROM ogrenci_dersleri;








--4

-- Fonksiyon: Harf Notu Hesaplama
CREATE OR REPLACE FUNCTION fn_harf_notu_hesapla(vize NUMERIC, final NUMERIC)
RETURNS VARCHAR AS $$
DECLARE
  ortalama NUMERIC;
BEGIN
  ortalama := (vize * 0.4) + (final * 0.6);

  IF ortalama >= 90 THEN
    RETURN 'AA';
  ELSIF ortalama >= 85 THEN
    RETURN 'BA';
  ELSIF ortalama >= 80 THEN
    RETURN 'BB';
  ELSIF ortalama >= 75 THEN
    RETURN 'CB';
  ELSIF ortalama >= 70 THEN
    RETURN 'CC';
  ELSIF ortalama >= 60 THEN
    RETURN 'DC';
  ELSIF ortalama >= 50 THEN
    RETURN 'DD';
  ELSE
    RETURN 'FF';
  END IF;
END;
$$ LANGUAGE plpgsql;


-- Fonksiyon: Ders Geçme Durumu
CREATE OR REPLACE FUNCTION fn_ders_gecme_durumu(vize NUMERIC, final NUMERIC)
RETURNS VARCHAR AS $$
DECLARE
  ortalama NUMERIC;
BEGIN
  ortalama := (vize * 0.4) + (final * 0.6);

  IF ortalama >= 50 AND final >= 45 THEN
    RETURN 'Gecti';
  ELSE
    RETURN 'Kaldi';
  END IF;
END;
$$ LANGUAGE plpgsql;




-- 5 STORED PROCEDURELER

-- Öğrenciyi Derse Kaydetme
CREATE OR REPLACE PROCEDURE sp_ogrenci_derse_kayit(
    p_ogrenci_id INT,
    p_ders_id INT,
    p_yil INT,
    p_donem INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- Kontrol: Öğrenci zaten bu dersi aldı mı?
    IF EXISTS (
        SELECT 1
        FROM ogrenci_dersleri
        WHERE ogrenci_id = p_ogrenci_id
          AND ders_id = p_ders_id
          AND yil = p_yil
          AND donem = p_donem
    ) THEN
        RAISE NOTICE 'Ogrenci bu dersi zaten almis!';
        RETURN;
    END IF;

    -- Kayıt ekle
    INSERT INTO ogrenci_dersleri (ogrenci_id, ders_id, yil, donem)
    VALUES (p_ogrenci_id, p_ders_id, p_yil, p_donem);

    RAISE NOTICE 'Ogrenci derse kaydedildi!';
END;
$$;


--  Not Girişi
CREATE OR REPLACE PROCEDURE sp_not_girisi(
    p_kayit_id INT,
    p_vize NUMERIC,
    p_final NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- Not aralığını kontrol et
    IF p_vize < 0 OR p_vize > 100 OR p_final < 0 OR p_final > 100 THEN
        RAISE EXCEPTION 'Notlar 0 ile 100 arasinda olmalidir!';
    END IF;

    -- Güncelleme
    UPDATE ogrenci_dersleri
    SET vize_notu = p_vize,
        final_notu = p_final
    WHERE kayit_id = p_kayit_id;

    RAISE NOTICE 'Not girişi tamamlandi!';
END;
$$;


--  Test Örnekleri

-- Öğrenciyi derse kaydet
CALL sp_ogrenci_derse_kayit(1, 3, 2024, 1); -- Elif -> FZK101
CALL sp_ogrenci_derse_kayit(1, 3, 2024, 1); -- DÜZELTİLDİ: Daha önce almışsa sadece NOTICE verir, hata vermez

-- Not girişi
CALL sp_not_girisi(1, 80, 90); -- Kayit ID 1 için not gir
-- CALL sp_not_girisi(2, 120, 50); -- HATA: 120 geçersiz(denemek istersen uncomment yapabilirsin)



-- 6. ADIM: VIEW'LAR

--  Öğrenci Transkripti
-- Amaç: Öğrencinin aldığı tüm dersleri ve notlarını görmek
CREATE OR REPLACE VIEW view_transkript AS
SELECT
    o.ogrenci_no,
    o.ad || ' ' || o.soyad AS ogrenci_ad_soyad,
    d.ders_kodu,
    d.ders_adi,
    d.kredi,
    od.vize_notu,
    od.final_notu,
    od.yil,
    od.donem
FROM ogrenciler o
JOIN ogrenci_dersleri od ON o.ogrenci_id = od.ogrenci_id
JOIN dersler d ON od.ders_id = d.ders_id;


-- Kullanım örneği:
-- SELECT * FROM view_transkript WHERE ogrenci_no = '2023001';


-- Bölüm Ders Listesi
-- Amaç: Her bölümün derslerini ve ders veren öğretmenleri görmek
CREATE OR REPLACE VIEW view_bolum_ders_listesi AS
SELECT
    b.bolum_adi,
    d.ders_kodu,
    d.ders_adi,
    d.kredi,
    concat(o.ad, ' ', o.soyad) AS ogretmen_ad_soyad
FROM bolumler b
JOIN ogretmenler o ON b.bolum_id = o.bolum_id
JOIN dersler d ON o.ogretmen_id = d.ogretmen_id;


-- Kullanım örneği:
-- SELECT * FROM view_bolum_ders_listesi WHERE bolum_adi = 'Bilgisayar Muhendisligi';


-- 7. ADIM: TEST SORGULARI

--  Temel SELECT’ler
SELECT * FROM bolumler;
SELECT * FROM ogretmenler;
SELECT * FROM dersler;
SELECT * FROM ogrenciler;
SELECT * FROM ogrenci_dersleri;

--  JOIN Örnekleri
-- a) Öğrencilerin adını ve bölümünü göster
SELECT o.ad || ' ' || o.soyad AS ogrenci_ad_soyad,
       b.bolum_adi
FROM ogrenciler o
JOIN bolumler b ON o.bolum_id = b.bolum_id;

-- b) Öğrencinin aldığı dersler, kredi ve notları
SELECT o.ad || ' ' || o.soyad AS ogrenci_ad_soyad,
       d.ders_kodu,
       d.ders_adi,
       d.kredi,
       od.vize_notu,
       od.final_notu
FROM ogrenciler o
JOIN ogrenci_dersleri od ON o.ogrenci_id = od.ogrenci_id
JOIN dersler d ON od.ders_id = d.ders_id
WHERE o.ogrenci_no = '2023001';

--  GROUP BY Örnekleri
-- Her bölümdeki toplam öğrenci sayısı
SELECT b.bolum_adi, COUNT(*) AS toplam_ogrenci
FROM ogrenciler o
JOIN bolumler b ON o.bolum_id = b.bolum_id
GROUP BY b.bolum_adi
ORDER BY toplam_ogrenci DESC;

-- Her dersin not ortalaması (vize %40, final %60)
SELECT d.ders_adi,
       ROUND(AVG(od.vize_notu*0.4 + od.final_notu*0.6),2) AS ortalama
FROM ogrenci_dersleri od
JOIN dersler d ON od.ders_id = d.ders_id
GROUP BY d.ders_adi
ORDER BY ortalama DESC;

-- Fonksiyonları Test Et
-- Harf notu hesaplama fonksiyonu
SELECT fn_harf_notu_hesapla(70, 85);  -- Örnek: AA, BA vs

-- Ders geçme durumu fonksiyonu
SELECT fn_ders_gecme_durumu(60, 50); -- Örnek: 'Gecti' veya 'Kaldi'

--  Prosedürleri Test Et
-- Yeni öğrenci kaydı
CALL sp_ogrenci_derse_kayit(1, 3, 2024, 1); -- Eğer öğrenci zaten almışsa NOTICE verir
CALL sp_ogrenci_derse_kayit(2, 3, 2024, 1); -- Yeni kayıt ekler

-- Not girişi
CALL sp_not_girisi(1, 90, 95);

--  View’ları Test Et
-- Transkript
SELECT * FROM view_transkript WHERE ogrenci_no = '2023001';

-- Bölüm ders listesi
SELECT * FROM view_bolum_ders_listesi WHERE bolum_adi = 'Bilgisayar Muhendisligi';
