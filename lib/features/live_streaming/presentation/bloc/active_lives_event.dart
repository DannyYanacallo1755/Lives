import 'package:equatable/equatable.dart';

/// Eventos para el BLoC de Active Lives
abstract class ActiveLivesEvent extends Equatable {
  const ActiveLivesEvent();

  @override
  List<Object?> get props => [];
}

/// Cargar lives activos (primera carga)
class LoadActiveLivesEvent extends ActiveLivesEvent {
  final int page;
  final int size;

  const LoadActiveLivesEvent({
    this.page = 0,
    this.size = 20,
  });

  @override
  List<Object?> get props => [page, size];
}

/// Refrescar lives activos (pull to refresh)
class RefreshActiveLivesEvent extends ActiveLivesEvent {
  const RefreshActiveLivesEvent();
}

/// Cargar más lives (paginación)
class LoadMoreActiveLivesEvent extends ActiveLivesEvent {
  const LoadMoreActiveLivesEvent();
}
