<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

$connect = mysqli_connect('localhost', 'root', '', 'absensi_db');

if (!$connect) {
    echo json_encode(["status" => "gagal", "message" => "koneksi gagal"]);
    exit;
}


if ($_SERVER['REQUEST_METHOD'] == 'GET') {

    $sql = "SELECT * FROM absensi ORDER BY id DESC";
    $result = mysqli_query($connect, $sql);

    $data = [];

    while ($row = mysqli_fetch_assoc($result)) {
        $data[] = $row;
    }

    echo json_encode($data);
}


elseif ($_SERVER['REQUEST_METHOD'] == 'POST') {

    $input = json_decode(file_get_contents("php://input"), true);

    $username = $input['username'] ?? '';
    $status = $input['status'] ?? '';
    $keterangan = $input['keterangan'] ?? '';

    if ($username == '' || $status == '' || $keterangan == '') {
        echo json_encode([
            "status" => "gagal",
            "message" => "data tidak lengkap"
        ]);
        exit;
    }

    
    $tanggal = date("Y-m-d H:i:s");

    $sql = "INSERT INTO absensi (username, status, keterangan, tanggal)
            VALUES ('$username', '$status', '$keterangan', '$tanggal')";

    $result = mysqli_query($connect, $sql);

    if ($result) {
        echo json_encode([
            "status" => "sukses",
            "message" => "berhasil ditambahkan"
        ]);
    } else {
        echo json_encode([
            "status" => "gagal",
            "message" => mysqli_error($connect)
        ]);
    }
}
?>