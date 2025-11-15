<?php
header('Access-Control-Allow-Origin: *');
header('Content-Type: application/json; charset=utf-8');

require_once 'config.php';

// Verificar método de requisição
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendJSON(['error' => 'Método não permitido'], 405);
}

// Obter dados do POST
$input = json_decode(file_get_contents('php://input'), true);

if (!isset($input['username']) || !isset($input['pontos']) || !isset($input['enigma_id'])) {
    sendJSON(['error' => 'Dados incompletos'], 400);
}

$username = trim($input['username']);
$pontos = (int)$input['pontos'];
$enigma_id = trim($input['enigma_id']);
$email = isset($input['email']) ? trim($input['email']) : '';

try {
    $conn = getDBConnection();
    
    if (!$conn) {
        sendJSON(['error' => 'Erro ao conectar ao banco de dados'], 500);
    }
    
    // Verificar se usuário já existe
    $stmt = $conn->prepare("SELECT id, total_pontos, enigmas_resolvidos FROM usuarios WHERE username = ?");
    $stmt->execute([$username]);
    $usuario = $stmt->fetch();
    
    if ($usuario) {
        // Verificar se já resolveu este enigma
        $stmt = $conn->prepare("SELECT id FROM progresso WHERE usuario_id = ? AND enigma_id = ?");
        $stmt->execute([$usuario['id'], $enigma_id]);
        
        if ($stmt->fetch()) {
            sendJSON(['error' => 'Enigma já resolvido anteriormente'], 400);
        }
        
        // Atualizar pontuação do usuário
        $novoPontos = $usuario['total_pontos'] + $pontos;
        $novoEnigmas = $usuario['enigmas_resolvidos'] + 1;
        
        $stmt = $conn->prepare("
            UPDATE usuarios 
            SET total_pontos = ?, enigmas_resolvidos = ?, ultimo_acesso = NOW()
            WHERE id = ?
        ");
        $stmt->execute([$novoPontos, $novoEnigmas, $usuario['id']]);
        
        $usuario_id = $usuario['id'];
    } else {
        // Criar novo usuário
        $stmt = $conn->prepare("
            INSERT INTO usuarios (username, email, total_pontos, enigmas_resolvidos)
            VALUES (?, ?, ?, 1)
        ");
        $stmt->execute([$username, $email, $pontos]);
        $usuario_id = $conn->lastInsertId();
    }
    
    // Registrar progresso do enigma
    $stmt = $conn->prepare("
        INSERT INTO progresso (usuario_id, enigma_id, pontos)
        VALUES (?, ?, ?)
    ");
    $stmt->execute([$usuario_id, $enigma_id, $pontos]);
    
    sendJSON([
        'success' => true,
        'message' => 'Pontuação salva com sucesso!',
        'total_pontos' => $usuario ? $novoPontos : $pontos
    ]);
    
} catch(PDOException $e) {
    error_log("Erro ao salvar pontuação: " . $e->getMessage());
    sendJSON(['error' => 'Erro ao salvar pontuação'], 500);
}
?>
