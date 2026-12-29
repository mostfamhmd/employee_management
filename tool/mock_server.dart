import 'dart:convert';
import 'dart:io';

/// In-memory REST API for local development. Data resets on restart.
///
/// Run with: `dart run tool/mock_server.dart [port]`
Future<void> main(List<String> args) async {
  final port = args.isEmpty ? 8080 : int.parse(args.first);
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  stdout.writeln('Mock API: http://localhost:$port/employees');

  await for (final request in server) {
    try {
      await _handle(request);
    } on FormatException {
      request.response.statusCode = HttpStatus.badRequest;
    }
    await request.response.close();
  }
}

var _nextId = 1;

final _employees = <String, Map<String, dynamic>>{
  for (final (name, department, status) in [
    ('Sara Ali', 'Human Resources', 'active'),
    ('Omar Hassan', 'Engineering', 'active'),
    ('Mona Adel', 'Marketing', 'inactive'),
    ('Youssef Nabil', 'Engineering', 'active'),
    ('Laila Farouk', 'Finance', 'active'),
    ('Karim Samir', 'Sales', 'inactive'),
    ('Nour Khaled', 'Engineering', 'active'),
    ('Hana Mahmoud', 'Sales', 'active'),
  ])
    '$_nextId': {
      'id': '${_nextId++}',
      'name': name,
      'email': '${name.toLowerCase().replaceAll(' ', '.')}@example.com',
      'department': department,
      'status': status,
    },
};

Future<void> _handle(HttpRequest request) async {
  final response = request.response;
  // Lets the web build call this server from another origin.
  response.headers
    ..set('Access-Control-Allow-Origin', '*')
    ..set('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS')
    ..set('Access-Control-Allow-Headers', 'Content-Type')
    ..contentType = ContentType.json;

  if (request.method == 'OPTIONS') return;

  switch ((request.method, request.uri.pathSegments)) {
    case ('GET', ['employees']):
      response.write(jsonEncode(_employees.values.toList()));
    case ('POST', ['employees']):
      final id = '${_nextId++}';
      _employees[id] = {...await _readBody(request), 'id': id};
      response
        ..statusCode = HttpStatus.created
        ..write(jsonEncode(_employees[id]));
    case ('GET', ['employees', final id]) when _employees.containsKey(id):
      response.write(jsonEncode(_employees[id]));
    case ('PUT', ['employees', final id]) when _employees.containsKey(id):
      _employees[id] = {...await _readBody(request), 'id': id};
      response.write(jsonEncode(_employees[id]));
    case ('DELETE', ['employees', final id]) when _employees.containsKey(id):
      response.write(jsonEncode(_employees.remove(id)));
    default:
      response.statusCode = HttpStatus.notFound;
  }
}

Future<Map<String, dynamic>> _readBody(HttpRequest request) async {
  final body = jsonDecode(await utf8.decodeStream(request));
  if (body is! Map<String, dynamic>) throw const FormatException();
  return body;
}
