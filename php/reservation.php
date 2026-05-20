<?php
header('Content-Type: application/json');
require_once 'db.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize inputs
    $name    = htmlspecialchars(trim($_POST['name'] ?? ''));
    $email   = htmlspecialchars(trim($_POST['email'] ?? ''));
    $phone   = htmlspecialchars(trim($_POST['phone'] ?? ''));
    $date    = htmlspecialchars(trim($_POST['date'] ?? ''));
    $time    = htmlspecialchars(trim($_POST['time'] ?? ''));
    $guests  = htmlspecialchars(trim($_POST['guests'] ?? ''));
    $message = htmlspecialchars(trim($_POST['message'] ?? ''));

    // Validate required fields
    if (empty($name) || empty($email) || empty($phone) || empty($date) || empty($time) || empty($guests)) {
        echo json_encode(['status' => 'error', 'message' => 'All required fields must be filled.']);
        exit;
    }

    // Validate email
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        echo json_encode(['status' => 'error', 'message' => 'Invalid email address.']);
        exit;
    }

    // Validate date is not in the past
    if (strtotime($date) < strtotime('today')) {
        echo json_encode(['status' => 'error', 'message' => 'Reservation date must be today or in the future.']);
        exit;
    }

    // Insert into database using prepared statement
    $stmt = $conn->prepare(
        "INSERT INTO reservations (name, email, phone, reservation_date, reservation_time, guests, special_requests, created_at)
         VALUES (?, ?, ?, ?, ?, ?, ?, NOW())"
    );
    $stmt->bind_param("sssssss", $name, $email, $phone, $date, $time, $guests, $message);

    if ($stmt->execute()) {
        echo json_encode(['status' => 'success', 'message' => 'Reservation confirmed!']);
    } else {
        echo json_encode(['status' => 'error', 'message' => 'Failed to save reservation. Please try again.']);
    }

    $stmt->close();
    $conn->close();
} else {
    echo json_encode(['status' => 'error', 'message' => 'Invalid request method.']);
}
?>
