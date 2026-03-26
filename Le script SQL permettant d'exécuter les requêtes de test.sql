USE tifosi;

-- ============================================
-- REQUÊTE 1
-- But : Afficher la liste des noms des focaccias
--       par ordre alphabétique croissant
-- ============================================
-- Résultat attendu : 8 focaccias triées de A à Z
--   Américaine, Emmentalaccia, Gorgonzollaccia,
--   Hawaienne, Mozaccia, Paysanne, Raclaccia, Tradizione
-- ============================================

SELECT nom
FROM foccacia
ORDER BY nom ASC;
-- ============================================
-- Résultat obtenu : 8 focaccias triées de A à Z
--   Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne,
--   Mozaccia, Paysanne, Raclaccia, Tradizione
-- ============================================
-- Écart constaté : Aucun écart, résultat conforme.

-- ============================================
-- REQUÊTE 2
-- But : Afficher le nombre total d'ingrédients
-- ============================================
-- Résultat attendu : 1 ligne → 25
-- ============================================

SELECT COUNT(*) AS nombre_total_ingredients
FROM ingredient;

-- Résultat obtenu : 1 ligne → 25
-- ============================================
-- Écart constaté : Aucun écart, résultat conforme.

-- ============================================
-- REQUÊTE 3
-- But : Afficher le prix moyen des focaccias
-- ============================================
-- Résultat attendu : 1 ligne → 10.38
--   (9.80 + 10.80 + 8.90 + 9.80 + 8.90 + 11.20 + 10.80 + 12.80) / 8
-- ============================================

SELECT ROUND(AVG(prix), 2) AS prix_moyen_focaccia
FROM foccacia;

-- Résultat obtenu : 1 ligne → 10.38
-- ============================================
-- Écart constaté : Aucun écart, résultat conforme.

-- ============================================
-- REQUÊTE 4
-- But : Afficher la liste des boissons avec leur 
--       marque, triée par nom de boisson
-- ============================================
-- Résultat attendu : 12 lignes triées de A à Z
--   Capri-sun (Coca-cola), Coca-cola original (Coca-cola),
--   Coca-cola zéro (Coca-cola), Eau de source (Cristalline),
--   Fanta citron (Coca-cola), Fanta orange (Coca-cola),
--   Lipton Peach (Pepsico), Lipton zéro citron (Pepsico),
--   Monster energy ultra blue (Monster),
--   Monster energy ultra gold (Monster),
--   Pepsi (Pepsico), Pepsi Max Zéro (Pepsico)
-- ============================================

SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
INNER JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom ASC;

-- Résultat obtenu : 12 lignes triées de A à Z
--   Capri-sun (Coca-cola), Coca-cola original (Coca-cola),
--   Coca-cola zéro (Coca-cola), Eau de source (Cristalline),
--   Fanta citron (Coca-cola), Fanta orange (Coca-cola),
--   Lipton Peach (Pepsico), Lipton zéro citron (Pepsico),
--   Monster energy ultra blue (Monster),
--   Monster energy ultra gold (Monster),
--   Pepsi (Pepsico), Pepsi Max Zéro (Pepsico)
-- ============================================
-- Écart constaté : Aucun écart, résultat conforme.

-- ============================================
-- REQUÊTE 5
-- But : Afficher la liste des ingrédients 
--       pour une Raclaccia
-- ============================================
-- Résultat attendu : 7 ingrédients
--   Ail (2g), Base Tomate (200g), Champignon (40g),
--   Cresson (20g), Parmesan (50g), Poivre (1g), Raclette (50g)
-- ============================================

SELECT i.nom AS ingredient, c.quantite AS quantite_grammes
FROM foccacia f
INNER JOIN comprend c ON f.id_foccacia = c.id_foccacia
INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom ASC;

-- Résultat obtenu : 7 ingrédients
--   Ail (2g), Base Tomate (200g), Champignon (40g),
--   Cresson (20g), Parmesan (50g), Poivre (1g), Raclette (50g)
-- ============================================
-- Écart constaté : Aucun écart, résultat conforme.

-- ============================================
-- REQUÊTE 6
-- But : Afficher le nom et le nombre d'ingrédients
--       pour chaque focaccia
-- ============================================
-- Résultat attendu : 8 lignes
--   Américaine (8), Emmentalaccia (7), Gorgonzollaccia (8),
--   Hawaienne (9), Mozaccia (10), Paysanne (12),
--   Raclaccia (7), Tradizione (9)
-- ============================================

SELECT f.nom AS focaccia, COUNT(*) AS nombre_ingredients
FROM foccacia f
INNER JOIN comprend c ON f.id_foccacia = c.id_foccacia
GROUP BY f.id_foccacia, f.nom
ORDER BY f.nom ASC;

-- Résultat obtenu :  8 lignes
--   Américaine (8), Emmentalaccia (7), Gorgonzollaccia (8),
--   Hawaienne (9), Mozaccia (10), Paysanne (12),
--   Raclaccia (7), Tradizione (9)
-- ============================================
-- Écart constaté : Aucun écart, résultat conforme.

-- ============================================
-- REQUÊTE 7
-- But : Afficher le nom de la focaccia qui a 
--       le plus d'ingrédients
-- ============================================
-- Résultat attendu : 1 ligne → Paysanne (12 ingrédients)
-- ============================================

SELECT f.nom AS focaccia, COUNT(*) AS nombre_ingredients
FROM foccacia f
INNER JOIN comprend c ON f.id_foccacia = c.id_foccacia
GROUP BY f.id_foccacia, f.nom
ORDER BY nombre_ingredients DESC
LIMIT 1;

-- Résultat obtenu : 1 ligne → Paysanne (12 ingrédients)
-- Écart constaté : Aucun écart, résultat conforme.

-- ============================================
-- REQUÊTE 8
-- But : Afficher la liste des focaccias qui 
--       contiennent de l'ail
-- ============================================
-- Résultat attendu : 4 focaccias
--   Gorgonzollaccia, Mozaccia, Paysanne, Raclaccia
-- ============================================

SELECT f.nom AS focaccia
FROM foccacia f
INNER JOIN comprend c ON f.id_foccacia = c.id_foccacia
INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail'
ORDER BY f.nom ASC;

-- Résultat obtenu : 4 focaccias
--   Gorgonzollaccia, Mozaccia, Paysanne, Raclaccia
-- ============================================
-- Écart constaté : Aucun écart, résultat conforme.

-- ============================================
-- REQUÊTE 9
-- But : Afficher la liste des ingrédients 
--       inutilisés (présents dans la table 
--       ingredient mais dans aucune focaccia)
-- ============================================
-- Résultat attendu : 2 ingrédients
--   Salami, Tomate cerise
-- ============================================

SELECT i.nom AS ingredient_inutilise
FROM ingredient i
LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE c.id_ingredient IS NULL
ORDER BY i.nom ASC;

-- Résultat obtenu : 2 ingrédients
--   Salami, Tomate cerise
-- ============================================
-- Écart constaté : Aucun écart, résultat conforme.

-- ============================================
-- REQUÊTE 10
-- But : Afficher la liste des focaccias qui 
--       n'ont pas de champignons
-- ============================================
-- Résultat attendu : 2 focaccias
--   Américaine, Hawaienne
-- ============================================

SELECT f.nom AS focaccia_sans_champignon
FROM foccacia f
WHERE f.id_foccacia NOT IN (
    SELECT DISTINCT c.id_foccacia
    FROM comprend c
    INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
    WHERE i.nom = 'Champignon'
)
ORDER BY f.nom ASC;

-- Résultat obtenu : 2 focaccias
--   Américaine, Hawaienne
-- ============================================
-- Écart constaté : Aucun écart, résultat conforme.