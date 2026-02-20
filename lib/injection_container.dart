import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'services/live_stream_service.dart';
import 'services/webrtc_service.dart';
import 'features/live_streaming/presentation/bloc/live_stream_bloc.dart';
import 'features/live_streaming/presentation/bloc/webrtc_bloc.dart';
import 'core/config/environment.dart';

final sl = GetIt.instance;

/// Inicializa la Inyección de Dependencias
/// 
/// Patrón simple: Services → BLoCs → UI
Future<void> init() async {
  // ============================================
  // Services
  // ============================================

  sl.registerLazySingleton<LiveStreamService>(
    () => LiveStreamService(sl()),
  );

  sl.registerLazySingleton<WebRTCService>(
    () => WebRTCService(sl()),
  );

  // ============================================
  // BLoCs
  // ============================================

  sl.registerFactory(
    () => LiveStreamBloc(
      liveStreamService: sl(),
    ),
  );

  sl.registerFactory(
    () => WebRTCBloc(
      webrtcService: sl(),
    ),
  );

  // ============================================
  // Core - Dio
  // ============================================

  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: Environment.apiBaseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Interceptor para logs (solo en debug)
    if (Environment.isDebug) {
      dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
        ),
      );
    }

    return dio;
  });
}
