import 'package:flutter/material.dart';
import '../../../../models/stream_stats.dart';

/// Stream Statistics Widget
/// 
/// Displays real-time streaming statistics
class StreamStatsWidget extends StatelessWidget {
  final StreamStats stats;

  const StreamStatsWidget({
    super.key,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildStatRow(
            'Bitrate',
            '${stats.currentBitrate.toStringAsFixed(0)} kbps',
            Icons.speed,
          ),
          const SizedBox(height: 6),
          _buildStatRow(
            'Packets',
            '${_formatNumber(stats.packetsSent)}',
            Icons.api,
          ),
          const SizedBox(height: 6),
          _buildStatRow(
            'Loss',
            '${stats.packetLossRate.toStringAsFixed(2)}%',
            stats.packetLossRate > 5 ? Icons.warning : Icons.check_circle,
            color: stats.packetLossRate > 5 ? Colors.red : Colors.green,
          ),
          if (stats.rtt != null) ...[
            const SizedBox(height: 6),
            _buildStatRow(
              'RTT',
              '${stats.rtt}ms',
              Icons.timer,
            ),
          ],
          const SizedBox(height: 6),
          _buildStatRow(
            'Status',
            stats.iceConnectionState,
            stats.isConnected ? Icons.link : Icons.link_off,
            color: stats.isConnected ? Colors.green : Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(
    String label,
    String value,
    IconData icon, {
    Color? color,
  }) {
    final effectiveColor = color ?? Colors.white;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: effectiveColor),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                color: effectiveColor,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }
}
