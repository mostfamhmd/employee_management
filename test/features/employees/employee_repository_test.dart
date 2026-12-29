import 'dart:convert';

import 'package:employee_management/core/network/api_client.dart';
import 'package:employee_management/core/network/api_exception.dart';
import 'package:employee_management/features/employees/models/employee.dart';
import 'package:employee_management/features/employees/models/employee_status.dart';
import 'package:employee_management/features/employees/repositories/employee_repository_impl.dart';
import 'package:employee_management/features/employees/services/employee_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const _json = {
  'id': '1',
  'name': 'Sara Ali',
  'email': 'sara@example.com',
  'department': 'HR',
  'status': 'active',
};

EmployeeRepositoryImpl _repository(MockClientHandler handler) =>
    EmployeeRepositoryImpl(
      EmployeeService(
        ApiClient(client: MockClient(handler), baseUrl: 'https://api.test'),
      ),
    );

void main() {
  test('getEmployees maps JSON to models', () async {
    final repository = _repository((request) async {
      expect(request.url.toString(), 'https://api.test/employees');
      return http.Response(jsonEncode([_json]), 200);
    });

    final employees = await repository.getEmployees();

    expect(employees.single.name, 'Sara Ali');
    expect(employees.single.status, EmployeeStatus.active);
  });

  test('updateEmployee sends the id in the URL, not the body', () async {
    final repository = _repository((request) async {
      expect(request.method, 'PUT');
      expect(request.url.path, '/employees/1');
      expect(jsonDecode(request.body), isNot(contains('id')));
      return http.Response(jsonEncode(_json), 200);
    });

    await repository.updateEmployee('1', Employee.fromJson(_json));
  });

  test('a failed request becomes an ApiException', () {
    final repository = _repository((_) async => http.Response('', 500));

    expect(
      repository.getEmployees(),
      throwsA(isA<ApiException>().having((e) => e.statusCode, 'status', 500)),
    );
  });
}
