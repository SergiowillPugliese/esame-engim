<?php


header('Access-Control-Allow-Origin: *');

$database = connectDatabase();
$results = $database->query('');
$rooms = $results->fetchAll(PDO::FETCH_ASSOC);

header("Content-type: application/json; charset=utf-8");
echo json_encode($rooms);
