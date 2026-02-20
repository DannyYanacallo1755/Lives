import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import '../../../../models/live_stream.dart';
import '../bloc/webrtc_bloc.dart';
import '../bloc/webrtc_event.dart';
import '../bloc/webrtc_state.dart';
import '../bloc/live_stream_bloc.dart';
import '../bloc/live_stream_event.dart';
import '../widgets/stream_controls_widget.dart';
import '../widgets/stream_stats_widget.dart';
import 'create_live_stream_page.dart';

/// Live Stream Broadcasting Page
/// 
/// Main page for broadcasting live stream
class LiveStreamBroadcastingPage extends StatefulWidget {
  final LiveStream liveStream;

  const LiveStreamBroadcastingPage({
    super.key,
    required this.liveStream,
  });

  @override
  State<LiveStreamBroadcastingPage> createState() => _LiveStreamBroadcastingPageState();
}

class _LiveStreamBroadcastingPageState extends State<LiveStreamBroadcastingPage> {
  bool _isStreaming = false;
  bool _mediaSetupRequested = false;

  @override
  void initState() {
    super.initState();
    // Don't setup media immediately - wait for WebRTCInitialized state
  }

  void _setupMedia() {
    if (!_mediaSetupRequested) {
      _mediaSetupRequested = true;
      context.read<WebRTCBloc>().add(const SetupMediaEvent(
            width: 1920,
            height: 1080,
            frameRate: 60,
            facingMode: false,
          ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.liveStream.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _showStreamInfo,
          ),
        ],
      ),
      body: BlocConsumer<WebRTCBloc, WebRTCState>(
        listener: (context, state) {
          if (state is WebRTCError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }

          // Setup media when WebRTC is initialized
          if (state is WebRTCInitialized) {
            _setupMedia();
          }

          if (state is StreamingActive) {
            setState(() => _isStreaming = true);
          }

          if (state is StreamingStopped) {
            setState(() => _isStreaming = false);
            // Navigate back to create page
            if (mounted) {
              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              } else {
                // If can't pop, replace with CreateLiveStreamPage
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (_) => const CreateLiveStreamPage(),
                  ),
                );
              }
            }
          }
        },
        builder: (context, state) {
          if (state is WebRTCLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is MediaSetupComplete || state is StreamingActive) {
            final renderer = state is MediaSetupComplete
                ? state.localRenderer
                : (state as StreamingActive).localRenderer;

            final stats = state is StreamingActive ? state.stats : null;

            return Stack(
              children: [
                // Camera Preview
                RTCVideoView(
                  renderer,
                  objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
                ),

                // Stream Stats Overlay
                if (stats != null)
                  Positioned(
                    top: 16,
                    right: 16,
                    child: StreamStatsWidget(stats: stats),
                  ),

                // Stream Controls
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Connection Status Indicator (for debugging)
                        if (state is StreamingActive)
                          Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.7),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Connection: ${state.peerConnection.connectionState?.name ?? "unknown"}',
                                  style: const TextStyle(color: Colors.white, fontSize: 12),
                                ),
                                Text(
                                  'ICE: ${state.peerConnection.iceConnectionState?.name ?? "unknown"}',
                                  style: const TextStyle(color: Colors.white, fontSize: 12),
                                ),
                                if (stats != null && stats.packetsSent > 0)
                                  Text(
                                    '✅ Transmitting: ${stats.packetsSent} packets',
                                    style: const TextStyle(color: Colors.green, fontSize: 12),
                                  )
                                else
                                  const Text(
                                    '⚠️ No packets sent',
                                    style: TextStyle(color: Colors.orange, fontSize: 12),
                                  ),
                              ],
                            ),
                          ),
                        
                        // Stream Controls Widget
                        StreamControlsWidget(
                          isStreaming: _isStreaming,
                          onStartStop: _onStartStopPressed,
                          onSwitchCamera: _onSwitchCamera,
                          onToggleAudio: _onToggleAudio,
                          onToggleVideo: _onToggleVideo,
                          audioEnabled: state is StreamingActive ? state.audioEnabled : true,
                          videoEnabled: state is StreamingActive ? state.videoEnabled : true,
                        ),
                      ],
                    ),
                  ),
                ),

                // Live Indicator
                if (_isStreaming)
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.circle, color: Colors.white, size: 12),
                          SizedBox(width: 6),
                          Text(
                            'LIVE',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          }

          // For StreamingStopped or other states, show loading
          // (navigation will happen via listener)
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }

  void _onStartStopPressed() { 
    if (_isStreaming) {
      // Stop streaming
      context.read<WebRTCBloc>().add(
            StopStreamingEvent(streamId: widget.liveStream.streamId),
          );
      context.read<LiveStreamBloc>().add(
            DeleteLiveStreamEvent(streamId: widget.liveStream.streamId),
          );
    } else {
      // Start streaming
      context.read<WebRTCBloc>().add(
            StartStreamingEvent(
              streamId: widget.liveStream.streamId,
              streamKey: widget.liveStream.streamKey,
            ),
          );
    }
  }

  void _onSwitchCamera() {
    context.read<WebRTCBloc>().add(const SwitchCameraEvent());
  }

  void _onToggleAudio() {
    context.read<WebRTCBloc>().add(const ToggleAudioEvent());
  }

  void _onToggleVideo() {
    context.read<WebRTCBloc>().add(const ToggleVideoEvent());
  }

  void _showStreamInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Stream Information'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('Title', widget.liveStream.title),
            if (widget.liveStream.description != null)
              _buildInfoRow('Description', widget.liveStream.description!),
            _buildInfoRow('Stream ID', widget.liveStream.streamId),
            _buildInfoRow('Stream Key', widget.liveStream.streamKey),
            if (widget.liveStream.hlsUrl != null)
              _buildInfoRow('HLS URL', widget.liveStream.hlsUrl!),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 12),
          ),
          const Divider(),
        ],
      ),
    );
  }
}
