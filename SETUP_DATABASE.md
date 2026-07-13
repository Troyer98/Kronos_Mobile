# 🚀 Setup Kronos Mobile - Database Connection

## ✅ Configuração Concluída

### 1. Banco de Dados (Bortelli - bortelli.com.br)
- **Host**: 148.72.155.7
- **Port**: 3306  
- **User**: bortelli_01
- **Password**: bortelli2026
- **Database**: bortelli_kronos

### 2. Arquivos de Configuração Criados

#### `.env` (Credenciais - ⚠️ NÃO COMMITAR)
```
DB_HOST=148.72.155.7
DB_PORT=3306
DB_USER=bortelli_01
DB_PASSWORD=bortelli2026
DB_NAME=bortelli_kronos
```

#### `.env.example` (Template - para versionamento)
Use como referência para variáveis disponíveis.

#### `lib/core/config/database_config.dart`
Classe Dart com as credenciais do banco.

### 3. Backend Server
Criado servidor Dart em `/server` usando:
- **Framework**: Shelf (HTTP minimalista)
- **Driver MySQL**: mysql1

#### Setup Backend
```bash
cd server
dart pub get
dart run main.dart
```

O servidor rodará em: `http://localhost:8080/v1`

#### Endpoints Implementados
- `GET /health` - Health check
- `POST /auth/login` - Login (conecta no banco)
- `POST /auth/logout` - Logout  
- `GET /auth/me` - Dados do usuário

### 4. Configuração do App

#### AppConstants atualizado
- **Dev**: `http://localhost:8080/v1`
- **Prod**: `https://api.kronos.com.br/v1`

## 🔄 Fluxo de Trabalho

### Desenvolvimento Local
```bash
# Terminal 1: Backend
cd server && dart run main.dart

# Terminal 2: App Flutter
flutter run
```

### Verificar Conexão
```bash
curl http://localhost:8080/health
# Resposta: {"status":"ok"}
```

## ⚙️ Próximos Passos

- [ ] Implementar autenticação JWT no backend
- [ ] Validação de senha (hash)
- [ ] Mais endpoints conforme necessário
- [ ] Testes de integração
- [ ] Deploy para produção

## 📋 Estrutura do Banco

Verifique as tabelas existentes em **bortelli_kronos**:
- `usuarios` - Dados de usuários
- Outras tabelas conforme estrutura existente

---

**Última atualização**: 2026-06-11
