<?php
require_once 'config.php';
require_once 'auth.php';
requireAdmin();

$id = isset($_GET['id']) ? (int) $_GET['id'] : 0;

$user = $conn->query("SELECT id, username, email, role FROM users WHERE id = $id")->fetch_assoc();
if (!$user) {
    die('User not found.');
}

$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = $conn->real_escape_string(trim($_POST['username']));
    $email = $conn->real_escape_string(trim($_POST['email']));
    $role = $_POST['role'] === 'admin' ? 'admin' : 'staff';

    if ($username === '' || $email === '') {
        $errors[] = 'Username and email are required.';
    }

    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format.';
    }

    if (empty($errors)) {
        $conn->query("UPDATE users SET username='$username', email='$email', role='$role' WHERE id=$id");
        header('Location: users.php?msg=' . urlencode('User updated successfully.'));
        exit;
    }
}
?>

<!DOCTYPE html>
<html>

<head>
    <title>Edit User</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
    <?php include 'navbar.php'; ?>

    <div class="form-container">
        <h2>Edit User</h2>

        <?php if (!empty($errors)): ?>
            <div class="error-box">
                <ul>
                    <?php foreach ($errors as $error): ?>
                        <li><?= htmlspecialchars($error) ?></li>
                    <?php endforeach; ?>
                </ul>
            </div>
        <?php endif; ?>

        <form method="POST" class="form-box">
            <label>Username</label>
            <input type="text" name="username" value="<?= htmlspecialchars($user['username']) ?>" required>

            <label>Email</label>
            <input type="email" name="email" value="<?= htmlspecialchars($user['email']) ?>" required>

            <label>Role</label>
            <select name="role" required>
                <option value="staff" <?= $user['role'] === 'staff' ? 'selected' : '' ?>>Staff</option>
                <option value="admin" <?= $user['role'] === 'admin' ? 'selected' : '' ?>>Admin</option>
            </select>

            <button type="submit" class="filter-btn">Update User</button>
            <a href="users.php" class="cancel-btn">Cancel</a>
        </form>
    </div>
</body>

</html>
