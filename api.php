<?php
header('Content-Type: application/json');
session_start();
require_once("db.php");

$action = $_GET['action'] ?? '';

function response($data) {
    echo json_encode($data);
    exit;
}

switch($action) {

    /* -------------------- REGISTER -------------------- */
    case 'register':
        $data = json_decode(file_get_contents("php://input"), true);
        $username = $data['username'];
        $email = $data['email'];
        $password = password_hash($data['password'], PASSWORD_DEFAULT);

        global $pdo;
        $stmt = $pdo->prepare("INSERT INTO users (username, password_hash, email, role) VALUES (?, ?, ?, 'user')");
        try {
            $stmt->execute([$username, $password, $email]);
            response(['success'=>true, 'message'=>'Registracija uspješna!']);
        } catch(Exception $e) {
            response(['success'=>false, 'message'=>'Korisnik već postoji.']);
        }
        break;

    /* -------------------- LOGIN -------------------- */
    case 'login':
        $data = json_decode(file_get_contents("php://input"), true);
        global $pdo;

        $stmt = $pdo->prepare("SELECT * FROM users WHERE username=?");
        $stmt->execute([$data['username']]);
        $user = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$user) {
            response(['success'=>false, 'message'=>'Neispravni podaci!']);
        }

        $passwordMatches = false;

        // Provjera: ako je hashiran (>=60 znakova) koristi password_verify
        if (strlen($user['password_hash']) >= 60) {
            $passwordMatches = password_verify($data['password'], $user['password_hash']);
        } else {
            // Stari plain-text korisnik
            $passwordMatches = ($data['password'] === $user['password_hash']);
            if ($passwordMatches) {
                // Automatski hashiraj stare lozinke
                $newHash = password_hash($data['password'], PASSWORD_DEFAULT);
                $update = $pdo->prepare("UPDATE users SET password_hash=? WHERE id=?");
                $update->execute([$newHash, $user['id']]);
            }
        }

        if (!$passwordMatches) {
            response(['success'=>false, 'message'=>'Neispravni podaci!']);
        }

        $_SESSION['user'] = $user;
        $pdo->prepare("INSERT INTO logs (user_id, action) VALUES (?, 'login')")->execute([$user['id']]);

        response([
        'success' => true,
         'user' => [
        'id' => $user['id'],
        'username' => $user['username'],
        'role' => $user['role']   // <--- OVO JE VAŽNO
         ]
        ]);
        break;

    /* -------------------- GET PLAYERS -------------------- */
    case 'getPlayers':
        global $pdo;
        $stmt = $pdo->query("SELECT * FROM players ORDER BY id DESC");
        $players = $stmt->fetchAll(PDO::FETCH_ASSOC);
        response($players);
        break;

    /* -------------------- CREATE / UPDATE PLAYER (admin) */
    case 'savePlayer':
        if (!isset($_SESSION['user']) || $_SESSION['user']['role'] !== 'admin') {
            response(['success'=>false, 'message'=>'Nedozvoljeno']);
        }
        $data = json_decode(file_get_contents("php://input"), true);
        global $pdo;
        if (empty($data['id'])) {
            $stmt = $pdo->prepare("
                INSERT INTO players (name, team, position, height_cm, weight_kg, description)
                VALUES (?, ?, ?, ?, ?, ?)
            ");
            $stmt->execute([$data['name'],$data['team'],$data['position'],$data['height'],$data['weight'],$data['description']]);
        } else {
            $stmt = $pdo->prepare("
                UPDATE players SET name=?, team=?, position=?, height_cm=?, weight_kg=?, description=?
                WHERE id=?
            ");
            $stmt->execute([$data['name'],$data['team'],$data['position'],$data['height'],$data['weight'],$data['description'],$data['id']]);
        }
        response(['success'=>true]);
        break;

    /* -------------------- DELETE PLAYER (admin) */
    case 'deletePlayer':
        if (!isset($_SESSION['user']) || $_SESSION['user']['role'] !== 'admin') {
            response(['success'=>false, 'message'=>'Nedozvoljeno']);
        }
        $data = json_decode(file_get_contents("php://input"), true);
        global $pdo;
        $stmt = $pdo->prepare("DELETE FROM players WHERE id=?");
        $stmt->execute([$data['id']]);
        response(['success'=>true]);
        break;

    /* -------------------- CHECK SESSION -------------------- */
    case 'checkSession':
        if (isset($_SESSION['user'])) {
        response(['success'=>true,'user'=>$_SESSION['user']]);
    } else {
        response(['success'=>false]);
    }
    break;

    /* -------------------- LOGOUT -------------------- */
    case 'logout':
        session_destroy();
        response(['success'=>true]);
    break;

    default:
        response(['success'=>false,'message'=>'Nepoznata akcija']);
}
