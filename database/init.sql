-- Création de la table des tâches
CREATE TABLE IF NOT EXISTS tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Données de test
INSERT INTO tasks (title, description, status) VALUES
    ('Apprendre Docker', 'Comprendre les conteneurs et Docker Compose', 'done'),
    ('Configurer K3s', 'Installer un cluster Kubernetes avec 3 VMs', 'todo'),
    ('Rédiger le rapport', 'Écrire le rapport DOCX du projet DevOps', 'todo'),
    ('Préparer la présentation', 'Créer le fichier PPTX pour la soutenance', 'todo'),
    ('Pousser sur GitHub', 'Créer les repos et push le code', 'todo');
