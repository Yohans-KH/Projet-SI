-- Toutes les ventes
SELECT *
FROM Ventes03

--Nombre de ventes dans chaques magasins
SELECT
    (SELECT COUNT(ID_Vente) FROM Ventes01) AS MAG_01,
    (SELECT COUNT(ID_Vente) FROM Ventes02) AS MAG_02,
    (SELECT COUNT(ID_Vente) FROM Ventes03) AS MAG_03,
    (SELECT COUNT(ID_Vente) FROM Ventes04) AS MAG_04,
    (SELECT COUNT(ID_Vente) FROM Ventes05) AS MAG_05

UNION ALL
-- Nombres de ventes de différents produits
SELECT
    (SELECT COUNT(DISTINCT Produit_ID) FROM Ventes01) AS MAG_01,
    (SELECT COUNT(DISTINCT Produit_ID) FROM Ventes02) AS MAG_02,
    (SELECT COUNT(DISTINCT Produit_ID) FROM Ventes03) AS MAG_03,
    (SELECT COUNT(DISTINCT Produit_ID) FROM Ventes04) AS MAG_04,
    (SELECT COUNT(DISTINCT Produit_ID) FROM Ventes05) AS MAG_05

UNION ALL
-- Montant des ventes par magasins
SELECT
    (SELECT SUM(Montant) FROM Ventes01) AS MAG_01,
    (SELECT SUM(Montant) FROM Ventes02) AS MAG_02,
    (SELECT SUM(Montant) FROM Ventes03) AS MAG_03,
    (SELECT SUM(Montant) FROM Ventes04) AS MAG_04,
    (SELECT SUM(Montant) FROM Ventes05) AS MAG_05

UNION ALL
-- Montant des ventes des boissons par magasins
SELECT
    (SELECT SUM(Montant) FROM Ventes02 WHERE Catégorie_de_produit = 'Boissons') AS MAG_02,
    (SELECT SUM(Montant) FROM Ventes02 WHERE Catégorie_de_produit = 'Boissons') AS MAG_02,
    (SELECT SUM(Montant) FROM Ventes03 WHERE Catégorie_de_produit = 'Boissons') AS MAG_03,
    (SELECT SUM(Montant) FROM Ventes04 WHERE Catégorie_de_produit = 'Boissons') AS MAG_04,
    (SELECT SUM(Montant) FROM Ventes05 WHERE Catégorie_de_produit = 'Boissons') AS MAG_05

UNION ALL
-- Quantité totale vendue supérieurs à 20€
SELECT
    (SELECT SUM(Quantité) FROM Ventes01 WHERE Montant > 20) AS MAG_01,
    (SELECT SUM(Quantité) FROM Ventes02 WHERE Montant > 20) AS MAG_02,
    (SELECT SUM(Quantité) FROM Ventes03 WHERE Montant > 20) AS MAG_03,
    (SELECT SUM(Quantité) FROM Ventes04 WHERE Montant > 20) AS MAG_04,
    (SELECT SUM(Quantité) FROM Ventes05 WHERE Montant > 20) AS MAG_05

UNION ALL
-- Quantité totale vendue inférieur à 5€
SELECT
    (SELECT SUM(Quantité) FROM Ventes01 WHERE Montant < 5) AS MAG_01,
    (SELECT SUM(Quantité) FROM Ventes02 WHERE Montant < 5) AS MAG_02,
    (SELECT SUM(Quantité) FROM Ventes03 WHERE Montant < 5) AS MAG_03,
    (SELECT SUM(Quantité) FROM Ventes04 WHERE Montant < 5) AS MAG_04,
    (SELECT SUM(Quantité) FROM Ventes05 WHERE Montant < 5) AS MAG_05);


SELECT [Catégorie_de_produit], SUM(Montant) AS Chiffre_Affaires
FROM Ventes01
GROUP BY [Catégorie_de_produit]
ORDER BY Chiffre_Affaires DESC;


-- CA total par mois 
SELECT 
    FORMAT(Date_Vente, 'yyyy-MM') AS Mois,
    FORMAT(CAST(SUM(Montant) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS CA_Total
FROM (
    SELECT Date_Vente, Montant FROM Ventes01 WHERE Date_Vente IS NOT NULL
    UNION ALL
    SELECT Date_Vente, Montant FROM Ventes02 WHERE Date_Vente IS NOT NULL
    UNION ALL
    SELECT Date_Vente, Montant FROM Ventes03 WHERE Date_Vente IS NOT NULL
    UNION ALL
    SELECT Date_Vente, Montant FROM Ventes04 WHERE Date_Vente IS NOT NULL
    UNION ALL
    SELECT Date_Vente, Montant FROM Ventes05 WHERE Date_Vente IS NOT NULL
) AS ToutesVentes
GROUP BY FORMAT(Date_Vente, 'yyyy-MM')
ORDER BY Mois;


-- Chiffre d’affaires par catégorie de produit (tous magasins)
SELECT [Catégorie_de_produit], 
    FORMAT(CAST(SUM(Montant) AS DECIMAL(10,0)), 'N0', 'fr-FR')  AS CA
FROM (
    SELECT [Catégorie_de_produit], Montant FROM Ventes01
    UNION ALL
    SELECT [Catégorie_de_produit], Montant FROM Ventes02
    UNION ALL
    SELECT [Catégorie_de_produit], Montant FROM Ventes03
    UNION ALL
    SELECT [Catégorie_de_produit], Montant FROM Ventes04
    UNION ALL
    SELECT [Catégorie_de_produit], Montant FROM Ventes05
) AS ToutesVentes
GROUP BY [Catégorie_de_produit]
ORDER BY CA DESC;

--Top 10 des produits vendus en unités
SELECT TOP 10 Catégorie_de_produit, SUM(Quantité) AS Total_Vendu
FROM (
    SELECT Catégorie_de_produit, Quantité FROM Ventes01
    UNION ALL
    SELECT Catégorie_de_produit, Quantité FROM Ventes02
    UNION ALL
    SELECT Catégorie_de_produit, Quantité FROM Ventes03
    UNION ALL
    SELECT Catégorie_de_produit, Quantité FROM Ventes04
    UNION ALL
    SELECT Catégorie_de_produit, Quantité FROM Ventes05
) AS ToutesVentes
GROUP BY Catégorie_de_produit
ORDER BY Total_Vendu DESC;

--Top 10 des produits vendus en €
SELECT TOP 10 
    Catégorie_de_produit,
    FORMAT(CAST(SUM(Montant) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS Total_Vendu
FROM (
    SELECT Catégorie_de_produit, Montant FROM Ventes01
    UNION ALL
    SELECT Catégorie_de_produit, Montant FROM Ventes02
    UNION ALL
    SELECT Catégorie_de_produit, Montant FROM Ventes03
    UNION ALL
    SELECT Catégorie_de_produit, Montant FROM Ventes04
    UNION ALL
    SELECT Catégorie_de_produit, Montant FROM Ventes05
) AS ToutesVentes
GROUP BY Catégorie_de_produit
ORDER BY Total_Vendu DESC;


-- (
--Table virtuelle avec toutes les ventes
CREATE VIEW ToutesVentes AS 
SELECT * FROM Ventes01
UNION ALL
SELECT * FROM Ventes02
UNION ALL
SELECT * FROM Ventes03
UNION ALL
SELECT * FROM Ventes04
UNION ALL
SELECT * FROM Ventes05;
GO

-- CA total
SELECT SUM(Montant) FROM ToutesVentes;

-- Nombre de ventes des 5 magasins
SELECT COUNT(*) FROM ToutesVentes;

-- Quantité vendu de chaque produit 
SELECT Produit_ID, SUM(Quantité)
FROM ToutesVentes
GROUP BY Produit_ID;

-- CA total par mois 
SELECT 
    FORMAT(Date_Vente, 'yyyy-MM') AS Mois,
    FORMAT(CAST(SUM(Montant) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS CA_Total
FROM (
    SELECT Date_Vente, Montant FROM Ventes01 WHERE Date_Vente IS NOT NULL
    UNION ALL
    SELECT Date_Vente, Montant FROM Ventes02 WHERE Date_Vente IS NOT NULL
    UNION ALL
    SELECT Date_Vente, Montant FROM Ventes03 WHERE Date_Vente IS NOT NULL
    UNION ALL
    SELECT Date_Vente, Montant FROM Ventes04 WHERE Date_Vente IS NOT NULL
    UNION ALL
    SELECT Date_Vente, Montant FROM Ventes05 WHERE Date_Vente IS NOT NULL
) AS ToutesVentes
GROUP BY FORMAT(Date_Vente, 'yyyy-MM')
ORDER BY Mois;
-- )

-- Panier moyer
SELECT 'MAG_01' AS Magasin, AVG(Montant) AS Panier_Moyen FROM Ventes01
UNION ALL
SELECT 'MAG_02', AVG(Montant) FROM Ventes02
UNION ALL
SELECT 'MAG_03', AVG(Montant) FROM Ventes03
UNION ALL
SELECT 'MAG_04', AVG(Montant) FROM Ventes04
UNION ALL
SELECT 'MAG_05', AVG(Montant) FROM Ventes05;



-- Masse Salariale : 

-- Nombre de salariés par magasin
SELECT Magasin_Principal, COUNT(ID_Salarie) AS Nb_Salaries
FROM Salariés
GROUP BY Magasin_Principal;

-- Masse salariale totale
SELECT 
    FORMAT(CAST(SUM(Salaire) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS Masse_Salariale
FROM [Charges Salaires 2025];

-- Salaire moyen
SELECT 
    FORMAT(CAST(AVG(Salaire) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS Salaire_Moyen
FROM [Charges Salaires 2025];

-- Nombre de salariés et masse salariale
SELECT 
    COUNT(ID_Salarie) AS Nb_Salaries,
    FORMAT(CAST(SUM(Salaire) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS Masse_Salariale
FROM [Charges Salaires 2025];

-- Salaire minimum et maximum
SELECT 
    FORMAT(CAST(MIN(Salaire) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS Salaire_Min,
    FORMAT(CAST(MAX(Salaire) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS Salaire_Max
FROM [Charges Salaires 2025];


    -- Avec jointure : 
-- Masse salariale par magasin
SELECT 
    s.Magasin_Principal,
    FORMAT(CAST(SUM(c.Salaire) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS Masse_Salariale
FROM [Charges Salaires 2025] c
INNER JOIN Salariés s
    ON c.ID_Salarie = s.ID_Salarie
GROUP BY s.Magasin_Principal
ORDER BY SUM(c.Salaire) DESC;

-- Masse salariale par poste
SELECT 
    s.Poste,
    FORMAT(CAST(SUM(c.Salaire) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS Masse_Salariale
FROM [Charges Salaires 2025] c
INNER JOIN Salariés s
    ON c.ID_Salarie = s.ID_Salarie
GROUP BY s.Poste
ORDER BY SUM(c.Salaire) DESC;

-- Masse salariale par poste et par magasin
SELECT 
    s.Magasin_Principal,
    s.Poste,
    FORMAT(CAST(SUM(c.Salaire) AS DECIMAL(10,0)), 'N0', 'fr-FR') AS Masse_Salariale
FROM [Charges Salaires 2025] c
INNER JOIN Salariés s
    ON c.ID_Salarie = s.ID_Salarie
GROUP BY s.Magasin_Principal, s.Poste
ORDER BY s.Magasin_Principal, SUM(c.Salaire) DESC;

-- vue globale : masse salariale par poste et par magasin 
SELECT 
    Poste,
    FORMAT(CAST([MAG_01] AS DECIMAL(10,0)), 'N0', 'fr-FR') AS MAG_01,
    FORMAT(CAST([MAG_02] AS DECIMAL(10,0)), 'N0', 'fr-FR') AS MAG_02,
    FORMAT(CAST([MAG_03] AS DECIMAL(10,0)), 'N0', 'fr-FR') AS MAG_03,
    FORMAT(CAST([MAG_04] AS DECIMAL(10,0)), 'N0', 'fr-FR') AS MAG_04,
    FORMAT(CAST([MAG_05] AS DECIMAL(10,0)), 'N0', 'fr-FR') AS MAG_05
FROM (
    SELECT s.Poste, s.Magasin_Principal, c.Salaire
    FROM [Charges Salaires 2025] c
    INNER JOIN Salariés s
        ON c.ID_Salarie = s.ID_Salarie)
    AS SourceTable
PIVOT (SUM(Salaire)
    FOR Magasin_Principal IN ([MAG_01], [MAG_02], [MAG_03], [MAG_04], [MAG_05])
) AS PivotTable
ORDER BY Poste;


-- Fournisseur
-- Nombre de fournisseurs par catégorie
SELECT Catégorie, COUNT(ID_Fournisseur) AS Nb_Fournisseurs
FROM Fournisseur
GROUP BY Catégorie
ORDER BY Nb_Fournisseurs DESC;

-- Délai moyen de livraison par catégorie
SELECT [Catégorie_de_produit], AVG([Délai_de_livraison]) AS Delai_Moyen
FROM Produit
GROUP BY [Catégorie_de_produit]
ORDER BY Delai_Moyen DESC;
