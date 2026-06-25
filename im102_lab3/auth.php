<?php
session_start();

function requireLogin()
{
    if (!isset($_SESSION['user_id'])) {
        header('Location: login.php');
        exit;
    }
}

function isLoggedIn()
{
    return isset($_SESSION['user_id']);
}

function isAdmin()
{
    return isset($_SESSION['role']) && $_SESSION['role'] === 'admin';
}

function requireAdmin()
{
    if (!isAdmin()) {
        http_response_code(403);
        // Render a simple, styled 403 page so the message can be resized via CSS
        echo '<!doctype html><html><head><meta charset="utf-8"><title>Access denied</title>';
        echo '<link rel="stylesheet" href="style.css">';
        echo '</head><body>';
        echo '<div class="access-denied-page"><div class="container">';
        echo '<h1 class="access-denied">Access denied</h1>';
        echo '<p class="access-denied-sub">You do not have permission to view this page.</p>';
        echo '<p><a href="index.php" class="cancel-btn">Return home</a></p>';
        echo '</div></div>';
        echo '</body></html>';
        exit;
    }
}

function getUsername()
{
    return $_SESSION['username'] ?? null;
}