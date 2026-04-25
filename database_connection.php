<?php
//connect to SQL database
$conn = mysqli_connect("localhost", "root", "", "foodrun_db");

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}
?>