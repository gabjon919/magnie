<?php
header('Access-Control-Allow-Origin: *');
header('Content-Type: application/json; charset=utf-8');

require_once 'config.php';

try {
    $conn = getDBConnection();
    
    if (!$conn) {
        sendJSON(['error' => 'Erro ao conectar ao banco de dados'], 500);
    }
    
    // Buscar top 10 jogadores por pontuação total
    $stmt = $conn->prepare("
        SELECT 
            username,
            total_pontos,
            enigmas_resolvidos,
            ultimo_acesso,
            DATE_FORMAT(data_cadastro, '%d/%m/%Y') as data_cadastro_fmt
        FROM usuarios
        ORDER BY total_pontos DESC, enigmas_resolvidos DESC
        LIMIT 10
    ");
    
    $stmt->execute();
    $ranking = $stmt->fetchAll();
    
    sendJSON([
        'success' => true,
        'ranking' => $ranking,
        'total' => count($ranking)
    ]);
    
} catch(PDOException $e) {
    error_log("Erro ao buscar ranking: " . $e->getMessage());
    sendJSON(['error' => 'Erro ao buscar ranking'], 500);
}
?>
