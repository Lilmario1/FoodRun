<?php
//Displays list of open restaurants for the Restaurants page
include 'database_connection.php';
$sql = "SELECT name, cuisine, rating FROM restaurants WHERE open = 1";
$result = mysqli_query($conn, $sql);

echo "<h2>Open Restaurants</h2>";
while($row = mysqli_fetch_assoc($result)) {
	echo "<p><strong>" . $row['name'] . "</strong> - " . $row['cuisine'] . " (Rating: " . $row['rating'] . ")</p>";
}

mysqli_close($conn);
?>