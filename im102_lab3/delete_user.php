<?php
require_once 'config.php';
require_once 'auth.php';
requireAdmin();

$id = isset($_GET['id']) ? (int) $_GET['id'] : 0;
if ($id === $_SESSION['user_id']) {
    die('You cannot delete your own account.');
}

$user = $conn->query("SELECT id, username, email FROM users WHERE id = $id")->fetch_assoc();
if (!$user) {
    die('User not found.');
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $conn->query("DELETE FROM users WHERE id = $id");
    header('Location: users.php?msg=' . urlencode('User deleted successfully.'));
    exit;
}
?>

<!DOCTYPE html>
<html>

<head>
    <title>Delete User</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
    <?php include 'navbar.php'; ?>

    <div class="delete-container">
        <div class="delete-box">
            <h2>Delete User</h2>
            <p>Are you sure you want to delete this account?</p>
            <p><strong><?= htmlspecialchars($user['username']) ?> (<?= htmlspecialchars($user['email']) ?>)</strong></p>
            <form method="POST">
                <button type="submit" class="delete-btn">Yes, Delete</button>
                <a href="users.php" class="cancel-btn">Cancel</a>
            </form>
        </div>
    </div>
</body>

</html>
