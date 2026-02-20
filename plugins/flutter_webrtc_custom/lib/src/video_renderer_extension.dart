import 'package:webrtc_interface/webrtc_interface.dart';
import 'native/rtc_video_renderer_impl.dart' as impl;

extension VideoRendererExtension on impl.RTCVideoRenderer {
  RTCVideoValue get videoValue => value;
}

abstract class AudioControl {
  Future<void> setVolume(double volume);
}
