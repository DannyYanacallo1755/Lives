import 'package:flutter/material.dart';

/// Stream Controls Widget
/// 
/// Reusable control panel for live streaming
class StreamControlsWidget extends StatelessWidget {
  final bool isStreaming;
  final VoidCallback onStartStop;
  final VoidCallback onSwitchCamera;
  final VoidCallback onToggleAudio;
  final VoidCallback onToggleVideo;
  final bool audioEnabled;
  final bool videoEnabled;

  const StreamControlsWidget({
    super.key,
    required this.isStreaming,
    required this.onStartStop,
    required this.onSwitchCamera,
    required this.onToggleAudio,
    required this.onToggleVideo,
    required this.audioEnabled,
    required this.videoEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Switch Camera Button
        if (!isStreaming)
          _buildControlButton(
            icon: Icons.flip_camera_ios,
            onPressed: onSwitchCamera,
            color: Colors.white,
          ),

        // Toggle Audio Button
        _buildControlButton(
          icon: audioEnabled ? Icons.mic : Icons.mic_off,
          onPressed: onToggleAudio,
          color: audioEnabled ? Colors.white : Colors.red,
        ),

        // Start/Stop Button
        _buildControlButton(
          icon: isStreaming ? Icons.stop : Icons.play_arrow,
          onPressed: onStartStop,
          color: isStreaming ? Colors.red : Colors.green,
          size: 60,
        ),

        // Toggle Video Button
        _buildControlButton(
          icon: videoEnabled ? Icons.videocam : Icons.videocam_off,
          onPressed: onToggleVideo,
          color: videoEnabled ? Colors.white : Colors.red,
        ),

        // Placeholder for symmetry
        if (!isStreaming)
          const SizedBox(width: 48),
      ],
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
    double size = 48,
  }) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black.withOpacity(0.5),
      ),
      child: IconButton(
        icon: Icon(icon),
        onPressed: onPressed,
        color: color,
        iconSize: size * 0.6,
        padding: EdgeInsets.all(size * 0.2),
      ),
    );
  }
}
