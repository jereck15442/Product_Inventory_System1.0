<?php require_once 'auth.php'; ?>
<nav class="navbar">
    <div class="logo">Product Inventory</div>

    <div class="nav-links">
        <a href="index.php">Home</a>
        <a href="report.php">Reports</a>

        <?php if (isAdmin()): ?>
            <a href="add.php">Add</a>
            <a href="users.php">Users</a>
        <?php endif; ?>
    </div>

    <div class="nav-user">
        <?php if (isLoggedIn()): ?>
            <div class="user-info">
                <span class="username"><?= htmlspecialchars(getUsername()) ?></span>
                <span
                    class="role-badge <?= isAdmin() ? 'admin' : 'user' ?>"><?php echo isAdmin() ? 'Admin' : 'Staff'; ?></span>
                <a href="logout.php" class="logout-btn">Logout</a>
            </div>
        <?php else: ?>
            <a href="login.php" class="login-link">Login</a>
        <?php endif; ?>
    </div>
</nav>