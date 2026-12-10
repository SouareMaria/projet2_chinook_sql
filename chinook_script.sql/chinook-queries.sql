/* Projet 5 : Automatiser les rapports de ventes avec SQL*/

-- Problématique métier 
-- Une entreprise souhaite produire un rapport détaillant les ventes totales par produit pour le dernier trimestre

-- Objectif
-- Utiliser SQL pour extraire, filtrer et agréger les données nécessaires.

/* Compétences à acquérir
Requêtes SQL de base : SELECT, WHERE, GROUP BY, HAVING.
Calculs d’agrégats : SOMME, MOYENNE pour des KPI.
Automatisation des rapports avec des vues SQL. */

/* Base de données */

/*Chinook Database*/

/*Exercices SQL avec la base de données Chinook*/

/*Exercices SQL*/
/*Requêtes de base*/

/*1) Clients non américains : Fournissez une requête affichant les
Clients (leurs noms complets, ID client et pays) qui ne sont pas aux
États-Unis.*/

SELECT 
    customer.customer_id, 
    customer.first_name, 
    customer.last_name, 
    customer.country
FROM customer
WHERE country NOT IN ('USA');

/*2. Clients brésiliens : Fournissez une requête affichant uniquement
les Clients provenant du Brésil.*/

SELECT *
FROM customer
WHERE country = 'Brazil';

/*3. Factures des clients brésiliens : Fournissez une requête affichant
les factures des clients qui sont du Brésil.
-- Le tableau résultant doit inclure le nom complet du client, l'ID de la
facture, la date de la facture et le pays de facturation. */

SELECT 
    customer.first_name || ' ' ||
    customer.last_name AS Customer_Full_Name,
    invoice.invoice_id,
    invoice.invoice_date,
    invoice.billing_country
FROM invoice
JOIN customer on invoice.customer_id = customer.customer_id
WHERE customer.country = 'Brazil';

/*4. Agents de vente : Fournissez une requête affichant uniquement
les employés qui sont des Agents de Vente*/

SELECT *
FROM employee
WHERE employee.title = 'Sales Support Agent';

-- Agrégations et relations

/*5. Pays uniques dans les factures : Fournissez une requête affichant
une liste unique des pays de facturation présents dans la table Invoice */

SELECT DISTINCT invoice.billing_country
FROM invoice; 

/*6. Factures par agent de vente : Fournissez une requête affichant les
factures associées à chaque agent de vente.
Le tableau résultant doit inclure le nom complet de l'agent de
vente.*/

SELECT 
    invoice.invoice_id,
    invoice.invoice_date, 
    employee.first_name || ' ' || employee.last_name AS Agent_Full_Name
FROM invoice
JOIN customer on invoice.customer_id = customer.customer_id
JOIN employee on customer.support_rep_id = employee.employee_id
WHERE employee.title = 'Sales Support Agent';

/*7. Détails des factures : Fournissez une requête affichant le total de
chaque facture, le nom du client, le pays et le nom de l'agent de vente.*/

SELECT 
    invoice_id, invoice.total,
    customer.first_name || ' ' || customer.last_name AS Customer_Full_Name,
    customer.country,
    employee.first_name || ' ' || employee.last_name AS Agent_Full_Name
FROM invoice
JOIN customer on invoice.customer_id = customer.customer_id
JOIN employee on customer.support_rep_id = employee.employee_id
WHERE employee.title = 'Sales Support Agent'
ORDER BY invoice.total DESC;

/*Analyse par année et lignes de facture*/

/*8. Ventes par année : Combien de factures y a-t-il eu en 2021 et
2022 ? Quels sont les montants totaux des ventes pour chacune de
ces années ?*/

SELECT 
	EXTRACT (YEAR FROM invoice_date) AS invoice_year,
	COUNT(invoice_id) AS Total_invoices,
	SUM(invoice.total) AS Total_Sales
FROM invoice
WHERE EXTRACT (YEAR FROM invoice_date) IN (2021,2022)
GROUP BY  EXTRACT (YEAR FROM invoice_date)
ORDER BY invoice_year;

/*9. Articles pour une facture donnée : Fournissez une requête
comptant le nombre d'articles (line items) pour l'ID de facture 37.
*/

SELECT invoice_id,
	COUNT(*) AS Total_items
FROM invoice_line
WHERE invoice_id = 37
GROUP BY invoice_id;

 /*10. Articles par facture : Fournissez une requête comptant le nombre
d'articles (line items) pour chaque facture.
*/

SELECT invoice_id, 
	COUNT(*) AS Total_line_items
FROM invoice_line
GROUP BY invoice_id;

-- Détails des morceaux

/*11. Nom des morceaux : Fournissez une requête incluant le nom du
morceau pour chaque ligne de facture.*/

SELECT invoice_line.invoice_line_id, 
	track.name AS Track_Name
FROM invoice_line
JOIN track ON invoice_line.track_id = track.track_id;

/*12. Morceaux et artistes : Fournissez une requête incluant le nom du
morceau acheté ET le nom de l'artiste pour chaque ligne de facture.*/

SELECT invoice_line.invoice_line_id, 
	track.name AS Track_Name, 
	artist.name AS Artist_Name
FROM invoice_line
JOIN track ON invoice_line.track_id = track.track_id
JOIN album ON track.album_id = album.album_id
JOIN artist ON album.artist_id = artist.artist_id;

-- Comptages et regroupements

/*13. Nombre de factures par pays : Fournissez une requête affichant
le nombre de factures par pays.*/

SELECT invoice.billing_country AS Billing_country, 
	COUNT(*) AS Nb_invoice_country
FROM invoice
GROUP BY Billing_country
ORDER BY Nb_invoice_country DESC ; 

/*14. Nombre de morceaux par playlist : Fournissez une requête
affichant le nombre total de morceaux dans chaque playlist.

Le nom de la playlist doit être inclus dans le tableau résultant.*/

SELECT 
    playlist.playlist_id,
	playlist.name AS Playlist_Name,
	COUNT(playlist_track.track_id) AS NB_Track_playlist
FROM playlist
LEFT JOIN playlist_track ON playlist.playlist_id = playlist_track.playlist_id
GROUP BY playlist.playlist_id, Playlist_Name
ORDER BY  NB_Track_playlist DESC ;


/* 15. Liste des morceaux : Fournissez une requête affichant tous les
morceaux (Tracks), mais sans afficher les IDs.
Le tableau résultant doit inclure le nom de l'album, le type de média
et le genre. */ 

SELECT 
	track.name AS Track_Name, 
	album.title AS Album_Name, 
	media_type.name AS Media_type_Name, 
	genre.name AS Genre_Name
FROM track
JOIN album ON track.album_id = album.album_id
JOIN media_type ON track.media_type_id = media_type.media_type_id
JOIN genre ON track.genre_id = genre.genre_id;

-- Analyse des ventes

/* 16. Factures et articles : Fournissez une requête affichant toutes les
factures, avec le nombre d'articles par facture. */

SELECT invoice.*,
	COUNT(invoice_line.invoice_line_id) AS Nb_Lignes,
	SUM(invoice_line.quantity) AS Total_Nb_Articles
FROM invoice
LEFT JOIN invoice_line ON invoice.invoice_id = invoice_line.invoice_id
GROUP BY invoice.invoice_id
ORDER BY invoice.invoice_id;

/*17. Ventes par agent de vente : Fournissez une requête affichant les
ventes totales réalisées par chaque agent de vente.*/

SELECT 
	employee.employee_id, 
	employee.first_name || ' ' || employee.last_name AS Agent_Full_Name,
	employee.title,
	ROUND(SUM(invoice.total), 2) AS Total_Invoice_Agent
FROM invoice
JOIN  customer ON invoice.customer_id= customer.customer_id
JOIN  employee ON customer.support_rep_id = employee.employee_id
GROUP BY employee.employee_id, employee.title, Agent_Full_Name
ORDER BY  Total_Invoice_Agent DESC;



/*18. Meilleur agent de 2021 : Quel agent de vente a réalisé le plus de
ventes en 2021 ?*/

SELECT 
	employee.first_name || ' ' || employee.last_name AS Agent_Full_name,
	ROUND(SUM(invoice.total), 2) AS Total_Ventes_Agent
FROM employee 
JOIN customer ON employee.employee_id = customer.support_rep_id
JOIN invoice ON customer.customer_id = invoice.customer_id
WHERE EXTRACT (YEAR FROM invoice.invoice_date) = 2021
GROUP BY employee.employee_id
ORDER BY Total_Ventes_Agent DESC
LIMIT 1;

/* 19. Meilleur agent de 2022 : Quel agent de vente a réalisé le plus de
ventes en 2022 ?*/

SELECT employee.employee_id,
	employee.first_name || ' ' || employee.last_name AS Agent_Full_Name,
	ROUND(SUM(invoice.total), 2) AS Total_Ventes_Agent
FROM employee
JOIN customer ON  employee.employee_id = customer.support_rep_id 
JOIN invoice ON customer.customer_id = invoice.customer_id
WHERE EXTRACT(YEAR FROM invoice.invoice_date) = 2022
GROUP BY employee.employee_id
ORDER BY Total_Ventes_Agent DESC
LIMIT 1;

/*20. Meilleur agent global : Quel agent de vente a réalisé le plus de
ventes en tout ?*/

SELECT employee.employee_id,
	employee.first_name || ' ' || employee.last_name AS Agent_Full_Name,
	COUNT(DISTINCT customer.customer_id) AS Total_customers,
	COUNT(invoice.invoice_id) AS Total_invoices,
	ROUND(SUM(invoice.total), 2) AS Total_Ventes_Agent
FROM employee
JOIN customer ON  employee.employee_id = customer.support_rep_id 
JOIN invoice ON customer.customer_id = invoice.customer_id
GROUP BY employee.employee_id, Agent_Full_Name
ORDER BY Total_Ventes_Agent DESC
LIMIT 1;

-- Analyse des clients et des pays

/*21. Clients par agent de vente : Fournissez une requête affichant le
nombre de clients attribués à chaque agent de vente.*/

SELECT employee.first_name || ' ' || employee.last_name AS Agen_Full_Name,
	COUNT(customer.customer_id) AS Nb_Customer
FROM employee
LEFT JOIN customer ON employee.employee_id = customer.support_rep_id
WHERE employee.title = 'Sales Support Agent'
GROUP BY employee.employee_id
ORDER BY Nb_Customer DESC ;

/*22. Ventes totales par pays : Fournissez une requête affichant les
ventes totales par pays.
Quel pays a dépensé le plus ?*/

SELECT
	billing_country AS Country,
	    COUNT(invoice_id) AS total_invoices,
	ROUND(SUM(invoice.total),2) AS Total_Ventes_Country
FROM invoice
GROUP BY billing_country
ORDER BY Total_Ventes_Country DESC;

/*le pays qui a dépensé le plus est USA*/

-- Analyse des morceaux et des artistes

/*23. Morceau le plus acheté en 2025 : Fournissez une requête
affichant le morceau le plus acheté en 2025.*/

SELECT track.track_id,
	track.name AS Track_Name,
	SUM(invoice_line.quantity) AS Total_TrackYear25
FROM track
JOIN invoice_line ON track.track_id = invoice_line.track_id
JOIN invoice ON invoice_line.invoice_id = invoice.invoice_id
WHERE EXTRACT (YEAR FROM invoice.invoice_date) = 2025
GROUP BY track.track_id, Track_Name
ORDER BY Total_TrackYear25 DESC;

/*24. Top 5 des morceaux les plus achetés : Fournissez une requête
affichant les 5 morceaux les plus achetés en tout.*/

SELECT track.track_id, track.name AS Track_Name,
	SUM(invoice_line.quantity)  AS Total_TrackTop5
FROM track
JOIN invoice_line ON track.track_id = invoice_line.track_id
GROUP BY track.track_id, Track_Name
ORDER BY Total_TrackTop5 DESC
LIMIT 5;

/*25. Top 3 des artistes les plus vendus : Fournissez une requête
affichant les 3 artistes les plus vendus.*/

SELECT artist.artist_id, 
	artist.name AS Artist_Name,
	SUM(invoice_line.quantity) AS Total_Tracks_SoldTop3,
	ROUND(SUM(invoice_line.unit_price * invoice_line.quantity), 2) AS Total_Artist_Sales
FROM artist
JOIN album ON artist.artist_id = album.artist_id
JOIN track ON album.album_id = track.album_id
JOIN invoice_line ON track.track_id = invoice_line.track_id
GROUP BY artist.artist_id, artist.name
ORDER BY Total_Tracks_SoldTop3 DESC 
LIMIT 3;

/*26. Type de média le plus acheté : Fournissez une requête affichant
le type de média le plus acheté. */

SELECT media_type.media_type_id, media_type.name AS Media_Type_Name,
	SUM(invoice_line.quantity) AS Total_Media_Type
FROM media_type
JOIN track ON media_type.media_type_id = track.media_type_id
JOIN invoice_line ON track.track_id = invoice_line.track_id
GROUP BY media_type.media_type_id, Media_Type_Name
ORDER BY Total_Media_Type DESC
LIMIT 1;
----
/*CRÉATION DE VUES SQL POUR L'AUTOMATISATION DU REPORTING (POWER BI)*/
/* 1. Vue : Évolution annuelle des ventes*/

CREATE OR REPLACE VIEW vw_ventes_par_annee AS
SELECT 
	EXTRACT (YEAR FROM invoice_date) AS invoice_year,
	COUNT(invoice_id) AS Total_invoices,
	SUM(invoice.total) AS Total_Sales
FROM invoice
WHERE EXTRACT (YEAR FROM invoice_date) IN (2021,2022)
GROUP BY  EXTRACT (YEAR FROM invoice_date)
ORDER BY invoice_year;


/* 2. Vue : chiffre d'affaires total par pays*/
CREATE OR REPLACE VIEW vw_ventes_par_pays AS
SELECT
	billing_country AS Country,
	    COUNT(invoice_id) AS total_invoices,
	ROUND(SUM(invoice.total),2) AS Total_Ventes_Country
FROM invoice
GROUP BY billing_country
ORDER BY Total_Ventes_Country DESC;

/* 3. Vue: Performance commerciale par agent de vente */
CREATE OR REPLACE VIEW vw_performance_agents AS
SELECT employee.employee_id,
	employee.first_name || ' ' || employee.last_name AS Agent_Full_Name,
	COUNT(DISTINCT customer.customer_id) AS Total_customers,
	COUNT(invoice.invoice_id) AS Total_invoices,
	ROUND(SUM(invoice.total), 2) AS Total_Ventes_Agent
FROM employee
JOIN customer ON  employee.employee_id = customer.support_rep_id 
JOIN invoice ON customer.customer_id = invoice.customer_id
GROUP BY employee.employee_id, Agent_Full_Name
ORDER BY Total_Ventes_Agent DESC;

/* 4. Vue: Classement des artistes les plus vendus*/
CREATE OR REPLACE VIEW vw_top_artistes AS
SELECT artist.artist_id, 
	artist.name AS Artist_Name,
	SUM(invoice_line.quantity) AS Total_Tracks_SoldTop3,
	ROUND(SUM(invoice_line.unit_price * invoice_line.quantity), 2) AS Total_Artist_Sales
FROM artist
JOIN album ON artist.artist_id = album.artist_id
JOIN track ON album.album_id = track.album_id
JOIN invoice_line ON track.track_id = invoice_line.track_id
GROUP BY artist.artist_id, artist.name
ORDER BY Total_Tracks_SoldTop3 DESC 
LIMIT 3;
/* Exemple d'utilisation pour interroger directement le rapport à jour : SELECT * FROM vw_par_ventes_pays;*/
