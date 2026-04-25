<?php

//Submits the customer's order into the database
include 'database_connection.php';

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

//Gets data from the Place an Order page
$customer_id = $_POST['customer_id'];
$restaurant_id = $_POST['restaurant_id'];
$item_id = $_POST['item_id'];
$quantity = $_POST['quantity'];
$delivery_address = $_POST['delivery_address'];
$notes = $_POST['notes'];

$unit_price = 16.50;
$total_amount = $unit_price * $quantity;

mysqli_begin_transaction($conn);

try {
    //Generate a unique Order ID
    $new_order_id = rand(1000, 9999);
    $new_item_row_id = rand(10000, 99999);

    //Insert into orders
   $query1 = "INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, delivery_address, status, notes, total_amount)
VALUES ($new_order_id, $customer_id, $restaurant_id, CURDATE(), '$delivery_address', 'pending', '$notes', $total_amount)";

    mysqli_query($conn, $query1);

    //Insert into order_items
    $query2 = "INSERT INTO order_items (order_item_id, order_id, item_id, quantity, unit_price, line_total)
VALUES ($new_item_row_id, $new_order_id, $item_id, $quantity, $unit_price, $total_amount)";
    mysqli_query($conn, $query2);
	
    //Save to the database
    mysqli_commit($conn);
    echo "<h1>Order Placed Successfully!</h1>";
    echo "<p>Your Order ID is: <strong>" . $new_order_id . "</strong></p>";
    echo "<a href='../frontend/FoodRun_Frontend_Final.html'>Back to Home</a>";

//Error in placing order
} catch (mysqli_sql_exception $e) {
    mysqli_rollback($conn);
    echo "<h1>Error: " . mysqli_error($conn) . "</h1>";
}
?>