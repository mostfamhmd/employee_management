import 'dart:convert';

import 'package:employee_management/core/network/api_client.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// In-memory employees API, so tests exercise every layer above HTTP.
class FakeApi {
  FakeApi([List<Map<String, dynamic>>? employees])
    : employees = employees ?? [sara, omar];

  static const sara = {
    'id': '1',
    'name': 'Sara Ali',
    'email': 'sara@example.com',
    'department': 'Finance',
    'status': 'active',
  };
  static const omar = {
    'id': '2',
    'name': 'Omar Hassan',
    'email': 'omar@example.com',
    'department': 'Engineering',
    'status': 'inactive',
  };

  List<Map<String, dynamic>> employees;
  bool failing = false;

  late final client = ApiClient(
    client: MockClient(_handle),
    baseUrl: 'https://api.test',
  );

  Future<http.Response> _handle(http.Request request) async {
    if (failing) return http.Response('', 500);
    final segments = request.url.pathSegments;
    final id = segments.length > 1 ? segments[1] : null;
    final index = employees.indexWhere((employee) => employee['id'] == id);
    if (id != null && index < 0) return http.Response('', 404);

    switch (request.method) {
      case 'POST':
        final created = {..._body(request), 'id': '${employees.length + 1}'};
        employees = [...employees, created];
        return _json(created);
      case 'PUT':
        final updated = {..._body(request), 'id': id};
        employees = [...employees]..[index] = updated;
        return _json(updated);
      case 'DELETE':
        employees = [...employees]..removeAt(index);
        return _json({});
      default:
        return _json(id == null ? employees : employees[index]);
    }
  }

  Map<String, dynamic> _body(http.Request request) =>
      jsonDecode(request.body) as Map<String, dynamic>;

  http.Response _json(Object body) => http.Response(jsonEncode(body), 200);
}
