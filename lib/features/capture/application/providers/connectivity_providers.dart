import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ConnectivityStatus { online, offline }

final connectivityStatusProvider = StreamProvider<ConnectivityStatus>((ref) {
  final connectivity = Connectivity();

  return connectivity.onConnectivityChanged.map((result) {
    final hasNet =
        result == ConnectivityResult.mobile ||
        result == ConnectivityResult.wifi ||
        result == ConnectivityResult.ethernet;

    return hasNet ? ConnectivityStatus.online : ConnectivityStatus.offline;
  });
});
