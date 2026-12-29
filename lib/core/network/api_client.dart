import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/app_config.dart';
import 'api_exception.dart';

/// Thin HTTP wrapper: builds URLs, encodes and decodes JSON, and turns every
/// failure into an [ApiException]. It knows nothing about any feature.
///
/// `T` is the JSON type the caller expects; anything else is an error.
class ApiClient {
  ApiClient({required this._client, required this._baseUrl});

  static const _headers = {'Content-Type': 'application/json'};

  final http.Client _client;
  final String _baseUrl;

  Future<T> get<T>(String path) => _send<T>(() => _client.get(_uri(path)));

  Future<T> post<T>(String path, Map<String, dynamic> body) => _send<T>(
    () => _client.post(_uri(path), headers: _headers, body: jsonEncode(body)),
  );

  Future<T> put<T>(String path, Map<String, dynamic> body) => _send<T>(
    () => _client.put(_uri(path), headers: _headers, body: jsonEncode(body)),
  );

  Future<void> delete(String path) =>
      _send<Object?>(() => _client.delete(_uri(path)));

  Uri _uri(String path) => Uri.parse('$_baseUrl$path');

  Future<T> _send<T>(Future<http.Response> Function() request) async {
    try {
      final response = await request().timeout(AppConfig.requestTimeout);
      final status = response.statusCode;
      if (status == 404) {
        throw ApiException('Not found.', statusCode: status);
      }
      if (status < 200 || status >= 300) {
        throw ApiException('Request failed ($status).', statusCode: status);
      }
      final data = response.body.isEmpty ? null : jsonDecode(response.body);
      if (data is! T) throw const FormatException('Unexpected JSON type');
      return data;
    } on TimeoutException {
      throw const ApiException('The request timed out.');
    } on http.ClientException {
      throw const ApiException('Could not reach the server.');
    } on FormatException {
      throw const ApiException('The server returned an invalid response.');
    }
  }
}
