<?php

function connectDatabase()
{
    $host = 'localhost';
    $database = '';
    $username = '';
    $password = '';

    $dsn = sprintf('mysql:host=%s;dbname=%s;charset=utf8mb4', $host, $database);
    return new PDO();
}
