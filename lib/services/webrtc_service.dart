import 'package:dio/dio.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import '../core/constants/api_constants.dart';
import '../core/constants/webrtc_constants.dart';
import '../core/utils/logger.dart';
import '../models/ice_server.dart';
import '../models/stream_stats.dart';

/// WebRTC Service
///
/// Maneja toda la lógica de WebRTC y llamadas HTTP relacionadas
class WebRTCService {
  final Dio _dio;

  WebRTCService(this._dio);

  /// Obtener servidores ICE (STUN/TURN)
  Future<List<IceServer>> getIceServers() async {
    try {
      AppLogger.i('📡 Getting ICE servers');

      final response = await _dio.get(
        ApiConstants.getIceServers(),
      );

      final data = response.data as Map<String, dynamic>;
      final iceServersJson = data['iceServers'] as List<dynamic>;

      final servers = iceServersJson
          .map((e) => IceServer.fromJson(e as Map<String, dynamic>))
          .toList();

      AppLogger.i('✅ Got ${servers.length} ICE servers');
      return servers;
    } on DioException catch (e) {
      AppLogger.e('❌ Error getting ICE servers', e);
      throw _handleError(e);
    }
  }

  /// Crear PeerConnection
  Future<RTCPeerConnection> createPeerConnectionWithIce(
    List<IceServer> iceServers, {
    bool forceRelay = false, // Parámetro para forzar TURN relay
  }) async {
    try {
      AppLogger.i('🔧 Creating peer connection');
      if (forceRelay) {
        AppLogger.w('⚠️ FORCING RELAY-ONLY mode (iceTransportPolicy: relay)');
        AppLogger.w('   This will ONLY use TURN server - no direct connections');
      }

      final configuration = {
        'iceServers': iceServers.map((s) => s.toWebRTCFormat()).toList(),
        'sdpSemantics': 'unified-plan',
        'iceCandidatePoolSize': 10,
        if (forceRelay) 'iceTransportPolicy': 'relay', // CLAVE: Solo usar TURN
      };

      AppLogger.i('📋 Peer connection config: ${configuration.toString()}');

      final pc = await createPeerConnection(configuration);

      // Monitor connection state changes
      pc.onConnectionState = (RTCPeerConnectionState state) {
        AppLogger.i('🔌 Peer Connection State: $state');
        if (state == RTCPeerConnectionState.RTCPeerConnectionStateFailed) {
          AppLogger.e('❌ Peer connection FAILED! Check your backend WebRTC configuration');
          if (forceRelay) {
            AppLogger.e('   RELAY MODE: TURN server may not be reachable or configured correctly');
          }
        } else if (state == RTCPeerConnectionState.RTCPeerConnectionStateConnected) {
          AppLogger.i('✅ Peer connection CONNECTED - Transmission should be active now');
          if (forceRelay) {
            AppLogger.i('   RELAY MODE: Connected through TURN server successfully');
          }
        } else if (state == RTCPeerConnectionState.RTCPeerConnectionStateDisconnected) {
          AppLogger.w('⚠️ Peer connection DISCONNECTED - Connection lost');
        } else if (state == RTCPeerConnectionState.RTCPeerConnectionStateConnecting) {
          AppLogger.i('🔄 Peer connection CONNECTING...');
        }
      };

      // Monitor ICE connection state
      pc.onIceConnectionState = (RTCIceConnectionState state) {
        AppLogger.i('🧊 ICE Connection State: $state');
        if (state == RTCIceConnectionState.RTCIceConnectionStateFailed) {
          AppLogger.e('❌ ICE connection FAILED! Check STUN/TURN servers and network connectivity');
          if (forceRelay) {
            AppLogger.e('   RELAY MODE FAILED: Your device cannot reach the TURN server');
            AppLogger.e('   Check: 1) TURN server URL, 2) Credentials, 3) Firewall/Network');
          }
        } else if (state == RTCIceConnectionState.RTCIceConnectionStateConnected) {
          AppLogger.i('✅ ICE connection CONNECTED - Media path established');
          if (forceRelay) {
            AppLogger.i('   RELAY MODE: All traffic is going through TURN server');
          }
        } else if (state == RTCIceConnectionState.RTCIceConnectionStateChecking) {
          AppLogger.i('🔍 ICE CHECKING connectivity... (this may take a few seconds)');
          if (forceRelay) {
            AppLogger.i('   RELAY MODE: Testing TURN server connection...');
          }
        } else if (state == RTCIceConnectionState.RTCIceConnectionStateCompleted) {
          AppLogger.i('✅ ICE connection COMPLETED successfully');
        } else if (state == RTCIceConnectionState.RTCIceConnectionStateDisconnected) {
          AppLogger.w('⚠️ ICE connection DISCONNECTED');
        }
      };

      // Monitor ICE gathering state
      pc.onIceGatheringState = (RTCIceGatheringState state) {
        AppLogger.i('📡 ICE Gathering State: $state');
      };

      // Monitor signaling state
      pc.onSignalingState = (RTCSignalingState state) {
        AppLogger.i('📶 Signaling State: $state');
      };

      AppLogger.i('✅ Peer connection created with monitoring');
      return pc;
    } catch (e) {
      AppLogger.e('❌ Error creating peer connection', e);
      throw Exception('Error creando conexión WebRTC: $e');
    }
  }

  /// Setup cámara y micrófono
  Future<MediaStream> setupLocalMedia({
    int? width,
    int? height,
    int? frameRate,
    bool facingMode = false,
  }) async {
    try {
      AppLogger.i('📷 Setting up camera and microphone');

      final constraints = WebRTCConstants.getMediaConstraints(
        width: width,
        height: height,
        frameRate: frameRate,
        facingMode: facingMode,
      );

      final stream = await navigator.mediaDevices.getUserMedia(constraints);

      AppLogger.i('✅ Media setup complete');
      return stream;
    } catch (e) {
      AppLogger.e('❌ Error accessing camera/microphone', e);
      throw Exception('Error accediendo a cámara/micrófono: $e');
    }
  }

  /// Crear SDP Offer
  Future<RTCSessionDescription> createOffer(
    RTCPeerConnection peerConnection,
  ) async {
    try {
      AppLogger.i('📝 Creating SDP offer');

      // Verificar senders ANTES de crear offer
      final senders = await peerConnection.getSenders();
      AppLogger.i('📊 Total senders before offer: ${senders.length}');
      for (var sender in senders) {
        if (sender.track != null) {
          AppLogger.i('  ✅ Sender track: ${sender.track!.kind} (enabled: ${sender.track!.enabled})');
        }
      }

      final offer = await peerConnection.createOffer(
        WebRTCConstants.offerOptions,
      );

      await peerConnection.setLocalDescription(offer);

      // Verificar que el SDP contiene los tracks
      final sdpLines = offer.sdp!.split('\r\n');
      final hasAudio = sdpLines.any((line) => line.startsWith('m=audio'));
      final hasVideo = sdpLines.any((line) => line.startsWith('m=video'));
      final hasSendonly = sdpLines.any((line) => line.contains('a=sendonly'));
      
      AppLogger.i('📋 SDP Analysis:');
      AppLogger.i('  - Contains audio: $hasAudio');
      AppLogger.i('  - Contains video: $hasVideo');
      AppLogger.i('  - Has sendonly: $hasSendonly');
      AppLogger.i('  - SDP length: ${offer.sdp!.length} chars');

      // Modificar SDP para incluir bitrate
      final modifiedSdp = _modifySdpForBitrate(
        offer.sdp!,
        WebRTCConstants.defaultBitrate,
      );

      final modifiedOffer = RTCSessionDescription(modifiedSdp, offer.type);

      AppLogger.i('✅ SDP offer created and modified');
      return modifiedOffer;
    } catch (e) {
      AppLogger.e('❌ Error creating offer', e);
      throw Exception('Error creando SDP offer: $e');
    }
  }

  /// Enviar SDP Offer al backend
  Future<RTCSessionDescription> sendOffer({
    required String streamId,
    required String streamKey,
    required String sdpOffer,
  }) async {
    try {
      AppLogger.i('📡 Sending SDP offer to backend');
      AppLogger.i('  - Stream ID: $streamId');
      AppLogger.i('  - Stream Key: $streamKey');
      AppLogger.i('  - SDP length: ${sdpOffer.length}');

      final response = await _dio.post(
        ApiConstants.sendOffer(streamId),
        data: {
          'type': 'offer',
          'sdp': sdpOffer,
          'streamKey': streamKey,
          'facing': 'user',
          'platform': 'mobile',
          'filtersEnabled': false,
        },
      );

      AppLogger.i('✅ Backend response received');
      AppLogger.i('  - Status: ${response.statusCode}');
      
      final answerSdp = response.data['sdp'] as String;
      final answerType = response.data['type'] as String;

      // Analizar el answer del backend
      final answerLines = answerSdp.split('\r\n');
      final hasRecvonly = answerLines.any((line) => line.contains('a=recvonly'));
      final hasIceUfrag = answerLines.any((line) => line.startsWith('a=ice-ufrag:'));
      final hasIcePwd = answerLines.any((line) => line.startsWith('a=ice-pwd:'));
      final hasFingerprint = answerLines.any((line) => line.startsWith('a=fingerprint:'));
      
      AppLogger.i('📋 Backend SDP Answer Analysis:');
      AppLogger.i('  - Type: $answerType');
      AppLogger.i('  - Has recvonly: $hasRecvonly (should be true)');
      AppLogger.i('  - Has ICE credentials: ${hasIceUfrag && hasIcePwd}');
      AppLogger.i('  - Has fingerprint: $hasFingerprint');
      AppLogger.i('  - Answer length: ${answerSdp.length} chars');
      
      if (!hasRecvonly) {
        AppLogger.w('⚠️ WARNING: Backend answer doesn\'t have a=recvonly - might not receive media!');
      }
      if (!hasIceUfrag || !hasIcePwd) {
        AppLogger.e('❌ ERROR: Backend answer missing ICE credentials!');
      }

      AppLogger.i('✅ SDP answer received and validated');
      return RTCSessionDescription(answerSdp, answerType);
    } on DioException catch (e) {
      AppLogger.e('❌ Error sending offer', e);
      throw _handleError(e);
    }
  }

  /// Enviar ICE candidate al backend
  Future<void> sendIceCandidate({
    required String streamId,
    required RTCIceCandidate candidate,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.sendIceCandidate(streamId),
        data: {
          'candidate': candidate.candidate,
          'sdpMid': candidate.sdpMid,
          'sdpMLineIndex': candidate.sdpMLineIndex,
        },
      );

      if (response.statusCode == 200) {
        AppLogger.i('✅ ICE candidate sent to backend successfully');
      }
    } on DioException catch (e) {
      AppLogger.w('⚠️ Error sending ICE candidate to backend: ${e.response?.statusCode} (non-critical)', e);
      // No lanzamos excepción porque no es crítico
    }
  }

  /// Obtener estadísticas del stream
  Future<StreamStats> getStreamStats(
    RTCPeerConnection peerConnection,
  ) async {
    try {
      AppLogger.i('📊 [getStreamStats] Starting stats collection...');
      final stats = await peerConnection.getStats();
      AppLogger.i('📊 [getStreamStats] Got ${stats.length} stat reports');

      int bytesSent = 0;
      int packetsSent = 0;
      int packetsLost = 0;
      double currentBitrate = 0.0;
      int? rtt;
      bool hasOutboundVideo = false;
      bool hasOutboundAudio = false;

      stats.forEach((report) {
        if (report.type == 'outbound-rtp') {
          final kind = report.values['kind']?.toString() ?? '';
          AppLogger.i('📊 [getStreamStats] Found outbound-rtp for: $kind');
          
          if (kind == 'video') {
            hasOutboundVideo = true;
          } else if (kind == 'audio') {
            hasOutboundAudio = true;
          }

          bytesSent =
              int.tryParse(report.values['bytesSent']?.toString() ?? '0') ?? 0;
          packetsSent =
              int.tryParse(report.values['packetsSent']?.toString() ?? '0') ??
                  0;
          packetsLost =
              int.tryParse(report.values['packetsLost']?.toString() ?? '0') ??
                  0;
          
          AppLogger.i('📊 [getStreamStats] $kind - packets: $packetsSent, bytes: $bytesSent');
        }

        if (report.type == 'remote-inbound-rtp') {
          rtt = int.tryParse(report.values['roundTripTime']?.toString() ?? '0');
        }
      });

      currentBitrate = (bytesSent * 8 / 1000).toDouble();

      // Log transmission status
      AppLogger.i('📊 [getStreamStats] Final stats - Packets: $packetsSent, Bytes: $bytesSent, Bitrate: ${currentBitrate.toStringAsFixed(0)} kbps');
      if (packetsSent > 0) {
        AppLogger.i('📊 Transmission Active - Packets: $packetsSent, Bytes: $bytesSent, Bitrate: ${currentBitrate.toStringAsFixed(0)} kbps');
        AppLogger.i('📡 Audio: ${hasOutboundAudio ? "✅" : "❌"}, Video: ${hasOutboundVideo ? "✅" : "❌"}');
        if (packetsLost > 0) {
          final lossRate = (packetsSent > 0 ? (packetsLost / packetsSent * 100) : 0).toStringAsFixed(2);
          AppLogger.w('⚠️ Packet loss: $packetsLost ($lossRate%)');
        }
      } else {
        AppLogger.w('⚠️ No packets sent yet - transmission may not be active');
      }

      return StreamStats.fromWebRTCStats({
        'bytesSent': bytesSent,
        'packetsSent': packetsSent,
        'packetsLost': packetsLost,
        'currentBitrate': currentBitrate,
        'connectionState': peerConnection.connectionState.toString(),
        'iceConnectionState': peerConnection.iceConnectionState.toString(),
        'rtt': rtt,
      });
    } catch (e) {
      AppLogger.e('❌ Error getting stats', e);
      throw Exception('Error obteniendo estadísticas: $e');
    }
  }

  /// Cerrar conexión WebRTC
  Future<void> closeConnection({
    required String streamId,
    RTCPeerConnection? peerConnection,
    MediaStream? localStream,
  }) async {
    try {
      AppLogger.i('🛑 Closing WebRTC connection');

      // Detener tracks de media
      if (localStream != null) {
        localStream.getTracks().forEach((track) {
          track.stop();
        });
        await localStream.dispose();
      }

      // Cerrar peer connection
      if (peerConnection != null) {
        await peerConnection.close();
        await peerConnection.dispose();
      }

      // Notificar al backend
      try {
        await _dio.delete(ApiConstants.deleteWebRTC(streamId));
        AppLogger.i('✅ Backend notified');
      } catch (e) {
        AppLogger.w('⚠️ Failed to notify backend', e);
      }

      AppLogger.i('✅ Connection closed');
    } catch (e) {
      AppLogger.e('❌ Error closing connection', e);
      throw Exception('Error cerrando conexión: $e');
    }
  }

  /// Modificar SDP para incluir bitrate
  String _modifySdpForBitrate(String sdp, int bitrate) {
    final lines = sdp.split('\r\n');
    final modifiedLines = <String>[];
    bool videoSection = false;

    for (var line in lines) {
      modifiedLines.add(line);

      if (line.startsWith('m=video')) {
        videoSection = true;
      } else if (line.startsWith('m=')) {
        videoSection = false;
      }

      if (videoSection && line.startsWith('a=rtpmap:')) {
        modifiedLines.add('b=AS:$bitrate');
        modifiedLines.add('b=TIAS:${bitrate * 1000}');
      }
    }

    return modifiedLines.join('\r\n');
  }

  /// Manejo de errores
  Exception _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('⏱️ Tiempo de conexión agotado');

      case DioExceptionType.connectionError:
        return Exception('🌐 Sin conexión a internet');

      case DioExceptionType.badResponse:
        final message = e.response?.data?['message'] ?? 'Error del servidor';
        return Exception('❌ $message');

      default:
        return Exception('❌ ${e.message ?? "Error desconocido"}');
    }
  }
}
