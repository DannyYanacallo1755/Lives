import '../config/environment.dart';

/// WebRTC Configuration Constants
class WebRTCConstants {
  // Private constructor to prevent instantiation
  WebRTCConstants._();
  
  // Video Constraints from environment
  static int get defaultWidth => Environment.defaultVideoWidth;
  static int get defaultHeight => Environment.defaultVideoHeight;
  static int get defaultFrameRate => Environment.defaultFrameRate;
  static int get defaultBitrate => Environment.defaultBitrate;
  
  // Audio Constraints
  static const int audioSampleRate = 48000;
  static const int audioChannels = 2;
  
  // Codecs
  static const String videoCodec = 'H264';
  static const String audioCodec = 'opus';
  
  // SDP Configuration
  static const String sdpSemantics = 'unified-plan';
  
  // ICE Configuration
  static const int iceCandidatePoolSize = 10;
  static const String iceTransportPolicy = 'all'; // 'all' or 'relay'
  
  /// DIAGNÓSTICO: Forzar uso de TURN relay
  /// 
  /// Si tu backend no recibe paquetes pese a que ICE se conecta:
  /// 1. Cambia esto a `true` para forzar relay-only
  /// 2. Si ICE se conecta → El problema era que usaba conexión directa/STUN
  /// 3. Si ICE se queda en "checking" → Tu teléfono no puede llegar al TURN
  /// 
  /// PRODUCCIÓN: Dejar en `false` (más eficiente)
  /// DIAGNÓSTICO BACKEND: Cambiar a `true` temporalmente
  static const bool forceRelayOnly = false; // ⚠️ Cambiar a true si backend no recibe paquetes
  
  // Connection States
  static const List<String> connectedStates = [
    'connected',
    'checking',
    'completed',
  ];
  
  static const List<String> disconnectedStates = [
    'disconnected',
    'failed',
    'closed',
  ];
  
  // Retry Configuration
  static const int maxReconnectAttempts = 3;
  static const Duration reconnectDelay = Duration(seconds: 2);
  
  // Media Constraints
  static Map<String, dynamic> getMediaConstraints({
    int? width,
    int? height,
    int? frameRate,
    bool facingMode = false, // false = back camera, true = front camera
  }) {
    return {
      'audio': {
        'sampleRate': audioSampleRate,
        'channelCount': audioChannels,
        'echoCancellation': true,
        'noiseSuppression': true,
        'autoGainControl': true,
      },
      'video': {
        'mandatory': {
          'minWidth': (width ?? defaultWidth).toString(),
          'minHeight': (height ?? defaultHeight).toString(),
          'minFrameRate': (frameRate ?? defaultFrameRate).toString(),
        },
        'facingMode': facingMode ? 'user' : 'environment',
        'optional': [],
      },
    };
  }
  
  // Offer Options
  static const Map<String, dynamic> offerOptions = {
    'offerToReceiveAudio': false,
    'offerToReceiveVideo': false,
  };
}
