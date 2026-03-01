CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    classe VARCHAR(10) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO students (nom, prenom, classe) VALUES
('Dupont', 'Jean', 'SIO1'),
('Martin', 'Sophie', 'SIO2'),
('Bernard', 'Thomas', 'SIO1'),
('Petit', 'Julie', 'SIO2'),
('Robert', 'Lucas', 'SIO1');