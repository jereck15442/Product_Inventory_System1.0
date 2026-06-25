<?php
require_once 'config.php';
require_once 'auth.php';
requireAdmin();

$users = $conn->query("SELECT id, username, email, role, created_at FROM users ORDER BY id");
$msg = $_GET['msg'] ?? '';
?>

<!DOCTYPE html>
<html>

<head>
    <title>User Management</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
    <?php include 'navbar.php'; ?>

    <div class="container">
        <h2>User Accounts</h2>

        <?php if ($msg): ?>
            <div class="success-box"><?= htmlspecialchars($msg) ?></div>
        <?php endif; ?>

        <table>
            <tr>
                <th>ID</th>
                <th>Username</th>
                <th>Email</th>
                <th>Role</th>
                <th>Created At</th>
                <th>Action</th>
            </tr>
            <?php while ($user = $users->fetch_assoc()): ?>
                <tr>
                    <td><?= $user['id'] ?></td>
                    <td><?= htmlspecialchars($user['username']) ?></td>
                    <td><?= htmlspecialchars($user['email']) ?></td>
                    <td><?= htmlspecialchars(ucfirst($user['role'])) ?></td>
                    <td><?= $user['created_at'] ?></td>
                    <td>
                        <a href="edit_user.php?id=<?= $user['id'] ?>" class="edit-btn">Edit</a>
                        <?php if ($user['id'] !== $_SESSION['user_id']): ?>
                            <a href="delete_user.php?id=<?= $user['id'] ?>" class="delete-btn">Delete</a>
                        <?php else: ?>
                            <span class="note">(current)</span>
                        <?php endif; ?>
                    </td>
                </tr>
            <?php endwhile; ?>
        </table>
    </div>
</body>

</html>
