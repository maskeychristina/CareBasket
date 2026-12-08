<?php
session_start();
require 'db.php';
require 'functions.php';

redirectIfNotLoggedIn();

$cart = $_SESSION['cart'] ?? [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    foreach ($_POST['quantities'] as $prod_id => $qty) {
        $qty = (int)$qty;
        if ($qty <= 0) {
            unset($cart[$prod_id]);
        } else {
            $cart[$prod_id] = $qty;
        }
    }
    $_SESSION['cart'] = $cart;
    header("Location: cart.php");
    exit();
}

$total = 0;
$products_in_cart = [];

if ($cart) {
    $ids = implode(',', array_keys($cart));
    $sql = "SELECT * FROM products WHERE id IN ($ids)";
    $result = $conn->query($sql);

    while ($product = $result->fetch_assoc()) {
        $product['quantity'] = $cart[$product['id']];
        $product['subtotal'] = $product['discount_price'] * $product['quantity'];
        $total += $product['subtotal'];
        $products_in_cart[] = $product;
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Your Cart - CareBasket</title>
    <link rel="stylesheet" href="assets/medicine.css">
</head>
<body>
    <h2 style="text-align:center; margin-top:2rem;">Your Shopping Cart</h2>

    <?php if (empty($products_in_cart)): ?>
        <p style="text-align:center;">Your cart is empty. <a href="index.php">Shop now</a></p>
    <?php else: ?>
        <form method="POST" action="">
            <table style="width:80%; margin: 1rem auto; border-collapse: collapse;" border="1">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Price (Rs)</th>
                        <th>Quantity</th>
                        <th>Subtotal (Rs)</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($products_in_cart as $p): ?>
                        <tr>
                            <td><?php echo htmlspecialchars($p['name']); ?></td>
                            <td><?php echo number_format($p['discount_price'], 2); ?></td>
                            <td>
                                <input type="number" name="quantities[<?php echo $p['id']; ?>]" value="<?php echo $p['quantity']; ?>" min="0" style="width: 60px;">
                            </td>
                            <td><?php echo number_format($p['subtotal'], 2); ?></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
                <tfoot>
                    <tr>
                        <td colspan="3" style="text-align:right; font-weight:bold;">Total:</td>
                        <td>Rs <?php echo number_format($total, 2); ?></td>
                    </tr>
                </tfoot>
            </table>
            <div style="width:80%; margin: 1rem auto; text-align:right;">
                <button type="submit">Update Cart</button>
                <a href="checkout.php" style="padding: 0.5rem 1rem; background:#2e7d32; color:#fff; text-decoration:none; border-radius:5px;">Proceed to Checkout</a>
            </div>
        </form>
    <?php endif; ?>
</body>
</html>
