# 🦇 MAGNIE - Enigmas Vampíricos

Bem-vindo ao MAGNIE! Um jogo de enigmas com tema vampírico onde você pode desafiar sua mente e competir no ranking global.

## 📋 Estrutura do Projeto

```
magnie/
├── index.html              # Página inicial
├── cadastro.html           # Página de registro
├── login.html              # Página de login
├── enigmas.html            # Seleção de enigmas
├── ranking.html            # Ranking global
├── sobre.html              # Sobre o projeto
├── style.css               # Estilos globais
├── app.js                  # Lógica de autenticação
├── cantos-facil.html       # Enigma: Cantos das Profundezas - Fácil
├── cantos-medio.html       # Enigma: Cantos das Profundezas - Médio
├── cantos-dificil.html     # Enigma: Cantos das Profundezas - Difícil
├── rosa-facil.html         # Enigma: Sociedade Rosa Negra - Fácil
├── rosa-medio.html         # Enigma: Sociedade Rosa Negra - Médio
├── rosa-dificil.html       # Enigma: Sociedade Rosa Negra - Difícil
├── raizes-facil.html       # Enigma: Entre Raízes e Reflexos - Fácil
├── raizes-medio.html       # Enigma: Entre Raízes e Reflexos - Médio
├── raizes-dificil.html     # Enigma: Entre Raízes e Reflexos - Difícil
├── config.php              # Configuração do banco de dados
├── get_ranking.php         # API: Buscar ranking
├── save_score.php          # API: Salvar pontuação
└── database.sql            # Estrutura do banco de dados
```

## 🎮 Categorias de Enigmas

1. **🌙 Cantos das Profundezas** - Aventure-se nas profundezas escuras
2. **🌹 Sociedade Rosa Negra** - Desvende os mistérios da sociedade secreta
3. **🌳 Entre Raízes e Reflexos** - Navegue entre natureza e ilusão

Cada categoria tem 3 níveis de dificuldade:
- **Fácil**: 10 pontos
- **Médio**: 20 pontos  
- **Difícil**: 30 pontos

## 🚀 Como Executar

### Sem Banco de Dados (Apenas Frontend)

O projeto funciona com armazenamento local (localStorage) sem necessidade de banco de dados. Os pontos ficam salvos apenas no navegador.

1. Abra `index.html` em um servidor web
2. Crie uma conta
3. Comece a resolver enigmas!

### Com Banco de Dados (Ranking Global)

Para habilitar o ranking global com banco de dados MySQL/MariaDB:

#### 1. Configure o Banco de Dados

```bash
# Criar banco de dados
mysql -u root -p
CREATE DATABASE magnie_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE magnie_db;
SOURCE database.sql;
EXIT;
```

#### 2. Configure as Credenciais

Edite o arquivo `config.php` e atualize as credenciais:

```php
define('DB_HOST', 'localhost');
define('DB_USER', 'seu_usuario');
define('DB_PASS', 'sua_senha');
define('DB_NAME', 'magnie_db');
```

#### 3. Servidor PHP

O projeto precisa rodar em um servidor com suporte a PHP (7.4+). Opções:

**Apache/Nginx + PHP:**
- Copie a pasta `magnie` para `/var/www/html/`
- Acesse `http://localhost/magnie/`

**PHP Built-in Server (desenvolvimento):**
```bash
cd magnie
php -S 0.0.0.0:8000
```

**Replit:**
- O projeto já está configurado para rodar automaticamente

## 📊 Sistema de Pontuação

- Os pontos são salvos automaticamente ao completar um enigma
- Cada enigma só pode ser resolvido uma vez por usuário
- O ranking mostra os top 10 jogadores por pontuação total
- Em caso de empate, quem resolveu mais enigmas aparece primeiro

## 🔒 Sistema de Autenticação

O sistema usa autenticação simples baseada em localStorage:
- Não há verificação de senha (projeto educacional)
- Os dados ficam salvos no navegador do usuário
- Para produção, implemente autenticação real

## 🗄️ Estrutura do Banco de Dados

### Tabela: usuarios
- `id`: ID único
- `username`: Nome do usuário (único)
- `email`: Email do usuário
- `total_pontos`: Total de pontos acumulados
- `enigmas_resolvidos`: Número de enigmas completados
- `data_cadastro`: Data de registro
- `ultimo_acesso`: Último acesso

### Tabela: progresso
- `id`: ID único
- `usuario_id`: ID do usuário (FK)
- `enigma_id`: ID do enigma
- `pontos`: Pontos ganhos
- `data_conclusao`: Data de conclusão

### Tabela: enigmas
- `id`: ID do enigma
- `categoria`: Categoria do enigma
- `dificuldade`: Nível (facil, medio, dificil)
- `titulo`: Título do enigma
- `descricao`: Descrição
- `pontos`: Pontuação

## 🎨 Tecnologias

- **Frontend**: HTML5, CSS3, Vanilla JavaScript
- **Backend**: PHP 8.2
- **Banco de Dados**: MySQL/MariaDB
- **Servidor**: Python (SimpleHTTPServer) / PHP Built-in

## 📝 Notas

- Projeto educacional/demonstrativo
- Interface em Português (Brasil)
- Tema visual vampírico/gótico
- Responsivo para mobile e desktop

## 🐛 Solução de Problemas

**Ranking não carrega:**
- Verifique se o banco de dados está configurado
- Confirme as credenciais em `config.php`
- Verifique se o PHP está funcionando

**Enigmas não salvam progresso:**
- Verifique o console do navegador (F12)
- Confirme que o localStorage está habilitado
- Teste em modo anônimo/privado

**Erros de permissão:**
- Verifique permissões dos arquivos PHP
- Configure corretamente o servidor web

## 📄 Licença

Projeto livre para uso educacional.

---

**© 2025 MAGNIE - Todos os direitos reservados**

Redes Sociais:
- 📷 Instagram: [@magnienigma](https://www.instagram.com/magnienigma/)
- 🐦 X (Twitter): [@magnienigma](https://x.com/magnienigma)
