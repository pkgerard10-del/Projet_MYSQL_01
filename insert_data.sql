
-- Entrepôts
INSERT INTO entrepots VALUES ('E01', 'Entrepôt Abidjan', 'Abidjan');
INSERT INTO entrepots VALUES ('E02', 'Entrepôt Bouaké', 'Bouaké');

-- Produits
INSERT INTO produits VALUES ('P01', 'Riz', 'Céréales');
INSERT INTO produits VALUES ('P02', 'Sucre', 'Denrées');

-- Mouvements de stock
INSERT INTO mouvement_stocks (semaine_fin, entrepot, code_produit, stock_disponible_sacs, sorties_semaine_sacs, entrees_semaine_sacs)
VALUES ('2026-06-28', 'E01', 'P01', 500, 100, 200);

INSERT INTO mouvement_stocks (semaine_fin, entrepot, code_produit, stock_disponible_sacs, sorties_semaine_sacs, entrees_semaine_sacs)
VALUES ('2026-06-28', 'E02', 'P02', 300, 50, 30);
