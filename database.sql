-- =============================================
-- MAGNIE - Estrutura do Banco de Dados
-- =============================================
-- 
-- INSTRUÇÕES:
-- 1. Crie um banco de dados MySQL/MariaDB chamado 'magnie_db'
-- 2. Execute este arquivo SQL no seu banco de dados
-- 3. Atualize as credenciais no arquivo config.php
--
-- Exemplo de comandos no terminal MySQL:
-- CREATE DATABASE magnie_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- USE magnie_db;
-- SOURCE database.sql;
-- =============================================

-- Tabela de usuários
CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100),
    total_pontos INT DEFAULT 0,
    enigmas_resolvidos INT DEFAULT 0,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultimo_acesso TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_pontos (total_pontos DESC),
    INDEX idx_username (username),
    INDEX idx_enigmas (enigmas_resolvidos DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de progresso dos enigmas
CREATE TABLE IF NOT EXISTS progresso (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    enigma_id VARCHAR(50) NOT NULL,
    pontos INT NOT NULL,
    data_conclusao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    UNIQUE KEY unique_progresso (usuario_id, enigma_id),
    INDEX idx_usuario (usuario_id),
    INDEX idx_enigma (enigma_id),
    INDEX idx_data (data_conclusao DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de enigmas (referência)
CREATE TABLE IF NOT EXISTS enigmas (
    id VARCHAR(50) PRIMARY KEY,
    categoria VARCHAR(50) NOT NULL,
    dificuldade ENUM('facil', 'medio', 'dificil') NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    pontos INT NOT NULL,
    
    INDEX idx_categoria (categoria),
    INDEX idx_dificuldade (dificuldade)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Inserir dados dos enigmas
INSERT INTO enigmas (id, categoria, dificuldade, titulo, descricao, pontos) VALUES
('cantos-facil', 'Cantos das Profundezas', 'facil', 'A Porta Secreta', 'Enigma sobre respiração nas profundezas do castelo', 10),
('cantos-medio', 'Cantos das Profundezas', 'medio', 'O Espelho das Almas', 'Enigma sobre buracos no salão principal', 20),
('cantos-dificil', 'Cantos das Profundezas', 'dificil', 'O Guardião das Profundezas', 'Enigma sobre mapas no ponto mais profundo', 30),
('rosa-facil', 'Sociedade Rosa Negra', 'facil', 'O Jardim Secreto', 'Enigma sobre garrafas no jardim', 10),
('rosa-medio', 'Sociedade Rosa Negra', 'medio', 'O Salão dos Membros', 'Enigma sobre teclados no salão secreto', 20),
('rosa-dificil', 'Sociedade Rosa Negra', 'dificil', 'A Iniciação Final', 'Enigma sobre toalhas para aceitação na sociedade', 30),
('raizes-facil', 'Entre Raízes e Reflexos', 'facil', 'O Lago Espelhado', 'Enigma sobre reflexos no lago cristalino', 10),
('raizes-medio', 'Entre Raízes e Reflexos', 'medio', 'A Árvore da Sabedoria', 'Enigma sobre ecos na floresta', 20),
('raizes-dificil', 'Entre Raízes e Reflexos', 'dificil', 'O Enigma do Ancião', 'Enigma sobre velas no coração da floresta', 30);

-- View para ranking (opcional, mas útil)
CREATE OR REPLACE VIEW vw_ranking AS
SELECT 
    u.id,
    u.username,
    u.email,
    u.total_pontos,
    u.enigmas_resolvidos,
    u.data_cadastro,
    u.ultimo_acesso,
    COUNT(p.id) as total_enigmas_concluidos,
    COALESCE(SUM(p.pontos), 0) as pontos_verificados
FROM usuarios u
LEFT JOIN progresso p ON u.id = p.usuario_id
GROUP BY u.id, u.username, u.email, u.total_pontos, u.enigmas_resolvidos, u.data_cadastro, u.ultimo_acesso
ORDER BY u.total_pontos DESC, u.enigmas_resolvidos DESC;

-- =============================================
-- Dados de exemplo (opcional - remova em produção)
-- =============================================
-- INSERT INTO usuarios (username, email, total_pontos, enigmas_resolvidos) VALUES
-- ('vampiro_mestre', 'mestre@magnie.com', 270, 9),
-- ('desvendador_sombras', 'sombras@magnie.com', 180, 6),
-- ('explorador_noturno', 'noturno@magnie.com', 90, 3);

-- =============================================
-- Consultas úteis
-- =============================================
-- Top 10 ranking:
-- SELECT * FROM vw_ranking LIMIT 10;
--
-- Progresso de um usuário:
-- SELECT e.titulo, e.pontos, p.data_conclusao 
-- FROM progresso p 
-- JOIN enigmas e ON p.enigma_id = e.id 
-- WHERE p.usuario_id = 1;
--
-- Estatísticas gerais:
-- SELECT 
--     COUNT(*) as total_usuarios,
--     SUM(total_pontos) as total_pontos_sistema,
--     AVG(total_pontos) as media_pontos,
--     MAX(total_pontos) as maior_pontuacao
-- FROM usuarios;
