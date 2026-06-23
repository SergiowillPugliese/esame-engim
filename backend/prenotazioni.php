<?php


header('Access-Control-Allow-Origin: *');

$database = connectDatabase();
$results = $database->query('');
$rows = $results->fetchAll(PDO::FETCH_ASSOC);

$reservations = [];

foreach($rows as $row) {
    $reservations[] = [];
}

header("Content-type: application/json; charset=utf-8");
echo json_encode($reservations);
