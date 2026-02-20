import '../config/environment.dart';

/// API Constants for the Live Streaming App
/// 
/// Based on the new backend architecture at taller.ourshop.work
class ApiConstants {
  // Private constructor to prevent instantiation
  ApiConstants._();
  
  // Base URL from environment
  static String get baseUrl => Environment.apiBaseUrl;
  
  // API Version
  static String get apiVersion => Environment.apiVersion;
  
  // Endpoints
  static String get streamsEndpoint => '/api/$apiVersion/streams';
  static String get webrtcEndpoint => '/api/$apiVersion/webrtc';
  
  // Stream Endpoints
  static String createStream() => streamsEndpoint;
  static String listStreams() => streamsEndpoint;
  static String getStream(String streamId) => '$streamsEndpoint/$streamId';
  static String endStream(String streamId) => '$streamsEndpoint/$streamId/end';
  static String startStream(String streamId) => '$streamsEndpoint/$streamId/start';
  
  // WebRTC Endpoints
  static String getIceServers() => '$webrtcEndpoint/ice-servers';
  static String sendOffer(String streamId) => '$streamsEndpoint/$streamId/webrtc/offer';
  static String sendIceCandidate(String streamId) => '$streamsEndpoint/$streamId/webrtc/ice';
  static String deleteWebRTC(String streamId) => '$streamsEndpoint/$streamId/webrtc';
  
  // HLS Endpoint
  static String getHlsUrl(String streamKey) => '$baseUrl/webrtc-hls/$streamKey/index.m3u8';
  
  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // Headers
  static Map<String, String> getHeaders({String? token}) {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    
    return headers;
  }
}