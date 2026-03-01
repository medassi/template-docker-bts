<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>TP Docker BTS SIO</title>
    <style>
        body { font-family: sans-serif; max-width: 800px; margin: 50px auto; padding: 20px; }
        .success { color: green; }
        .error { color: red; }
        table { border-collapse: collapse; width: 100%; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
    </style>
</head>
<body>
    <h1>🐳 TP Docker Compose - BTS SIO</h1>
    
    <?php
    $host = 'db';
    $user = 'bts_user';
    $pass = 'bts_password';
    $db   = 'bts_db';

    echo "<h2>Test de connexion à la base de données</h2>";

    try {
        $pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8", $user, $pass);
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        echo "<p class='success'>✅ Connexion réussie à la base de données !</p>";

        $stmt = $pdo->query("SELECT * FROM students");
        echo "<h3>Liste des étudiants (Table 'students')</h3>";
        echo "<table><tr><th>ID</th><th>Nom</th><th>Prénom</th><th>Classe</th></tr>";
        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            echo "<tr><td>{$row['id']}</td><td>{$row['nom']}</td><td>{$row['prenom']}</td><td>{$row['classe']}</td></tr>";
        }
        echo "</table>";

    } catch (PDOException $e) {
        echo "<p class='error'>❌ Échec de la connexion : " . $e->getMessage() . "</p>";
    }
    ?>
</body>
</html>