// API para salvar pontuações no backend
async function salvarPontuacaoServidor(enigmaId, pontos) {
    const user = Auth.getUser();
    
    if (!user) {
        console.warn('Usuário não logado, pontuação salva apenas localmente');
        return false;
    }
    
    try {
        const response = await fetch('save_score.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                username: user.username,
                email: user.email || '',
                pontos: pontos,
                enigma_id: enigmaId
            })
        });
        
        const data = await response.json();
        
        if (data.error) {
            console.warn('Backend não configurado - pontuação salva apenas localmente:', data.error);
            if (data.error.includes('database') || data.error.includes('MySQL')) {
                console.info('Configure o banco de dados MySQL para habilitar o ranking global. Veja INSTRUCOES.md');
            }
            return false;
        }
        
        console.log('✅ Pontuação salva no servidor com sucesso! Seu score aparecerá no ranking global.');
        return true;
    } catch (error) {
        console.warn('Backend não disponível - sua pontuação foi salva localmente no navegador');
        console.info('Para habilitar o ranking global, configure MySQL conforme INSTRUCOES.md');
        return false;
    }
}
