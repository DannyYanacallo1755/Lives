import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/logger.dart';
import '../../../../injection_container.dart' as di;
import '../bloc/active_lives_bloc.dart';
import '../bloc/active_lives_event.dart';
import '../bloc/active_lives_state.dart';
import '../widgets/live_stream_card.dart';
import 'live_stream_viewer_page.dart';

/// Página de lista de lives activos
/// 
/// Muestra una lista paginada de streams activos con:
/// - Pull to refresh
/// - Paginación infinita
/// - Búsqueda y filtros
class ActiveLivesPage extends StatelessWidget {
  const ActiveLivesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ActiveLivesBloc(
        liveStreamService: di.sl(),
      )..add(const LoadActiveLivesEvent()),
      child: const _ActiveLivesView(),
    );
  }
}

class _ActiveLivesView extends StatefulWidget {
  const _ActiveLivesView();

  @override
  State<_ActiveLivesView> createState() => _ActiveLivesViewState();
}

class _ActiveLivesViewState extends State<_ActiveLivesView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<ActiveLivesBloc>().add(const LoadMoreActiveLivesEvent());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lives Activos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ActiveLivesBloc>().add(
                    const RefreshActiveLivesEvent(),
                  );
            },
            tooltip: 'Actualizar',
          ),
        ],
      ),
      body: BlocBuilder<ActiveLivesBloc, ActiveLivesState>(
        builder: (context, state) {
          if (state is ActiveLivesLoading) {
            return _buildLoading();
          }

          if (state is ActiveLivesError) {
            return _buildError(context, state.message);
          }

          if (state is ActiveLivesLoaded) {
            if (state.liveStreams.isEmpty) {
              return _buildEmpty();
            }
            return _buildList(context, state);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Cargando lives activos...'),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red.shade300,
            ),
            const SizedBox(height: 16),
            Text(
              'Error al cargar lives',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                context.read<ActiveLivesBloc>().add(
                      const LoadActiveLivesEvent(),
                    );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.live_tv_outlined,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 24),
          Text(
            'No hay lives activos',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Cuando alguien inicie una transmisión,\naparecerá aquí',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, ActiveLivesLoaded state) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<ActiveLivesBloc>().add(const RefreshActiveLivesEvent());
        await Future.delayed(const Duration(milliseconds: 500));
      },
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.circle, size: 12, color: Colors.red.shade600),
                  const SizedBox(width: 8),
                  Text(
                    '${state.totalElements} ${state.totalElements == 1 ? "live activo" : "lives activos"}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final liveStream = state.liveStreams[index];
                return LiveStreamCard(
                  liveStream: liveStream,
                  onTap: () {
                    if (liveStream.hlsUrl != null) {
                      AppLogger.i('🎥 Opening live: ${liveStream.streamId}');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LiveStreamViewerPage(
                            liveStream: liveStream,
                          ),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Este live aún no está disponible'),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    }
                  },
                );
              },
              childCount: state.liveStreams.length,
            ),
          ),
          if (state.isLoadingMore)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 16),
          ),
        ],
      ),
    );
  }
}
