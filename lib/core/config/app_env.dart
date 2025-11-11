import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'app_config.dart';

class AppEnv {
  Future<void> initialize({String? flavor}) async {
    GetIt.I<AppConfig>().initialize(
      appName: 'DEV',
      flavorName: flavor ?? Environment.dev,
      baseUrl: "https://pixabay.com/api",
    );
  }
}
