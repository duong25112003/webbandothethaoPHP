<?php
include('../server/connection.php');

// Kiểm tra nếu có order_id trên URL
if (isset($_GET['order_id'])) {
    $order_id = $_GET['order_id'];

    // Lấy thông tin đơn hàng
    $stmt = $conn->prepare("SELECT orders.*, users.user_name 
                            FROM orders 
                            JOIN users ON orders.user_id = users.user_id 
                            WHERE order_id = ?");
    $stmt->bind_param("i", $order_id);
    $stmt->execute();
    $order_result = $stmt->get_result();
    $order = $order_result->fetch_assoc();

    // Lấy thông tin sản phẩm trong đơn hàng
    $stmt_items = $conn->prepare("SELECT * FROM order_items WHERE order_id = ?");
    $stmt_items->bind_param("i", $order_id);
    $stmt_items->execute();
    $order_items = $stmt_items->get_result();
} else {
    echo "Không có mã đơn hàng được cung cấp.";
    exit;
}
?>

<h2>Chi tiết đơn hàng #<?= $order_id ?></h2>

<p>Khách hàng: <?= htmlspecialchars($order['user_name']) ?></p>
<p>SĐT: <?= htmlspecialchars($order['user_phone']) ?></p>
<p>Địa chỉ: <?= htmlspecialchars($order['user_address']) ?></p>
<p>Ngày đặt: <?= $order['order_date'] ?></p>
<p>Trạng thái: <?= $order['order_status'] ?></p>
<p>Tổng tiền: <?= number_format($order['order_cost'], 0, ',', '.') ?> đồng</p>

<hr>

<table border="1" cellpadding="10">
    <thead>
        <tr>
            <th>Tên sản phẩm</th>
            <th>Hình ảnh</th>
            <th>Kích thước</th>
            <th>Giá</th>
            <th>Số lượng</th>
            <th>Tổng</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($item = $order_items->fetch_assoc()) : ?>
            <tr>
                <td><?= htmlspecialchars($item['product_name']) ?></td>
                <td><img src="../assets/<?= $item['product_image'] ?>" width="60"></td>
                <td><?= $item['product_size'] ?></td>
                <td><?= number_format($item['product_price'], 0, ',', '.') ?> đồng</td>
                <td><?= $item['product_quantity'] ?></td>
                <td><?= number_format($item['product_quantity'] * $item['product_price'], 0, ',', '.') ?> đồng</td>
            </tr>
        <?php endwhile; ?>
    </tbody>
</table>
