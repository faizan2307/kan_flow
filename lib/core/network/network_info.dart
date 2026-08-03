import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

/*
 Checks device network connectivity status
 Used to implement offline-first strategy:
 - If online: use remote data source (Firebase)
 - If offline: use local cache (Hive)
 */

abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo{
  final  InternetConnection connectionChecker;

  const NetworkInfoImpl({required this.connectionChecker});
  @override
  Future<bool> get isConnected => connectionChecker.hasInternetAccess;

}