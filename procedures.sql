
DELIMITER $$

CREATE PROCEDURE generer_rapport()
BEGIN
   -- Supprimer les anciens rapports pour éviter les doublons
   DELETE FROM rapport_analyses;

   -- Générer les nouveaux rapports
   INSERT INTO rapport_analyses (semaine_fin, code_produit, nom_produit, entrepot, nom_entrepot, variation_stock, interpretation)
   SELECT 
       m.semaine_fin,
       m.code_produit,
       p.nom_produit,
       m.entrepot,
       e.nom_entrepot,
       (m.entrees_semaine_sacs - m.sorties_semaine_sacs) AS variation_stock,
       CASE
           WHEN (m.entrees_semaine_sacs - m.sorties_semaine_sacs) > 0 THEN 'Stock en hausse'
           WHEN (m.entrees_semaine_sacs - m.sorties_semaine_sacs) < 0 THEN 'Stock en baisse'
           ELSE 'Stock stable'
       END AS interpretation
   FROM mouvement_stocks m
   JOIN produits p ON m.code_produit = p.code_produit
   JOIN entrepots e ON m.entrepot = e.code_entrepot;
END$$

DELIMITER ;
