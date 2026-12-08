<?php
session_start();
require '../db.php';

if (isset($_SESSION['user_id'])) {
    header("Location: ../index.php");
    exit();
}

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = $_POST['email'] ?? '';
    $password = $_POST['password'] ?? '';

    $stmt = $conn->prepare("SELECT * FROM users WHERE email = ?");
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $user = $stmt->get_result()->fetch_assoc();

    if ($user && password_verify($password, $user['password'])) {
        $_SESSION['user_id'] = $user['id'];
        $_SESSION['role'] = $user['role'];
        $_SESSION['name'] = $user['name'];

        header("Location: ../index.php");
        exit();
    } else {
        $error = "Invalid email or password.";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login - CareBasket</title>
    <link rel="stylesheet" href="../assets/medicine.css">
</head>
<body>
    <h2 style="text-align:center; margin-top:2rem;">Login to CareBasket</h2>
    <form method="POST" action="" style="max-width: 400px; margin: 2rem auto;">
        <?php if ($error): ?>
            <p style="color:red;"><?php echo htmlspecialchars($error); ?></p>
        <?php endif; ?>
        <label>Email:</label>
        <input type="email" name="email" required placeholder="Enter your email" />
        <label>Password:</label>
        <input type="password" name="password" required placeholder="Enter your password" />
        <button type="submit" style="margin-top:1rem;">Login</button>
    </form>
    <p style="text-align:center;">Don't have an account? <a href="register.php">Register here</a></p>
</body>
</html>
