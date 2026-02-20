import 'package:equatable/equatable.dart';
import '../../../../models/live_stream.dart';

/// Estados para el BLoC de Active Lives
abstract class ActiveLivesState extends Equatable {
  const ActiveLivesState();

  @override
  List<Object?> get props => [];
}

/// Estado inicial
class ActiveLivesInitial extends ActiveLivesState {
  const ActiveLivesInitial();
}

/// Cargando lives activos (primera carga)
class ActiveLivesLoading extends ActiveLivesState {
  const ActiveLivesLoading();
}

/// Lives activos cargados exitosamente
class ActiveLivesLoaded extends ActiveLivesState {
  final List<LiveStream> liveStreams;
  final int currentPage;
  final int totalPages;
  final int totalElements;
  final bool hasMore;
  final bool isLoadingMore;

  const ActiveLivesLoaded({
    required this.liveStreams,
    required this.currentPage,
    required this.totalPages,
    required this.totalElements,
    this.hasMore = false,
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [
        liveStreams,
        currentPage,
        totalPages,
        totalElements,
        hasMore,
        isLoadingMore,
      ];

  ActiveLivesLoaded copyWith({
    List<LiveStream>? liveStreams,
    int? currentPage,
    int? totalPages,
    int? totalElements,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return ActiveLivesLoaded(
      liveStreams: liveStreams ?? this.liveStreams,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalElements: totalElements ?? this.totalElements,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

/// Error al cargar lives activos
class ActiveLivesError extends ActiveLivesState {
  final String message;

  const ActiveLivesError({required this.message});

  @override
  List<Object?> get props => [message];
}
