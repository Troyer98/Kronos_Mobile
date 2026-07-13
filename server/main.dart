import 'dart:convert';
import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';
import 'package:mysql1/mysql1.dart';

final String dbHost = Platform.environment['DB_HOST'] ?? '148.72.155.7';
final int dbPort = int.tryParse(Platform.environment['DB_PORT'] ?? '3306') ?? 3306;
final String dbUser = Platform.environment['DB_USER'] ?? 'bortelli_01';
final String dbPassword = Platform.environment['DB_PASSWORD'] ?? '';
final String dbName = Platform.environment['DB_NAME'] ?? 'bortelli_kronos';
final int appPort = int.tryParse(Platform.environment['PORT'] ?? '8080') ?? 8080;
final String apiPrefix = Platform.environment['API_PREFIX'] ?? '/v1';

late MySqlConnection connection;

Future<void> main() async {
  // Initialize database connection
  try {
    connection = await MySqlConnection.connect(
      ConnectionSettings(
        host: dbHost,
        port: dbPort,
        user: dbUser,
        password: dbPassword,
        db: dbName,
      ),
    );
    print('✓ Database connected successfully');
  } catch (e) {
    print('✗ Database connection failed: $e');
    exit(1);
  }

  // Create versioned API router
  final api = Router();

  api.get('/health', (Request request) {
    return _jsonResponse({'status': 'ok'});
  });

  api.post('/auth/login', handleLogin);
  api.post('/auth/logout', handleLogout);
  api.get('/auth/me', handleMe);

  // Create root router
  final router = Router();

  // Backward compatibility for simple health checks
  router.get('/health', (Request request) {
    return _jsonResponse({'status': 'ok'});
  });

  router.mount('$apiPrefix/', api.call);

  final handler = const Pipeline()
      .addMiddleware(_corsMiddleware())
      .addMiddleware(logRequests())
      .addHandler(router.call);

  // Start server on all interfaces for cloud deployment
  final server = await shelf_io.serve(handler, InternetAddress.anyIPv4, appPort);
  print('✓ Server running at http://${server.address.host}:${server.port}');
  print('✓ API base path: $apiPrefix');
  print('✓ Connected to: mysql://$dbUser@$dbHost:$dbPort/$dbName');
}

Future<Response> handleLogin(Request request) async {
  try {
    final body = await request.readAsString();
    final json = jsonDecode(body) as Map<String, dynamic>;

    final email = json['email'] as String?;
    final password = json['password'] as String?;

    if (email == null || password == null) {
      return _jsonResponse({'error': 'Missing credentials'}, statusCode: 403);
    }

    // Query database
    final results = await connection.query(
      'SELECT * FROM usuarios WHERE email = ? AND ativo = 1',
      [email],
    );

    if (results.isEmpty) {
      return _jsonResponse({'error': 'User not found'}, statusCode: 403);
    }

    // TODO: Verify password hash
    final user = results.first;

    return _jsonResponse({
      'user': {
        'id': user['id'],
        'name': user['nome'],
        'email': user['email'],
      },
      'token': 'jwt_token_here',
    });
  } catch (e) {
    return _jsonResponse({'error': 'Login failed: $e'}, statusCode: 500);
  }
}

Future<Response> handleLogout(Request request) async {
  return _jsonResponse({'status': 'logged_out'});
}

Future<Response> handleMe(Request request) async {
  // TODO: Verify JWT token from header
  return _jsonResponse({
    'user': {
      'id': 1,
      'name': 'User Name',
      'email': 'user@example.com',
    },
  });
}

Response _jsonResponse(Map<String, dynamic> data, {int statusCode = 200}) {
  return Response(
    statusCode,
    body: jsonEncode(data),
    headers: {'content-type': 'application/json'},
  );
}

Middleware _corsMiddleware() {
  return (Handler innerHandler) {
    return (Request request) async {
      if (request.method == 'OPTIONS') {
        return Response.ok(
          '',
          headers: {
            'access-control-allow-origin': '*',
            'access-control-allow-methods': 'GET, POST, PUT, PATCH, DELETE, OPTIONS',
            'access-control-allow-headers': 'Origin, Content-Type, Authorization',
          },
        );
      }

      final response = await innerHandler(request);
      return response.change(headers: {
        ...response.headers,
        'access-control-allow-origin': '*',
      });
    };
  };
}
