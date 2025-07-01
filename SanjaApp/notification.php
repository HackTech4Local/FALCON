<?php
session_start();
include './config.php';
$query = new Database();    

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit;
}

$user_id = $_SESSION['user_id'];

// 1. Marquer toutes les notifications comme lues
$update = $pdo->prepare("UPDATE notifications SET lu = 1 WHERE user_id = ?");
$update->execute([$user_id]);

// 2. Récupérer toutes les notifications
$stmt = $pdo->prepare("SELECT * FROM notifications WHERE user_id = ? ORDER BY date_creation DESC");
$stmt->execute([$user_id]);
$notifications = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes Notifications</title>
    <link rel="stylesheet" href="./src/css/bootstrap.min.css">
    <link rel="stylesheet" href="./src/css/style.css">
</head>
<body>

<?php include './includes/header.php'; ?>

<div class="container mt-5">
    <h2 class="mb-4">📬 Mes Notifications</h2>

    <?php if (count($notifications) === 0): ?>
        <div class="alert alert-info">Aucune notification pour le moment.</div>
    <?php else: ?>
        <ul class="list-group">
            <?php foreach ($notifications as $notif): ?>
                <li class="list-group-item d-flex justify-content-between align-items-center
                    <?php echo $notif['lu'] ? '' : 'list-group-item-warning'; ?>">
                    <?php echo htmlspecialchars($notif['message']); ?>
                    <small><?php echo date('d/m/Y H:i', strtotime($notif['date_creation'])); ?></small>
                </li>
            <?php endforeach; ?>
        </ul>
    <?php endif; ?>
</div>

<?php include './includes/footer.php'; ?>

<sc
