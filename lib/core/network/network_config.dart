import 'package:dreemz/core/config/app_config.dart';
import 'package:injectable/injectable.dart';
import 'package:quantum_fetch/quantum_fetch.dart';

@Injectable(as: QuantumFetchConfig)
class AppFetchConfig extends QuantumFetchConfig {
  final AppConfig appConfig;
  AppFetchConfig(this.appConfig);
  @override
  String get baseUrl => appConfig.baseUrl;
  @override
  Future<String?> get token => Future.value(null);
  @override
  JsonResponseNode get successNode => JsonResponseNode(null);
  @override
  String get tokenPrefix => "Bearer ";
  @override
  JsonResponseNode get dataNode => JsonResponseNode(null);
}
