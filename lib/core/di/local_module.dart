import 'package:injectable/injectable.dart';
import 'package:quantum_fetch/quantum_fetch.dart';

@module
abstract class LocalModule {
  IQuantumFetch quantumFetch(QuantumFetchConfig config) => QuantumFetch(config);
}
