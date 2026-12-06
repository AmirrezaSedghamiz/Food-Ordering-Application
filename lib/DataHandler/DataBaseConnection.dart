import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:postgres/postgres.dart';

Future<void> executeQuery(String filePath) async {
  final query = await rootBundle.loadString(filePath);

  final connection = await Connection.open(
      Endpoint(
        host: dotenv.env['DB_HOST'] ?? 'localhost',
        port: int.tryParse(dotenv.env['DB_PORT'] ?? '5432') ?? 5432,
        database: dotenv.env['DB_NAME'] ?? '',
        username: dotenv.env['DB_USER'] ?? '',
        password: dotenv.env['DB_PASSWORD'] ?? '',
      ),
      settings: const ConnectionSettings(
        sslMode: SslMode.require,
      ));

  try {
    connection;
    print('Connected to the database.');

    // Example query
    List<List<dynamic>> results = await connection.execute(query);
    for (var row in results) {
      print('Row: $row');
    }
  } catch (e) {
    print('Error connecting to the database: $e');
  } finally {
    await connection.close();
    print('Connection closed.');
  }
}

