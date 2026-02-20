import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../models/live_stream.dart';
import '../widgets/live_stream_player.dart';

/// Página para ver un live stream individual
class LiveStreamViewerPage extends StatefulWidget {
  final LiveStream liveStream;

  const LiveStreamViewerPage({
    super.key,
    required this.liveStream,
  });

  @override
  State<LiveStreamViewerPage> createState() => _LiveStreamViewerPageState();
}

class _LiveStreamViewerPageState extends State<LiveStreamViewerPage> {
  @override
  void initState() {
    super.initState();
    // Ocultar barra de estado para experiencia inmersiva
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    // Restaurar barra de estado
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Reproductor de video más grande
            SizedBox(
              height: screenHeight * 0.4, // 40% de la altura de la pantalla
              width: double.infinity,
              child: widget.liveStream.hlsUrl != null
                  ? LiveStreamPlayer(
                      hlsUrl: widget.liveStream.hlsUrl!,
                      autoPlay: true,
                      showControls: true,
                    )
                  : _buildNoVideo(),
            ),
            // Información del stream
            Expanded(
              child: Container(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: _buildStreamInfo(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoVideo() {
    return Container(
      color: Colors.black,
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.videocam_off, size: 48, color: Colors.white70),
            SizedBox(height: 16),
            Text(
              'Stream no disponible',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStreamInfo() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.liveStream.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildLiveBadge(),
                const SizedBox(width: 12),
                if (widget.liveStream.startedAt != null) _buildDuration(),
              ],
            ),
            if (widget.liveStream.description != null) ...[
              const SizedBox(height: 24),
              Text(
                'Descripción',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.liveStream.description!,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
            const SizedBox(height: 24),
            Text(
              'Información técnica',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            _buildInfoRow('Stream ID', widget.liveStream.streamId),
            const SizedBox(height: 8),
            _buildInfoRow('Stream Key', widget.liveStream.streamKey),
            const SizedBox(height: 8),
            _buildInfoRow('Estado', widget.liveStream.status),
            if (widget.liveStream.hlsUrl != null) ...[
              const SizedBox(height: 8),
              _buildInfoRow('HLS URL', widget.liveStream.hlsUrl!, maxLines: 2),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLiveBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 8, color: Colors.white),
          SizedBox(width: 6),
          Text(
            'EN VIVO',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDuration() {
    final duration = DateTime.now().difference(widget.liveStream.startedAt!);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.access_time, size: 14, color: Colors.grey[700]),
          const SizedBox(width: 6),
          Text(
            _formatDuration(duration),
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {int maxLines = 1}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 13,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  String _formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes}m';
    } else {
      return 'Ahora';
    }
  }
}
