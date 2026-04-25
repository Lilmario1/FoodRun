<?php
//Gets the specific order based on the customer's ID
include 'database_connection.php';

//Gets the customer's ID
$cid = $_POST['customer_id'];

//Gets restaurant name
$sql = "SELECT o.order_id, r.*, o.order_date, o.total_amount, o.status
        FROM orders o
        JOIN restaurants r ON o.restaurant_id = r.restaurant_id
        WHERE o.customer_id = $cid";

$result = mysqli_query($conn, $sql);

// Prints database
echo "<h1>Order History for Customer #$cid</h1>";
echo "<table border='1' cellpadding='10' style='border-collapse: collapse; width: 100%;'>";
echo "<tr style='background-color: #f2f2f2;'><th>Order ID</th><th>Restaurant</th><th>Date</th><th>Total</th><th>Status</th></tr>";

while($row = mysqli_fetch_assoc($result)) {
	echo "<tr>";
        echo "<td>" . $row['order_id'] . "</td>";
        echo "<td>" . $row['restaurant_name'] . "</td>";
        echo "<td>" . $row['order_date'] . "</td>";
        echo "<td>$" . number_format($row['total_amount'], 2) . "</td>";
        echo "<td>" . ucfirst($row['status']) . "</td>";
        echo "</tr>";
}
echo "</table>";
echo "<br><a href='http://localhost/Foodrun/frontend/FoodRun_Frontend_Final.html'>Back to Home</a>";
mysqli_close($conn);
?>