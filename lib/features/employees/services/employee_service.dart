import '../../../core/network/api_client.dart';

/// Knows the employee endpoints and deals only in raw JSON.
class EmployeeService {
  const EmployeeService(this._api);

  static const _path = '/employees';

  final ApiClient _api;

  Future<List<dynamic>> fetchAll() => _api.get(_path);

  Future<Map<String, dynamic>> fetchById(String id) => _api.get('$_path/$id');

  Future<Map<String, dynamic>> create(Map<String, dynamic> body) =>
      _api.post(_path, body);

  Future<Map<String, dynamic>> update(String id, Map<String, dynamic> body) =>
      _api.put('$_path/$id', body);

  Future<void> delete(String id) => _api.delete('$_path/$id');
}
