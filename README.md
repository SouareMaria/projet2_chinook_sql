# Analyse Commerciale & Performance des Ventes — Base de Données Chinook (SQL)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=flat&logo=postgresql&logoColor=white)
![Statut](https://img.shields.io/badge/Statut-Terminé-008000?style=flat&logo=Terminé&logoColor=green)
![Domaine](https://img.shields.io/badge/Domaine-DataAnalysis&BusinessIntelligence-FFA500?style=flat&logo=Terminé&logoColor=orange)


##  Contexte du projet
Ce projet consiste en une analyse exploratoire et commerciale complète de **Chinook**, une base de données relationnelle représentant une boutique de musique numérique (similaire à iTunes). 

L'objectif est de répondre à **26 problématiques métier** couvrant l'ensemble du périmètre de l'entreprise : comportement des clients, performance des équipes commerciales, rentabilité géographique et popularité du catalogue musical.

---

## Automatisation des Rapports (Vues SQL)
Afin de standardiser et d'automatiser l'extraction des indicateurs clés de performance sans avoir à réécrire les requêtes complexes, les analyses principales ont été encapsulées sous forme de **vues SQL réutilisables** (`CREATE OR REPLACE VIEW`) :
*  `vw_ventes_par_annee` : Suivi de l'évolution annuelle du chiffre d'affaires.
*  `vw_ventes_par_pays`: Répartition géographique des ventes.
*   `vw_performance_agents`: Bilan commercial par agent de vente.
*    `vw_top_artistes`: Classement des artistes les plus vendus.

![Aperçu des rêquetes SQL](schema/sql_chinook_CA.PNG)

##  Architecture des données
La base **Chinook** s'articule autour de **11 tables relationnelles** interconnectées :
* **Ventes & Facturation** : `invoice`, `invoice_line`
* **Clients & Équipe commerciale** : `customer`, `employee`
* **Catalogue musical** : `track`, `album`, `artist`, `genre`, `media_type`, `playlist`, `playlist_track`

---

##  Compétences SQL mobilisées
* **Jointures complexes** : `INNER JOIN` et `LEFT JOIN` sur plusieurs niveaux (jusqu'à 4 tables reliées simultanément).
* **Agrégations & Regroupements** : `SUM()`, `COUNT()`, `ROUND()`, `GROUP BY` et gestion de la granularité.
* **Analyse temporelle** : Extraction et filtrage par année (`EXTRACT(YEAR FROM ...)`).
* **Filtrage & Tri avancé** : `WHERE`, `DISTINCT`, `IN`, `NOT IN`, `ORDER BY`, `LIMIT`.

---

##  Insights clés & Résultats Business

### 1. Performance Géographique (Questions 13 & 22)
* **Marché dominant** : Les **États-Unis** arrivent largement en tête avec **91 factures** et **523,06 $** de chiffre d'affaires (soit environ **22 %** des ventes globales), suivis par le **Canada** (56 factures / **303,96 $**) et la **France** (35 factures / **195,10 $**).
* **Enseignement** : L'Amérique du Nord et l'Europe de l'Ouest concentrent la majorité des revenus de la plateforme.

### 2. Performance de l'Équipe Commerciale (Questions 17, 18, 19, 20 & 21)
* **Meilleure agente globale** : **Jane Peacock** réalise le plus gros chiffre d'affaires total avec **833,04 $** (pour 21 clients attribués), devant **Margaret Park** (**775,40 $** pour 20 clients) et **Steve Johnson** (**720,16 $** pour 18 clients).
* **Dynamique annuelle** : Bien que Steve Johnson ait réalisé le meilleur démarrage la 1re année (**164,34 $**), Jane Peacock prend la tête dès la 2e année (**221,92 $**) et maintient son avance sur la durée.

### 3. Analyse du Catalogue & Formats (Questions 25 & 26)
* **Top 3 des artistes les plus vendus** : **Iron Maiden** domine les ventes (140 morceaux vendus), suivi de **U2** (107 ventes) et **Metallica** (91 ventes). Le genre Rock/Metal porte une part majeure de l'activité.
* **Format privilégié** : Le format **MPEG audio file** représente l'écrasante majorité des achats avec **1 976 unités vendues sur 2 240** (soit **88,2 %** des ventes), très loin devant les fichiers vidéo.

---

##  Recommandations Stratégiques
1. **Marketing & Acquisition** : Concentrer les budgets publicitaires sur les marchés les plus rentables (États-Unis, Canada, France, Brésil, Allemagne) et proposer des offres de fidélisation ciblées.
2. **Partage des bonnes pratiques commerciales** : Analyser le suivi client de **Jane Peacock** (panier moyen le plus élevé par client) afin de partager ses méthodes avec le reste de l'équipe de support commercial.
3. **Mise en avant catalogue** : Créer des playlists éditoriales autour des artistes locomotives (Rock / Metal) et optimiser l'offre audio numérique plutôt que les contenus vidéo peu demandés.

---

##  Extrait de requête SQL (Top 3 des artistes)

```sql
SELECT 
    artist.artist_id,
    artist.name AS Artist_Name,
    SUM(invoice_line.quantity) AS Total_Tracks_Sold,
    ROUND(SUM(invoice_line.unit_price * invoice_line.quantity), 2) AS Total_Artist_Sales
FROM artist
JOIN album ON artist.artist_id = album.artist_id
JOIN track ON album.album_id = track.album_id
JOIN invoice_line ON track.track_id = invoice_line.track_id
GROUP BY artist.artist_id, artist.name
ORDER BY Total_Tracks_Sold DESC
LIMIT 3;
```

---

##  Structure du dépôt
* `chinook_analysis.sql` : Script SQL complet contenant les 26 requêtes commentées et organisées par thème.
* `README.md` : Documentation du projet, méthodologie et synthèse des résultats business.

---

##  Auteur
**[SOUARÉ Maiame]**  
*Data Analyst Junior | SQL • Python • Power BI / Tableau / EXCEL/*  
🔗 [Mon profil LinkedIn](https://www.linkedin.com/in/mariame-souare/)
🔗 [Mon portfolio](https://souaremaria.github.io/)
