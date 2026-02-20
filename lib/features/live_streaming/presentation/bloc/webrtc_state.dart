import 'package:equatable/equatable.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import '../../../../models/stream_stats.dart';
import '../../../../models/ice_server.dart';

/// WebRTC States
abstract class WebRTCState extends Equatable {
  const WebRTCState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class WebRTCInitial extends WebRTCState {
  const WebRTCInitial();
}

/// Loading state
class WebRTCLoading extends WebRTCState {
  const WebRTCLoading();
}

/// WebRTC initialized with configuration
class WebRTCInitialized extends WebRTCState {
  final List<IceServer> iceServers;
  final RTCPeerConnection peerConnection;

  const WebRTCInitialized({
    required this.iceServers,
    required this.peerConnection,
  });

  @override
  List<Object?> get props => [iceServers, peerConnection];
}

/// Media setup complete
class MediaSetupComplete extends WebRTCState {
  final MediaStream localStream;
  final RTCVideoRenderer localRenderer;

  const MediaSetupComplete({
    required this.localStream,
    required this.localRenderer,
  });

  @override
  List<Object?> get props => [localStream, localRenderer];
}

/// Streaming active
class StreamingActive extends WebRTCState {
  final String streamId;
  final String streamKey;
  final MediaStream localStream;
  final RTCVideoRenderer localRenderer;
  final RTCPeerConnection peerConnection;
  final StreamStats? stats;
  final bool audioEnabled;
  final bool videoEnabled;

  const StreamingActive({
    required this.streamId,
    required this.streamKey,
    required this.localStream,
    required this.localRenderer,
    required this.peerConnection,
    this.stats,
    this.audioEnabled = true,
    this.videoEnabled = true,
  });

  @override
  List<Object?> get props => [
        streamId,
        streamKey,
        localStream,
        localRenderer,
        peerConnection,
        stats,
        audioEnabled,
        videoEnabled,
      ];

  /// Copy with method for updating stats or toggles
  StreamingActive copyWith({
    StreamStats? stats,
    bool? audioEnabled,
    bool? videoEnabled,
  }) {
    return StreamingActive(
      streamId: streamId,
      streamKey: streamKey,
      localStream: localStream,
      localRenderer: localRenderer,
      peerConnection: peerConnection,
      stats: stats ?? this.stats,
      audioEnabled: audioEnabled ?? this.audioEnabled,
      videoEnabled: videoEnabled ?? this.videoEnabled,
    );
  }
}

/// ICE candidate sent
class IceCandidateSent extends WebRTCState {
  final int candidateCount;

  const IceCandidateSent({required this.candidateCount});

  @override
  List<Object?> get props => [candidateCount];
}

/// Streaming stopped
class StreamingStopped extends WebRTCState {
  const StreamingStopped();
}

/// Error state
class WebRTCError extends WebRTCState {
  final String message;

  const WebRTCError({required this.message});

  @override
  List<Object?> get props => [message];
}
