import 'package:equatable/equatable.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

/// WebRTC Events
abstract class WebRTCEvent extends Equatable {
  const WebRTCEvent();

  @override
  List<Object?> get props => [];
}

/// Initialize WebRTC connection
class InitializeWebRTCEvent extends WebRTCEvent {
  const InitializeWebRTCEvent();
}

/// Setup camera and microphone
class SetupMediaEvent extends WebRTCEvent {
  final int width;
  final int height;
  final int frameRate;
  final bool facingMode;

  const SetupMediaEvent({
    this.width = 1920,
    this.height = 1080,
    this.frameRate = 60,
    this.facingMode = false,
  });

  @override
  List<Object?> get props => [width, height, frameRate, facingMode];
}

/// Start streaming
class StartStreamingEvent extends WebRTCEvent {
  final String streamId;
  final String streamKey;

  const StartStreamingEvent({
    required this.streamId,
    required this.streamKey,
  });

  @override
  List<Object?> get props => [streamId, streamKey];
}

/// Send ICE candidate (triggered automatically)
class SendIceCandidateEvent extends WebRTCEvent {
  final String streamId;
  final RTCIceCandidate candidate;

  const SendIceCandidateEvent({
    required this.streamId,
    required this.candidate,
  });

  @override
  List<Object?> get props => [streamId, candidate];
}

/// Update stream statistics
class UpdateStreamStatsEvent extends WebRTCEvent {
  const UpdateStreamStatsEvent();
}

/// Stop streaming
class StopStreamingEvent extends WebRTCEvent {
  final String streamId;

  const StopStreamingEvent({required this.streamId});

  @override
  List<Object?> get props => [streamId];
}

/// Switch camera
class SwitchCameraEvent extends WebRTCEvent {
  const SwitchCameraEvent();
}

/// Toggle audio
class ToggleAudioEvent extends WebRTCEvent {
  const ToggleAudioEvent();
}

/// Toggle video
class ToggleVideoEvent extends WebRTCEvent {
  const ToggleVideoEvent();
}
