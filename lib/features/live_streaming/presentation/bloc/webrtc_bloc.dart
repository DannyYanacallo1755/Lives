import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import '../../../../core/constants/webrtc_constants.dart';
import '../../../../core/utils/logger.dart';
import '../../../../services/webrtc_service.dart';
import 'webrtc_event.dart';
import 'webrtc_state.dart';

/// WebRTC BLoC
/// 
/// Maneja el ciclo de vida de la conexión WebRTC y el streaming
class WebRTCBloc extends Bloc<WebRTCEvent, WebRTCState> {
  final WebRTCService webrtcService;

  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  RTCVideoRenderer? _localRenderer;
  Timer? _statsTimer;
  int _iceCandidateCount = 0;

  WebRTCBloc({
    required this.webrtcService,
  }) : super(const WebRTCInitial()) {
    on<InitializeWebRTCEvent>(_onInitializeWebRTC);
    on<SetupMediaEvent>(_onSetupMedia);
    on<StartStreamingEvent>(_onStartStreaming);
    on<SendIceCandidateEvent>(_onSendIceCandidate);
    on<UpdateStreamStatsEvent>(_onUpdateStreamStats);
    on<StopStreamingEvent>(_onStopStreaming);
    on<SwitchCameraEvent>(_onSwitchCamera);
    on<ToggleAudioEvent>(_onToggleAudio);
    on<ToggleVideoEvent>(_onToggleVideo);
  }

  /// Inicializar WebRTC
  Future<void> _onInitializeWebRTC(
    InitializeWebRTCEvent event,
    Emitter<WebRTCState> emit,
  ) async {
    emit(const WebRTCLoading());

    AppLogger.i('📱 Initializing WebRTC');

    try {
      // 1. Obtener servidores ICE
      final iceServers = await webrtcService.getIceServers();
      AppLogger.i('✅ Got ${iceServers.length} ICE servers');

      // 2. Crear PeerConnection (con opción de forzar relay si es necesario)
      _peerConnection = await webrtcService.createPeerConnectionWithIce(
        iceServers,
        forceRelay: WebRTCConstants.forceRelayOnly,
      );
      AppLogger.i('✅ Peer connection created');

      emit(WebRTCInitialized(
        iceServers: iceServers,
        peerConnection: _peerConnection!,
      ));
    } catch (e) {
      AppLogger.e('❌ Failed to initialize WebRTC', e);
      emit(WebRTCError(message: e.toString()));
    }
  }

  /// Configurar cámara y micrófono
  Future<void> _onSetupMedia(
    SetupMediaEvent event,
    Emitter<WebRTCState> emit,
  ) async {
    emit(const WebRTCLoading());

    AppLogger.i('📱 Setting up media: ${event.width}x${event.height}@${event.frameRate}fps');

    try {
      // 1. Setup local media (cámara + micrófono)
      _localStream = await webrtcService.setupLocalMedia(
        width: event.width,
        height: event.height,
        frameRate: event.frameRate,
        facingMode: event.facingMode,
      );

      // 2. Initialize renderer
      final renderer = RTCVideoRenderer();
      await renderer.initialize();
      renderer.srcObject = _localStream;
      _localRenderer = renderer;

      // 3. Add tracks to peer connection
      if (_peerConnection != null) {
        _localStream!.getTracks().forEach((track) {
          _peerConnection!.addTrack(track, _localStream!);
        });
      }

      AppLogger.i('✅ Media setup complete');
      emit(MediaSetupComplete(localStream: _localStream!, localRenderer: renderer));
    } catch (e) {
      AppLogger.e('❌ Failed to setup media', e);
      emit(WebRTCError(message: e.toString()));
    }
  }

  /// Iniciar streaming
  Future<void> _onStartStreaming(
    StartStreamingEvent event,
    Emitter<WebRTCState> emit,
  ) async {
    if (_peerConnection == null || _localStream == null || _localRenderer == null) {
      AppLogger.e('❌ Cannot start streaming - WebRTC not initialized');
      emit(const WebRTCError(message: 'WebRTC no está inicializado'));
      return;
    }

    emit(const WebRTCLoading());

    AppLogger.i('📱 Starting stream - ID: ${event.streamId}, Key: ${event.streamKey}');
    AppLogger.i('📊 Local stream tracks: ${_localStream!.getTracks().length}');

    try {
      // 1. Setup ICE candidate callback
      _setupIceCandidateHandler(event.streamId);

      // 2. Create SDP offer
      final offer = await webrtcService.createOffer(_peerConnection!);
      AppLogger.i('✅ SDP offer created');
      AppLogger.i('📝 SDP type: ${offer.type}');

      // 3. Send offer to backend
      final answer = await webrtcService.sendOffer(
        streamId: event.streamId,
        streamKey: event.streamKey,
        sdpOffer: offer.sdp!,
      );
      AppLogger.i('✅ Got SDP answer from backend');
      AppLogger.i('📝 SDP answer type: ${answer.type}');

      // 4. Set remote description
      await _peerConnection!.setRemoteDescription(answer);
      AppLogger.i('✅ Remote description set');

      // Log current connection states
      AppLogger.i('🔌 Connection state: ${_peerConnection!.connectionState}');
      AppLogger.i('🧊 ICE connection state: ${_peerConnection!.iceConnectionState}');
      AppLogger.i('📶 Signaling state: ${_peerConnection!.signalingState}');

      // 5. Start stats timer
      _startStatsTimer();

      AppLogger.i('✅ Streaming started successfully');
      emit(StreamingActive(
        streamId: event.streamId,
        streamKey: event.streamKey,
        localStream: _localStream!,
        localRenderer: _localRenderer!,
        peerConnection: _peerConnection!,
      ));
    } catch (e) {
      AppLogger.e('❌ Failed to start streaming', e);
      emit(WebRTCError(message: e.toString()));
    }
  }

  /// Enviar ICE candidate
  Future<void> _onSendIceCandidate(
    SendIceCandidateEvent event,
    Emitter<WebRTCState> emit,
  ) async {
    try {
      await webrtcService.sendIceCandidate(
        streamId: event.streamId,
        candidate: event.candidate,
      );
    } catch (e) {
      // No es crítico si falla
      AppLogger.w('⚠️ Failed to send ICE candidate to backend (non-critical)', e);
    }
  }

  /// Actualizar estadísticas del stream
  Future<void> _onUpdateStreamStats(
    UpdateStreamStatsEvent event,
    Emitter<WebRTCState> emit,
  ) async {
    if (_peerConnection == null || state is! StreamingActive) {
      AppLogger.w('⚠️ Cannot update stats - peer connection is null or not streaming');
      return;
    }

    try {
      AppLogger.i('📊 Fetching stream stats...');
      final stats = await webrtcService.getStreamStats(_peerConnection!);
      
      AppLogger.i('📊 Stats retrieved successfully - emitting updated state');
      if (state is StreamingActive) {
        emit((state as StreamingActive).copyWith(stats: stats));
      }
    } catch (e) {
      AppLogger.w('⚠️ Failed to get stream stats (non-critical)', e);
    }
  }

  /// Detener streaming
  Future<void> _onStopStreaming(
    StopStreamingEvent event,
    Emitter<WebRTCState> emit,
  ) async {
    emit(const WebRTCLoading());

    AppLogger.i('📱 Stopping stream: ${event.streamId}');

    _stopStatsTimer();

    try {
      // Cerrar conexión WebRTC
      await webrtcService.closeConnection(
        streamId: event.streamId,
        peerConnection: _peerConnection,
        localStream: _localStream,
      );

      // Dispose renderer
      if (_localRenderer != null) {
        await _localRenderer!.dispose();
        _localRenderer = null;
      }

      _peerConnection = null;
      _localStream = null;
      _iceCandidateCount = 0;

      AppLogger.i('✅ Stream stopped successfully');
      emit(const StreamingStopped());
    } catch (e) {
      AppLogger.e('❌ Failed to stop stream', e);
      emit(WebRTCError(message: e.toString()));
    }
  }

  Future<void> _onSwitchCamera(
    SwitchCameraEvent event,
    Emitter<WebRTCState> emit,
  ) async {
    if (_localStream == null) return;

    final videoTrack = _localStream!.getVideoTracks().firstOrNull;
    if (videoTrack != null) {
      await Helper.switchCamera(videoTrack);
      AppLogger.i('Camera switched');
    }
  }

  Future<void> _onToggleAudio(
    ToggleAudioEvent event,
    Emitter<WebRTCState> emit,
  ) async {
    if (_localStream == null || state is! StreamingActive) return;

    final audioTrack = _localStream!.getAudioTracks().firstOrNull;
    if (audioTrack != null) {
      final newEnabled = !audioTrack.enabled;
      audioTrack.enabled = newEnabled;
      
      emit((state as StreamingActive).copyWith(audioEnabled: newEnabled));
      AppLogger.i('Audio ${newEnabled ? 'enabled' : 'disabled'}');
    }
  }

  Future<void> _onToggleVideo(
    ToggleVideoEvent event,
    Emitter<WebRTCState> emit,
  ) async {
    if (_localStream == null || state is! StreamingActive) return;

    final videoTrack = _localStream!.getVideoTracks().firstOrNull;
    if (videoTrack != null) {
      final newEnabled = !videoTrack.enabled;
      videoTrack.enabled = newEnabled;
      
      emit((state as StreamingActive).copyWith(videoEnabled: newEnabled));
      AppLogger.i('Video ${newEnabled ? 'enabled' : 'disabled'}');
    }
  }

  /// Setup ICE candidate handler
  void _setupIceCandidateHandler(String streamId) {
    _iceCandidateCount = 0; // Reset counter
    _peerConnection?.onIceCandidate = (candidate) {
      if (candidate.candidate != null) {
        _iceCandidateCount++;
        AppLogger.i('🧊 ICE Candidate #$_iceCandidateCount generated: ${candidate.candidate?.substring(0, 50)}...');
        add(SendIceCandidateEvent(
          streamId: streamId,
          candidate: candidate,
        ));
      } else {
        AppLogger.i('✅ ICE gathering complete. Total candidates: $_iceCandidateCount');
      }
    };
  }

  /// Start periodic stats updates
  void _startStatsTimer() {
    _statsTimer?.cancel();
    AppLogger.i('⏱️ Starting stats timer (every 2 seconds)');
    _statsTimer = Timer.periodic(
      const Duration(seconds: 2),
      (_) {
        AppLogger.i('⏱️ Stats timer tick - requesting stats update');
        add(const UpdateStreamStatsEvent());
      },
    );
  }

  /// Stop stats timer
  void _stopStatsTimer() {
    AppLogger.i('⏱️ Stopping stats timer');
    _statsTimer?.cancel();
    _statsTimer = null;
  }

  @override
  Future<void> close() {
    _stopStatsTimer();
    return super.close();
  }
}
