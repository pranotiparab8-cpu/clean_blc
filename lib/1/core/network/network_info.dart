import 'package:internet_connection_checker/internet_connection_checker.dart';

class NetworkInfo {
  final InternetConnectionChecker checker;

  NetworkInfo(this.checker);

  Future<bool> get isConnected => checker.hasConnection;
}