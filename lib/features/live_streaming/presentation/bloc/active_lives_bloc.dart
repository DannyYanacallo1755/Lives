import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/logger.dart';
import '../../../../services/live_stream_service.dart';
import 'active_lives_event.dart';
import 'active_lives_state.dart';

/// BLoC para manejar la lista de lives activos
/// 
/// Funcionalidades:
/// - Carga inicial de lives
/// - Pull to refresh
/// - Paginación infinita
class ActiveLivesBloc extends Bloc<ActiveLivesEvent, ActiveLivesState> {
  final LiveStreamService _liveStreamService;
  static const int _pageSize = 20;

  ActiveLivesBloc({
    required LiveStreamService liveStreamService,
  })  : _liveStreamService = liveStreamService,
        super(const ActiveLivesInitial()) {
    on<LoadActiveLivesEvent>(_onLoadActiveLives);
    on<RefreshActiveLivesEvent>(_onRefreshActiveLives);
    on<LoadMoreActiveLivesEvent>(_onLoadMoreActiveLives);
  }

  /// Carga inicial de lives activos
  Future<void> _onLoadActiveLives(
    LoadActiveLivesEvent event,
    Emitter<ActiveLivesState> emit,
  ) async {
    emit(const ActiveLivesLoading());

    try {
      AppLogger.i('📱 Loading active lives - page: ${event.page}, size: ${event.size}');

      final response = await _liveStreamService.getStreams(
        page: event.page,
        size: event.size,
      );

      AppLogger.i('✅ Loaded ${response.items.length} lives (total: ${response.totalElements})');

      emit(ActiveLivesLoaded(
        liveStreams: response.items,
        currentPage: response.page,
        totalPages: response.totalPages,
        totalElements: response.totalElements,
        hasMore: response.hasNextPage,
      ));
    } catch (e) {
      AppLogger.e('❌ Error loading active lives', e);
      emit(ActiveLivesError(message: e.toString()));
    }
  }

  /// Refrescar lista (pull to refresh)
  Future<void> _onRefreshActiveLives(
    RefreshActiveLivesEvent event,
    Emitter<ActiveLivesState> emit,
  ) async {
    try {
      AppLogger.i('🔄 Refreshing active lives');

      final response = await _liveStreamService.getStreams(
        page: 0,
        size: _pageSize,
      );

      AppLogger.i('✅ Refreshed ${response.items.length} lives');

      emit(ActiveLivesLoaded(
        liveStreams: response.items,
        currentPage: response.page,
        totalPages: response.totalPages,
        totalElements: response.totalElements,
        hasMore: response.hasNextPage,
      ));
    } catch (e) {
      AppLogger.e('❌ Error refreshing active lives', e);
      // En caso de error en refresh, mantener el estado actual si existe
      if (state is ActiveLivesLoaded) {
        // Podrías mostrar un SnackBar aquí
      } else {
        emit(ActiveLivesError(message: e.toString()));
      }
    }
  }

  /// Cargar más lives (paginación)
  Future<void> _onLoadMoreActiveLives(
    LoadMoreActiveLivesEvent event,
    Emitter<ActiveLivesState> emit,
  ) async {
    final currentState = state;
    if (currentState is! ActiveLivesLoaded) return;
    if (!currentState.hasMore) return;
    if (currentState.isLoadingMore) return;

    // Mostrar indicador de "cargando más"
    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      AppLogger.i('📱 Loading more lives - page: $nextPage');

      final response = await _liveStreamService.getStreams(
        page: nextPage,
        size: _pageSize,
      );

      AppLogger.i('✅ Loaded ${response.items.length} more lives');

      emit(ActiveLivesLoaded(
        liveStreams: [...currentState.liveStreams, ...response.items],
        currentPage: response.page,
        totalPages: response.totalPages,
        totalElements: response.totalElements,
        hasMore: response.hasNextPage,
        isLoadingMore: false,
      ));
    } catch (e) {
      AppLogger.e('❌ Error loading more lives', e);
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }
}
