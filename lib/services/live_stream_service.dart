import 'package:dio/dio.dart';
import '../core/constants/api_constants.dart';
import '../core/utils/logger.dart';
import '../models/live_stream.dart';
import '../models/paginated_response.dart';

/// Live Stream Service
/// 
/// Maneja todas las llamadas HTTP relacionadas con streams
class LiveStreamService {
  final Dio _dio;

  LiveStreamService(this._dio);

  /// Crear un nuevo live stream
  Future<LiveStream> createLiveStream({
    required String title,
    String? description,
  }) async {
    try {
      AppLogger.i('📡 Creating live stream: $title');

      final response = await _dio.post(
        ApiConstants.createStream(),
        data: {
          'title': title,
          if (description != null) 'description': description,
        },
      );

      AppLogger.i('✅ Live stream created successfully');
      return LiveStream.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      AppLogger.e('❌ Error creating live stream', e);
      throw _handleError(e);
    } catch (e) {
      AppLogger.e('❌ Unexpected error', e);
      rethrow;
    }
  }

  /// Obtener un live stream por ID
  Future<LiveStream> getLiveStream(String streamId) async {
    try {
      AppLogger.i('📡 Getting live stream: $streamId');

      final response = await _dio.get(
        ApiConstants.getStream(streamId),
      );

      AppLogger.i('✅ Live stream retrieved');
      return LiveStream.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      AppLogger.e('❌ Error getting live stream', e);
      throw _handleError(e);
    }
  }

  /// Terminar/finalizar un live stream
  Future<void> endLiveStream(String streamId) async {
    try {
      AppLogger.i('📡 Ending live stream: $streamId');

      await _dio.put(
        ApiConstants.endStream(streamId),
      );

      AppLogger.i('✅ Live stream ended');
    } on DioException catch (e) {
      AppLogger.e('❌ Error ending live stream', e);
      throw _handleError(e);
    }
  }

  /// Obtener lista de streams con paginación
  /// 
  /// Endpoint: GET /api/v1/streams?page={page}&size={size}&search={search}&fields={fields}
  /// Solo retorna streams con status "LIVE"
  Future<PaginatedResponse<LiveStream>> getStreams({
    int page = 0,
    int size = 20,
    String? search,
    String? fields,
  }) async {
    try {
      AppLogger.i('📡 Getting LIVE streams - page: $page, size: $size');

      final queryParams = <String, dynamic>{
        'page': page,
        'size': size,
        if (search != null && search.isNotEmpty) 'search': search,
        if (fields != null && fields.isNotEmpty) 'fields': fields,
      };

      final response = await _dio.get(
        ApiConstants.listStreams(),
        queryParameters: queryParams,
      );

      // Parsear respuesta paginada
      final paginatedResponse = PaginatedResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => LiveStream.fromJson(json),
      );

      // Filtrar solo los streams con status "LIVE"
      final liveStreams = paginatedResponse.items
          .where((stream) => stream.status.toUpperCase() == 'LIVE')
          .toList();

      AppLogger.i('✅ Filtered ${liveStreams.length} LIVE streams from ${paginatedResponse.items.length} total');
      
      // Retornar respuesta paginada con items filtrados
      return PaginatedResponse(
        items: liveStreams,
        page: paginatedResponse.page,
        size: paginatedResponse.size,
        totalElements: liveStreams.length,
        totalPages: liveStreams.isEmpty ? 0 : 1,
      );
    } on DioException catch (e) {
      AppLogger.e('❌ Error getting streams', e);
      throw _handleError(e);
    }
  }

  /// Manejo de errores
  Exception _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('⏱️ Tiempo de conexión agotado');
      
      case DioExceptionType.connectionError:
        return Exception('🌐 Sin conexión a internet');
      
      case DioExceptionType.badResponse:
        final message = e.response?.data?['message'] ?? 'Error del servidor';
        return Exception('❌ $message');
      
      default:
        return Exception('❌ ${e.message ?? "Error desconocido"}');
    }
  }
}
