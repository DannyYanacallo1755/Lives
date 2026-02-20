import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/logger.dart';
import '../../../../services/live_stream_service.dart';
import 'live_stream_event.dart';
import 'live_stream_state.dart';

/// Live Stream BLoC
/// 
/// Maneja el estado de creación y eliminación de live streams
class LiveStreamBloc extends Bloc<LiveStreamEvent, LiveStreamState> {
  final LiveStreamService liveStreamService;

  LiveStreamBloc({
    required this.liveStreamService,
  }) : super(const LiveStreamInitial()) {
    on<CreateLiveStreamEvent>(_onCreateLiveStream);
    on<DeleteLiveStreamEvent>(_onDeleteLiveStream);
    on<LoadCurrentLiveStreamEvent>(_onLoadCurrentLiveStream);
  }

  /// Crear live stream
  Future<void> _onCreateLiveStream(
    CreateLiveStreamEvent event,
    Emitter<LiveStreamState> emit,
  ) async {
    emit(const LiveStreamLoading());

    AppLogger.i('📱 Creating live stream: ${event.title}');

    try {
      final liveStream = await liveStreamService.createLiveStream(
        title: event.title,
        description: event.description,
      );

      AppLogger.i('✅ Live stream created: ${liveStream.streamId}');
      emit(LiveStreamCreated(liveStream: liveStream));
    } catch (e) {
      AppLogger.e('❌ Failed to create live stream', e);
      emit(LiveStreamError(message: e.toString()));
    }
  }

  /// Eliminar live stream
  Future<void> _onDeleteLiveStream(
    DeleteLiveStreamEvent event,
    Emitter<LiveStreamState> emit,
  ) async {
    emit(const LiveStreamLoading());

    AppLogger.i('📱 Ending live stream: ${event.streamId}');

    try {
      await liveStreamService.endLiveStream(event.streamId);

      AppLogger.i('✅ Live stream ended successfully');
      emit(const LiveStreamDeleted());
    } catch (e) {
      AppLogger.e('❌ Failed to end live stream', e);
      emit(LiveStreamError(message: e.toString()));
    }
  }

  /// Cargar live stream actual
  Future<void> _onLoadCurrentLiveStream(
    LoadCurrentLiveStreamEvent event,
    Emitter<LiveStreamState> emit,
  ) async {
    emit(const LiveStreamLoading());

    AppLogger.i('📱 Loading current live stream');

    // Por ahora retorna null, se puede implementar después
    emit(const LiveStreamLoaded(liveStream: null));
  }
}

