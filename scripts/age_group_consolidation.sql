SELECT 'Tyoikaiset' as Kohortti, avg(KHI), avg(YKHI), Aika
FROM inflaatio
WHERE Ikaluokka IN ('17 - 24', '25 - 34', '35 - 44', '45 - 54', '55 - 64') AND Kategoria = '0 Kokonaisindeksi'
GROUP BY Aika

UNION ALL

SELECT 'Elakelaiset' as Kohortti, avg(KHI), avg(YKHI), Aika
FROM inflaatio
WHERE Ikaluokka IN ('65 - 74', '75 - 84', '85 -') AND Kategoria = '0 Kokonaisindeksi'
GROUP BY Aika

UNION ALL

SELECT 'Yhteensa' as Kohortti, avg(KHI), avg(YKHI), Aika
FROM inflaatio
WHERE Ikaluokka = 'Yhteensa' AND Kategoria = '0 Kokonaisindeksi'
GROUP BY Aika

ORDER BY Aika;