# Kronos Backend Server

Backend HTTP do Kronos Mobile ERP com acesso ao MySQL na nuvem.

## Configuração por ambiente

Use variáveis de ambiente para conectar ao banco:

- `DB_HOST`
- `DB_PORT`
- `DB_USER`
- `DB_PASSWORD`
- `DB_NAME`
- `PORT` (fornecida automaticamente pela maioria dos provedores)
- `API_PREFIX` (opcional, padrão `/v1`)

Exemplo local:

```bash
cd server
dart pub get

$env:DB_HOST="148.72.155.7"
$env:DB_PORT="3306"
$env:DB_USER="bortelli_01"
$env:DB_PASSWORD="sua_senha"
$env:DB_NAME="bortelli_kronos"
$env:API_PREFIX="/v1"

dart run main.dart
```

## Endpoints

- `GET /health`
- `GET /v1/health`
- `POST /v1/auth/login`
- `POST /v1/auth/logout`
- `GET /v1/auth/me`

## Deploy com Docker

Build local:

```bash
cd server
docker build -t kronos-server .
docker run --rm -p 8080:8080 \
	-e DB_HOST=148.72.155.7 \
	-e DB_PORT=3306 \
	-e DB_USER=bortelli_01 \
	-e DB_PASSWORD=sua_senha \
	-e DB_NAME=bortelli_kronos \
	-e API_PREFIX=/v1 \
	kronos-server
```

## Deploy em plataforma cloud (Render/Railway/Fly.io)

1. Crie o serviço apontando para a pasta `server`.
2. Configure build com Dockerfile.
3. Defina as variáveis de ambiente (`DB_*`, `API_PREFIX=/v1`).
4. Faça deploy.
5. Valide: `GET https://SEU_DOMINIO/v1/health`.

## App Flutter

Atualize a base URL em `lib/core/constants/app_constants.dart` para:

```dart
static const String baseUrl = 'https://SEU_DOMINIO/v1';
```
