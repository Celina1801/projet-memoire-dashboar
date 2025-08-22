-- Base de données
CREATE DATABASE IF NOT EXISTS suivi_projet;
USE suivi_projet;

-- Table de dimension : dim_projet
CREATE TABLE IF NOT EXISTS dim_projet (
    id_projet INT AUTO_INCREMENT PRIMARY KEY,
    projet VARCHAR(255) NOT NULL,
    module VARCHAR(255) NOT NULL
);

-- Table de dimension : dim_tache
CREATE TABLE IF NOT EXISTS dim_tache (
    id_tache INT AUTO_INCREMENT PRIMARY KEY,
    tache VARCHAR(255) NOT NULL,
    sprint VARCHAR(100) DEFAULT 'Non défini',
    statut VARCHAR(100) NOT NULL
);

-- Table de dimension : dim_temps
CREATE TABLE IF NOT EXISTS dim_temps (
    id_temps INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATE,
    date_fin_prevue DATE,
    date_fin_relle DATE
);

-- Table de dimension : dim_ressource
CREATE TABLE IF NOT EXISTS dim_ressource (
    id_ressource INT AUTO_INCREMENT PRIMARY KEY,
    ressource VARCHAR(255) NOT NULL,
    role VARCHAR(100) NOT NULL,
    statut_contrat VARCHAR(50)
);

-- Table de faits : fait_activite
CREATE TABLE IF NOT EXISTS fait_activite (
    id_fait INT AUTO_INCREMENT PRIMARY KEY,
    id_projet INT,
    id_tache INT,
    id_temps INT,
    id_ressource INT,
    cout float,
    heures_prevues FLOAT,
    heures_reelles FLOAT,
    nb_incident INT BOOLEAN DEFAULT FALSE,
    type_incident VARCHAR(255) NOT NULL,
    
    
    FOREIGN KEY (id_projet) REFERENCES dim_projet(id_projet),
    FOREIGN KEY (id_tache) REFERENCES dim_tache(id_tache),
    FOREIGN KEY (id_temps) REFERENCES dim_temps(id_temps),
    FOREIGN KEY (id_ressource) REFERENCES dim_ressource(id_ressource)
);
