<?php

$serverN = 'localhost';
$username = 'root';
$password = '';
$database = 'school_system';

$conn = mysqli_connect($serverN, $username, $password, $database);


$name = "Omar";
$email = "omar@gmail.com";
$salary = "25000";
$date = date('Y-m-d');


$sql = "INSERT INTO employees(name, email, salary, hire_date)
        VALUES ('$name', '$email', '$salary', '$date')";
$result = mysqli_query($conn, $sql);

if($result){
    echo "<h1> a record of name: $name successfully inserted";
}

