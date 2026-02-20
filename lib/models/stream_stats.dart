import 'package:equatable/equatable.dart';

/// Stream Statistics Model
class StreamStats extends Equatable {
  final int bytesSent;
  final int packetsSent;
  final int packetsLost;
  final double currentBitrate; // kbps
  final String connectionState;
  final String iceConnectionState;
  final int? rtt; // Round-trip time in ms
  final DateTime timestamp;

  const StreamStats({
    required this.bytesSent,
    required this.packetsSent,
    required this.packetsLost,
    required this.currentBitrate,
    required this.connectionState,
    required this.iceConnectionState,
    this.rtt,
    required this.timestamp,
  });

  factory StreamStats.fromWebRTCStats(Map<String, dynamic> stats) {
    return StreamStats(
      bytesSent: stats['bytesSent'] as int? ?? 0,
      packetsSent: stats['packetsSent'] as int? ?? 0,
      packetsLost: stats['packetsLost'] as int? ?? 0,
      currentBitrate: (stats['currentBitrate'] as num?)?.toDouble() ?? 0.0,
      connectionState: stats['connectionState'] as String? ?? 'unknown',
      iceConnectionState: stats['iceConnectionState'] as String? ?? 'unknown',
      rtt: stats['rtt'] as int?,
      timestamp: DateTime.now(),
    );
  }

  @override
  List<Object?> get props => [
        bytesSent,
        packetsSent,
        packetsLost,
        currentBitrate,
        connectionState,
        iceConnectionState,
        rtt,
        timestamp,
      ];

  double get packetLossRate {
    if (packetsSent == 0) return 0.0;
    return (packetsLost / packetsSent) * 100;
  }

  bool get isConnected => iceConnectionState == 'connected' || iceConnectionState == 'completed';
  bool get isDisconnected => iceConnectionState == 'disconnected' || iceConnectionState == 'failed';
}
