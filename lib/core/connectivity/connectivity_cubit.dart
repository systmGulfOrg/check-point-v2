import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

import 'package:check_point_v2/core/app/app_config.dart';
import 'package:check_point_v2/core/bloc/safe_cubit.dart';
import 'package:check_point_v2/core/database/app_database.dart';
import 'connectivity_state.dart';

class ConnectivityCubit extends SafeCubit<ConnectivityState> {
  final Connectivity connectivity;
  final AppDatabase database;
  final Dio probeDio;

  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  StreamSubscription<List<PendingAttendanceTableData>>? _pendingSubscription;
  Timer? _retryTimer;
  void Function()? onOnlineRestored;

  List<ConnectivityResult> _lastResults = [];

  bool get hasNetworkInterface =>
      _lastResults.isEmpty ||
      _lastResults.any((r) => r != ConnectivityResult.none);

  ConnectivityCubit({
    Connectivity? connectivity,
    required this.database,
    Dio? probeDio,
  }) : connectivity = connectivity ?? Connectivity(),
       probeDio =
           probeDio ??
           Dio(
             BaseOptions(
               connectTimeout: const Duration(seconds: 8),
               receiveTimeout: const Duration(seconds: 8),
               sendTimeout: const Duration(seconds: 8),
             ),
           ),
       super(const ConnectivityState()) {
    _init();
  }

  void _init() {
    _pendingSubscription =
        (database.select(database.pendingAttendanceTable)
              ..where((tbl) => tbl.status.equals('queued')))
            .watch()
            .listen((records) {
              safeEmit(state.copyWith(pendingCount: records.length));
            });

    _connectivitySubscription = connectivity.onConnectivityChanged.listen((
      results,
    ) {
      checkConnectivity(results);
    });

    checkConnectivity();
  }

  Future<void> checkConnectivity([List<ConnectivityResult>? results]) async {
    final currentResults = results ?? await connectivity.checkConnectivity();
    _lastResults = currentResults;
    final hasInterface = currentResults.any(
      (r) => r != ConnectivityResult.none,
    );

    if (!hasInterface) {
      _stopRetryTimer();
      _updateOnlineStatus(false);
      return;
    }

    safeEmit(state.copyWith(isChecking: true));
    final isReachable = await _probeServer();
    safeEmit(state.copyWith(isChecking: false));
    _updateOnlineStatus(isReachable);

    if (!isReachable) {
      _startRetryTimer();
    } else {
      _stopRetryTimer();
    }
  }

  void _startRetryTimer() {
    _retryTimer?.cancel();
    _retryTimer = Timer.periodic(const Duration(seconds: 15), (_) async {
      final isReachable = await _probeServer();
      if (isReachable) {
        _stopRetryTimer();
        _updateOnlineStatus(true);
      }
    });
  }

  void _stopRetryTimer() {
    _retryTimer?.cancel();
    _retryTimer = null;
  }

  void markOnline() {
    _stopRetryTimer();
    _updateOnlineStatus(true);
  }

  void markOffline() {
    _updateOnlineStatus(false);
    if (hasNetworkInterface) {
      _startRetryTimer();
    }
  }

  Future<bool> _probeServer() async {
    try {
      final probeUrl = '${AppConfig.baseUrl}/health/live';
      final response = await probeDio.get(probeUrl);
      return (response.statusCode ?? 0) >= 200 &&
          (response.statusCode ?? 0) < 400;
    } catch (_) {
      // Secondary check: internet lookup with fallback hosts
      for (final host in ['google.com', 'cloudflare.com', '1.1.1.1']) {
        try {
          final result = await InternetAddress.lookup(
            host,
          ).timeout(const Duration(seconds: 4));
          if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
            return true;
          }
        } catch (_) {}
      }
      return false;
    }
  }

  void _updateOnlineStatus(bool online) {
    final wasOffline = !state.isOnline;
    final didEmit = safeEmit(state.copyWith(isOnline: online));

    if (didEmit && wasOffline && online) {
      onOnlineRestored?.call();
    }
  }

  @override
  Future<void> close() {
    _stopRetryTimer();
    _connectivitySubscription?.cancel();
    _pendingSubscription?.cancel();
    return super.close();
  }
}
