
CREATE DATABASE IF NOT EXISTS gestion_stocks;
USE gestion_stocks;

-- Table des entrepôts
CREATE TABLE IF NOT EXISTS entrepots (
    code_entrepot VARCHAR(50) PRIMARY KEY,
    nom_entrepot VARCHAR(100) NOT NULL,
    localisation VARCHAR(100)
);

-- Table des produits
CREATE TABLE IF NOT EXISTS produits (
    code_produit VARCHAR(50) PRIMARY KEY,
    nom_produit VARCHAR(100) NOT NULL,
    categorie VARCHAR(100)
);

-- Table des mouvements de stock
CREATE TABLE IF NOT EXISTS mouvement_stocks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    semaine_fin DATE,
    entrepot VARCHAR(50),
    code_produit VARCHAR(50),
    stock_disponible_sacs DECIMAL(12,2),
    sorties_semaine_sacs DECIMAL(12,2),
    entrees_semaine_sacs DECIMAL(12,2),
    FOREIGN KEY (entrepot) REFERENCES entrepots(code_entrepot),
    FOREIGN KEY (code_produit) REFERENCES produits(code_produit)
);

-- Table des rapports d'analyse
CREATE TABLE IF NOT EXISTS rapport_analyses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    semaine_fin DATE,
    code_produit VARCHAR(50),
    nom_produit VARCHAR(100),
    entrepot VARCHAR(50),
    nom_entrepot VARCHAR(100),
    variation_stock DECIMAL(12,2),
    interpretation VARCHAR(100)
);
