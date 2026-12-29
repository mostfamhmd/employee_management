import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'config/app_config.dart';
import 'network/api_client.dart';

/// App-wide dependencies, registered once at startup.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ApiClient>(
      ApiClient(client: http.Client(), baseUrl: AppConfig.apiBaseUrl),
      permanent: true,
    );
  }
}
