# 🎬 Flujo Completo WebRTC: Desde "INICIAR LIVE" hasta Video Transmitiendo

**Documentación Técnica Detallada**  
**Proyecto:** OurShop E-commerce - Live Streaming  
**Fecha:** Enero 2026  
**Versión:** 2.0 (WebRTC)

---

## 📋 Tabla de Contenidos

1. [Introducción](#introducción)
2. [Conceptos Clave](#conceptos-clave)
3. [Fase 0: Preparación](#fase-0-preparación)
4. [Fase 1: Crear Stream en Social-API](#fase-1-crear-stream-en-social-api)
5. [Fase 2: Iniciar WebRTC](#fase-2-iniciar-webrtc)
6. [Fase 3: Obtener Servidores ICE](#fase-3-obtener-servidores-ice-stunturn)
7. [Fase 4: Capturar Video y Audio](#fase-4-capturar-video-y-audio-de-la-cámara)
8. [Fase 5: Crear PeerConnection](#fase-5-crear-peerconnection-con-ice-servers)
9. [Fase 6: Crear y Enviar SDP Offer](#fase-6-crear-y-enviar-sdp-offer)
10. [Fase 7: Intercambio de ICE Candidates](#fase-7-intercambio-de-ice-candidates-trickle-ice)
11. [Fase 8: Conectividad ICE](#fase-8-conectividad-ice-webrtc-prueba-rutas)
12. [Fase 9: Transmisión en Tiempo Real](#fase-9-transmisión-de-video-en-tiempo-real)
13. [Fase 10: Backend Procesa y Distribuye](#fase-10-backend-procesa-y-distribuye)
14. [Timeline Completo](#timeline-completo)
15. [Troubleshooting](#troubleshooting)

---

## 🎯 Introducción

Este documento describe en detalle el flujo completo de inicio de transmisión en vivo usando WebRTC en la aplicación OurShop. El proceso involucra múltiples componentes y protocolos trabajando en conjunto.

### Componentes Principales

- **Cliente (Flutter App)**: Aplicación móvil iOS/Android
- **Social API**: Backend para gestión de streams y usuarios
- **Streaming API**: Backend para señalización WebRTC
- **WebRTC**: Protocolo de comunicación peer-to-peer
- **STUN/TURN Servers**: Infraestructura de conectividad
- **Backend WebRTC (Janus/MediaSoup)**: Procesamiento de media
- **CloudFlare R2**: CDN para distribución HLS

### Tecnologías Utilizadas

- **WebRTC**: Real-Time Communication
- **SDP**: Session Description Protocol
- **ICE**: Interactive Connectivity Establishment
- **STUN**: Session Traversal Utilities for NAT
- **TURN**: Traversal Using Relays around NAT
- **RTP**: Real-time Transport Protocol
- **H.264**: Codec de video
- **Opus**: Codec de audio
- **HLS**: HTTP Live Streaming

---

## 🔑 Conceptos Clave

### ¿Qué es un StreamKey?

El **StreamKey** es un identificador único generado por el backend que vincula tu sesión WebRTC con el stream en la base de datos.

```
StreamKey: "2ab5d0b0de614db3879e28f69dc97d08"
- Único por stream
- Generado por Social API
- Usado en todas las comunicaciones WebRTC
- Válido mientras el stream esté activo
```

### ¿Qué son los ICE Servers?

Los **ICE Servers** son servidores de infraestructura que ayudan a WebRTC a descubrir rutas de conexión.

**Tipos:**

1. **STUN (Session Traversal Utilities for NAT)**
   - Revela tu IP pública
   - Ejemplo: `stun:stun.l.google.com:19302`
   - Usado para descubrir cómo te ve Internet

2. **TURN (Traversal Using Relays around NAT)**
   - Retransmite tráfico cuando la conexión directa falla
   - Ejemplo: `turn:streaming.ourshop.shop:3478`
   - Fallback cuando firewall es muy restrictivo

### ¿Qué son los ICE Candidates?

Los **ICE Candidates** son las rutas de red específicas por las cuales tu dispositivo puede comunicarse.

**Tipos:**

1. **Host Candidate (typ host)**
   ```
   candidate:1 1 UDP 2130706431 192.168.1.100 54321 typ host
   ```
   - IP local de tu dispositivo
   - Solo funciona en red local
   - Prioridad: ALTA

2. **Server Reflexive Candidate (typ srflx)**
   ```
   candidate:2 1 UDP 1694498815 201.45.67.89 12345 typ srflx
   ```
   - Tu IP pública descubierta por STUN
   - Funciona a través de Internet
   - Prioridad: MEDIA
   - **Este es el que típicamente se usa**

3. **Relay Candidate (typ relay)**
   ```
   candidate:3 1 UDP 16777215 streaming.ourshop.shop 3478 typ relay
   ```
   - Servidor TURN como intermediario
   - Última opción (más lento)
   - Prioridad: BAJA

### ¿Qué es el SDP?

El **SDP (Session Description Protocol)** describe las capacidades multimedia de tu dispositivo.

**Contiene:**
- Codecs soportados (H.264, VP8, Opus)
- Resolución y bitrate del video
- Información de ICE (credenciales)
- Fingerprints DTLS para seguridad
- SSRCs (identificadores de streams)

---

## 📍 Fase 0: Preparación

### Código: create_live_stream_page.dart

```dart
// Usuario completa el formulario
_titleController.text = "Mi Live Stream"
_descriptionController.text = "Stream de prueba"
_selectedResolution = "1080p"
_selectedCamera = "front"
_chatEnabled = true
_recordingEnabled = true

// Usuario presiona el botón
ElevatedButton(
  onPressed: _createAndStartLiveStream,  // ← INICIA EL FLUJO
  child: Text('INICIAR LIVE')
)
```

### Estado Inicial

```dart
_currentStreamId = null
_currentStreamKey = null
_isStreaming = false
_cameraInitialized = true  // Ya inicializada en paso anterior
```

---

## 🚀 Fase 1: Crear Stream en Social-API

### 1.1 - Request al Backend

**Archivo:** `live_stream_service.dart` línea 1904

```dart
final liveStream = await _liveStreamService.createLiveStream(request);
```

**HTTP Request:**
```http
POST https://social-api.ourshop.shop/api/v1/livestreams
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
Content-Type: application/json

{
  "title": "Mi Live Stream",
  "description": "Stream de prueba",
  "thumbnailId": null
}
```

### 1.2 - Backend Procesa

**Base de Datos:**
```sql
INSERT INTO livestreams (
  id, 
  title, 
  description, 
  streamer_id, 
  stream_key, 
  status,
  created_at
) VALUES (
  'ls_abc123xyz',
  'Mi Live Stream', 
  'Stream de prueba',
  'user_xyz789',
  '2ab5d0b0de614db3879e28f69dc97d08',  -- ← StreamKey generado (UUID sin guiones)
  'CREATED',
  NOW()
);
```

**Generación del StreamKey:**
```javascript
// Backend (Node.js)
const crypto = require('crypto');

function generateStreamKey() {
  return crypto.randomBytes(16).toString('hex');
  // Resultado: "2ab5d0b0de614db3879e28f69dc97d08"
  // - 32 caracteres hexadecimales
  // - Único y seguro
}
```

### 1.3 - Response al Cliente

```http
HTTP/1.1 201 Created
Content-Type: application/json

{
  "result": {
    "id": "ls_abc123xyz",
    "title": "Mi Live Stream",
    "description": "Stream de prueba",
    "streamerId": "user_xyz789",
    "streamKey": "2ab5d0b0de614db3879e28f69dc97d08",
    "status": "CREATED",
    "hlsUrl": "https://r2.ourshop.com/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/index.m3u8",
    "createdAt": "2026-01-22T10:30:00.000Z",
    "viewerCount": 0
  }
}
```

### 1.4 - Cliente Guarda el StreamKey

```dart
_currentStreamId = "ls_abc123xyz"
_currentStreamKey = "2ab5d0b0de614db3879e28f69dc97d08"

print('Stream creado en social-api:');
print('   Stream ID: $_currentStreamId');
print('   Stream Key: $_currentStreamKey');
```

**¿Por qué es importante el StreamKey?**
- Vincula todas las comunicaciones WebRTC con este stream
- Se usa para enviar SDP Offer
- Se usa para enviar ICE Candidates
- El backend lo usa para identificar la PeerConnection correcta

---

## 🎥 Fase 2: Iniciar WebRTC

### 2.1 - Actualizar Estado del Stream

**Archivo:** `live_stream_service.dart` línea 372

```dart
final response = await _socialApiDio.put('/v1/livestreams/$streamId/start');
```

**HTTP Request:**
```http
PUT https://social-api.ourshop.shop/api/v1/livestreams/ls_abc123xyz/start
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**Base de Datos:**
```sql
UPDATE livestreams 
SET 
  status = 'LIVE',
  started_at = NOW()
WHERE id = 'ls_abc123xyz';
```

**Response:**
```json
{
  "result": {
    "id": "ls_abc123xyz",
    "status": "LIVE",
    "streamKey": "2ab5d0b0de614db3879e28f69dc97d08",
    "startedAt": "2026-01-22T10:30:01.000Z"
  }
}
```

### 2.2 - Llamar a WebRTC Service

**Archivo:** `live_stream_service.dart` línea 385

```dart
await _webrtcService.startStream(
  streamKey: "2ab5d0b0de614db3879e28f69dc97d08",
  audioEnabled: true,
  videoEnabled: true,
  resolution: "1080p",
  cameraFacing: "user",
  filtersEnabled: true
);
```

**Parámetros Explicados:**
- `streamKey`: Identificador único del stream
- `audioEnabled`: Habilita micrófono
- `videoEnabled`: Habilita cámara
- `resolution`: "720p" o "1080p"
- `cameraFacing`: "user" (frontal) o "environment" (trasera)
- `filtersEnabled`: Habilita filtros DeepAR

---

## 🧊 Fase 3: Obtener Servidores ICE (STUN/TURN)

### 3.1 - Request a Streaming API

**Archivo:** `webrtc_stream_service.dart` línea 382

```dart
final iceServers = await _getIceServers();
```

**HTTP Request:**
```http
GET https://streaming-api.ourshop.shop/api/streams/webrtc/ice-servers
```

### 3.2 - Response del Backend

```json
{
  "iceServers": [
    "stun:streaming.ourshop.shop:3478",
    "stun:stun.l.google.com:19302",
    "stun:stun1.l.google.com:19302",
    {
      "urls": "turn:streaming.ourshop.shop:3478",
      "username": "ourshop_user",
      "credential": "OurShop2025Secure!"
    }
  ]
}
```

### 3.3 - Procesamiento en el Cliente

```dart
// El código maneja dos formatos de respuesta:

// Formato 1: Array de strings
["stun:...", "stun:..."]

// Formato 2: Array de objetos
[{"urls": "stun:..."}, {"urls": "turn:...", "username": "...", "credential": "..."}]

// Se normaliza a:
List<Map<String, dynamic>> iceServers = [
  {'urls': 'stun:streaming.ourshop.shop:3478'},
  {'urls': 'stun:stun.l.google.com:19302'},
  {'urls': 'stun:stun1.l.google.com:19302'},
  {
    'urls': 'turn:streaming.ourshop.shop:3478',
    'username': 'ourshop_user',
    'credential': 'OurShop2025Secure!'
  }
];
```

### 3.4 - Fallback si Falla

```dart
// Si el endpoint falla, usa servidores por defecto
final defaultServers = [
  {'urls': 'stun:streaming.ourshop.shop:3478'},
  {'urls': 'stun:stun.l.google.com:19302'},
  {'urls': 'stun:stun1.l.google.com:19302'},
  {
    'urls': 'turn:streaming.ourshop.shop:3478',
    'username': 'ourshop_user',
    'credential': 'OurShop2025Secure!'
  }
];
```

**Logging:**
```
ICE Servers Response:
   Status Code: 200
   Response: {iceServers: [...]}

ICE servers obtenidos: 4 servidores
   Server 0: stun:streaming.ourshop.shop:3478
   Server 1: stun:stun.l.google.com:19302
   Server 2: stun:stun1.l.google.com:19302
   Server 3: turn:streaming.ourshop.shop:3478
```

---

## 📹 Fase 4: Capturar Video y Audio de la Cámara

### 4.1 - Configurar Constraints de Media

**Archivo:** `webrtc_stream_service.dart` línea 650

```dart
final Map<String, dynamic> mediaConstraints = {
  'audio': {
    'mandatory': {
      'googEchoCancellation': true,
      'googAutoGainControl': true,
      'googNoiseSuppression': true,
      'googHighpassFilter': true,
    }
  },
  'video': {
    'mandatory': {
      'width': '1920',
      'height': '1080',
      'maxFrameRate': '60',
      'minFrameRate': '30',
      'aspectRatio': '16:9',
    },
    'facingMode': 'user',  // 'user' o 'environment'
  }
};
```

### 4.2 - Solicitar Acceso a Cámara/Micrófono

```dart
_localStream = await navigator.mediaDevices.getUserMedia(mediaConstraints);
```

**Sistema Operativo muestra diálogo:**
```
┌─────────────────────────────────────────┐
│  "OurShop" desea acceder a:             │
│                                         │
│  📷 Cámara                              │
│  🎤 Micrófono                           │
│                                         │
│  [No Permitir]         [Permitir]      │
└─────────────────────────────────────────┘
```

### 4.3 - Stream Capturado

```dart
MediaStream _localStream {
  id: "stream_a1b2c3d4",
  active: true,
  tracks: [
    MediaStreamTrack {
      kind: "video",
      id: "video_track_xyz123",
      label: "camera 1, facing front (12MP)",
      enabled: true,
      muted: false,
      settings: {
        width: 1920,
        height: 1080,
        frameRate: 60,
        facingMode: "user",
        aspectRatio: 1.777,  // 16:9
        deviceId: "camera_front_0"
      }
    },
    MediaStreamTrack {
      kind: "audio",
      id: "audio_track_abc456",
      label: "microphone (Built-in Microphone)",
      enabled: true,
      muted: false,
      settings: {
        sampleRate: 48000,
        channelCount: 2,
        echoCancellation: true,
        autoGainControl: true,
        noiseSuppression: true
      }
    }
  ]
}
```

**Logging:**
```
=== ANÁLISIS DETALLADO DE TRACKS ===
Video tracks: 1
Audio tracks: 1

Video Track 0:
   - ID: video_track_xyz123
   - Label: camera 1, facing front (12MP)
   - Kind: video
   - Enabled: true
   - Muted: false
   - Expected frame rate hint: 60 FPS

Audio Track 0:
   - ID: audio_track_abc456
   - Label: microphone (Built-in Microphone)
   - Kind: audio
   - Enabled: true
   - Muted: false

=== TRACKS CONFIGURADOS CORRECTAMENTE ===
```

---

## 🔗 Fase 5: Crear PeerConnection con ICE Servers

### 5.1 - Configuración del PeerConnection

**Archivo:** `webrtc_stream_service.dart` línea 400

```dart
final configuration = {
  'iceServers': iceServers,  // Los obtenidos en Fase 3
  'sdpSemantics': 'unified-plan',
  'iceCandidatePoolSize': 15,
  'bundlePolicy': 'max-bundle',
  'rtcpMuxPolicy': 'require',
  'iceTransportPolicy': 'all',
};

_peerConnection = await createPeerConnection(configuration);
```

**Parámetros Explicados:**

- **iceServers**: Servidores STUN/TURN para descubrir rutas
- **sdpSemantics**: "unified-plan" (estándar moderno) vs "plan-b" (obsoleto)
- **iceCandidatePoolSize**: Número de candidates a generar anticipadamente
- **bundlePolicy**: "max-bundle" = todos los media en un solo transporte
- **rtcpMuxPolicy**: "require" = RTCP y RTP en el mismo puerto
- **iceTransportPolicy**: "all" = permite todas las rutas (relay, srflx, host)

### 5.2 - Configurar Event Handlers

```dart
_setupPeerConnectionHandlers();
```

**Handlers críticos:**

```dart
// 1. Handler de ICE Candidates
_peerConnection!.onIceCandidate = (candidate) {
  if (candidate.candidate != null && _activeStreamKey != null) {
    _sendIceCandidateToBackend(_activeStreamKey!, candidate);
  }
};

// 2. Handler de estado de conexión ICE
_peerConnection!.onIceConnectionState = (state) {
  print('ICE Connection State: $state');
  _connectionStateController.add(state);
  _handleIceConnectionStateChange(state);
};

// 3. Handler de gathering de ICE
_peerConnection!.onIceGatheringState = (state) {
  print('ICE Gathering State: $state');
};

// 4. Handler de estado general
_peerConnection!.onConnectionState = (state) {
  print('Peer Connection State: $state');
};
```

### 5.3 - Agregar Tracks al PeerConnection

**Archivo:** `webrtc_stream_service.dart` línea 416

```dart
for (final track in _localStream!.getTracks()) {
  final sender = await _peerConnection!.addTrack(track, _localStream!);
  
  print('Track agregado al PeerConnection:');
  print('   - Track ID: ${track.id}');
  print('   - Track Kind: ${track.kind}');
  print('   - Track Enabled: ${track.enabled}');
  print('   - Sender ID: ${sender.senderId}');
}
```

**Resultado:**
```
Track agregado al PeerConnection:
   - Track ID: video_track_xyz123
   - Track Kind: video
   - Track Enabled: true
   - Sender ID: sender_1

Track agregado al PeerConnection:
   - Track ID: audio_track_abc456
   - Track Kind: audio
   - Track Enabled: true
   - Sender ID: sender_2

Total senders en PeerConnection: 2
Sender 0: video (video_track_xyz123)
Sender 1: audio (audio_track_abc456)
```

### 5.4 - Configurar Bitrate

```dart
await _configureBitrateForDevice();
```

**Configuración de encoding parameters:**
```dart
final videoSenders = await _peerConnection!.getSenders();
for (final sender in videoSenders) {
  if (sender.track?.kind == 'video') {
    final parameters = sender.parameters;
    
    if (parameters.encodings.isNotEmpty) {
      parameters.encodings[0].maxBitrate = 6000000;  // 6 Mbps
      parameters.encodings[0].maxFramerate = 60.0;
      
      await sender.setParameters(parameters);
    }
  }
}
```

---

## 📝 Fase 6: Crear y Enviar SDP Offer

### 6.1 - Crear SDP Offer

**Archivo:** `webrtc_stream_service.dart` línea 457

```dart
final offer = await _peerConnection!.createOffer({
  'mandatory': {
    'OfferToReceiveAudio': false,  // Solo enviamos, no recibimos
    'OfferToReceiveVideo': false,
  },
  'optional': [
    {'DtlsSrtpKeyAgreement': true},
    {'googCpuOveruseDetection': true},
    {'googUseRtpMUX': true},
  ]
});
```

**SDP Offer Generado (ejemplo simplificado):**

```
v=0
o=- 1234567890123456 2 IN IP4 127.0.0.1
s=-
t=0 0
a=group:BUNDLE 0 1
a=extmap-allow-mixed
a=msid-semantic: WMS stream_a1b2c3d4

m=audio 9 UDP/TLS/RTP/SAVPF 111 63 103 104 9 0 8 106 105 13 110 112 113 126
c=IN IP4 0.0.0.0
a=rtcp:9 IN IP4 0.0.0.0
a=ice-ufrag:abcd1234                    ← ICE username fragment (único)
a=ice-pwd:xyz789uvw456qwerty123         ← ICE password (único)
a=ice-options:trickle                   ← Soporta trickle ICE
a=fingerprint:sha-256 AB:CD:EF:01:23:45:67:89:AB:CD:EF:01:23:45:67:89:AB:CD:EF:01:23:45:67:89:AB:CD:EF:01:23:45:67
a=setup:actpass
a=mid:0
a=extmap:1 urn:ietf:params:rtp-hdrext:ssrc-audio-level
a=sendonly                              ← Solo enviamos (no recibimos)
a=msid:stream_a1b2c3d4 audio_track_abc456
a=rtcp-mux
a=rtpmap:111 opus/48000/2               ← Codec: Opus 48kHz stereo
a=rtcp-fb:111 transport-cc
a=fmtp:111 minptime=10;useinbandfec=1
a=ssrc:987654321 cname:audio_stream     ← Stream Source ID

m=video 9 UDP/TLS/RTP/SAVPF 96 97 98 99 100 101 102 121 127 120 125 107 108 109 124 119 123 118 114 115 116
c=IN IP4 0.0.0.0
a=rtcp:9 IN IP4 0.0.0.0
a=ice-ufrag:abcd1234
a=ice-pwd:xyz789uvw456qwerty123
a=ice-options:trickle
a=fingerprint:sha-256 AB:CD:EF:01:23:45:67:89:AB:CD:EF:01:23:45:67:89:AB:CD:EF:01:23:45:67:89:AB:CD:EF:01:23:45:67
a=setup:actpass
a=mid:1
a=extmap:2 urn:ietf:params:rtp-hdrext:toffset
a=extmap:3 http://www.webrtc.org/experiments/rtp-hdrext/abs-send-time
a=sendonly
a=msid:stream_a1b2c3d4 video_track_xyz123
a=rtcp-mux
a=rtcp-rsize
a=rtpmap:96 H264/90000                  ← Codec: H.264
a=rtcp-fb:96 goog-remb
a=rtcp-fb:96 transport-cc
a=rtcp-fb:96 ccm fir
a=rtcp-fb:96 nack
a=rtcp-fb:96 nack pli
a=fmtp:96 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=42e01f
a=rtpmap:97 VP8/90000                   ← Codec alternativo: VP8
a=rtcp-fb:97 goog-remb
a=rtcp-fb:97 transport-cc
a=rtcp-fb:97 ccm fir
a=rtcp-fb:97 nack
a=rtcp-fb:97 nack pli
a=ssrc:123456789 cname:video_stream     ← Stream Source ID
```

### 6.2 - Modificar SDP para Bitrate

**Archivo:** `webrtc_stream_service.dart` línea 460

```dart
String modifiedSdp = _modifySdpForBitrate(offer.sdp!, 6000);  // 6 Mbps
```

**Modificación aplicada:**

```
m=video 9 UDP/TLS/RTP/SAVPF 96 97 98 99 100
c=IN IP4 0.0.0.0
b=AS:6000                               ← AGREGADO: Bitrate máximo 6000 kbps
b=TIAS:6000000                          ← AGREGADO: Bitrate en bps (6 Mbps)
a=rtcp:9 IN IP4 0.0.0.0
...resto del SDP...
```

**Logging:**
```
Modificando SDP para bitrate: 6000 kbps
Bitrate agregado al SDP: AS=6000 kbps, TIAS=6000000 bps
```

### 6.3 - Establecer SDP como Descripción Local

```dart
final modifiedOffer = RTCSessionDescription(modifiedSdp, 'offer');
await _peerConnection!.setLocalDescription(modifiedOffer);
```

**¿Qué dispara esto?**

1. ✅ WebRTC valida el SDP
2. ✅ Inicia el proceso de gathering de ICE candidates
3. ✅ Comienza a contactar servidores STUN/TURN
4. ✅ Dispara callbacks `onIceCandidate` conforme encuentra rutas

**Logging:**
```
Offer SDP creado y establecido como descripción local
SDP modificado con bitrate: 6 Mbps para 60 FPS
```

### 6.4 - Validar SDP

```dart
bool _validateSDP(String sdp) {
  final validations = {
    'Longitud mínima (>1000)': sdp.length > 1000,
    'Contiene versión': sdp.startsWith('v=0'),
    'Contiene origen': sdp.contains('o='),
    'Contiene ice-ufrag': sdp.contains('a=ice-ufrag:'),
    'Contiene ice-pwd': sdp.contains('a=ice-pwd:'),
    'Contiene fingerprint': sdp.contains('a=fingerprint:'),
    'NO es mock': !sdp.contains('ice-ufrag:test'),
    'Contiene media audio': sdp.contains('m=audio'),
    'Media video (opcional)': sdp.contains('m=video'),
    'Contiene setup': sdp.contains('a=setup:'),
    'Contiene mid': sdp.contains('a=mid:'),
  };
  
  return validations.values.every((v) => v);
}
```

**Logging de validación:**
```
═══════════ VALIDACIÓN SDP ═══════════
✓ Longitud mínima (>1000): true
✓ Contiene versión: true
✓ Contiene origen: true
✓ Contiene ice-ufrag: true
✓ Contiene ice-pwd: true
✓ Contiene fingerprint: true
✓ NO es mock (ice-ufrag:test): true
✓ Contiene media audio: true
✓ Media video (opcional): true
✓ Contiene setup: true
✓ Contiene mid: true

RESULTADO: SDP VÁLIDO ✅
═══════════════════════════════════════
```

### 6.5 - Enviar SDP Offer al Backend

**Archivo:** `webrtc_stream_service.dart` línea 467

```dart
final answer = await _sendOfferToBackend(streamKey, modifiedSdp);
```

**HTTP Request:**
```http
POST https://streaming-api.ourshop.shop/api/streams/webrtc/offer
Content-Type: application/json

{
  "streamKey": "2ab5d0b0de614db3879e28f69dc97d08",
  "sdp": "v=0\r\no=- 1234567890123456 2 IN IP4 127.0.0.1\r\n...",
  "facing": "user",
  "platform": "ios",
  "filtersEnabled": true
}
```

**Logging detallado:**
```
════════════ SDP OFFER COMPLETO ════════════
StreamKey: 2ab5d0b0de614db3879e28f69dc97d08
Longitud del SDP: 2847 caracteres
Timestamp: 2026-01-22 10:30:08.123

SDP COMPLETO (LÍNEA POR LÍNEA):
▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼
001: v=0
002: o=- 1234567890123456 2 IN IP4 127.0.0.1
003: s=-
004: t=0 0
005: a=group:BUNDLE 0 1
...
078: a=ssrc:123456789 cname:video_stream
▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲

Total líneas: 78
SDP REAL detectado ✅
SDP longitud correcta: 2847 caracteres ✅

ANÁLISIS DEL SDP:
   - Contiene ice-ufrag: true
   - Contiene ice-pwd: true
   - Contiene fingerprint: true
   - Contiene media audio: true
   - Contiene media video: true
   - Contiene setup: true
   - Contiene mid: true
   - ICE ufrag: abcd1234
   - ICE pwd: xyz789uvw456qwerty123

=== ENVIANDO OFFER AL BACKEND ===
URL: https://streaming-api.ourshop.shop/api/streams/webrtc/offer
Timestamp envío: 2026-01-22 10:30:08.125
```

### 6.6 - Backend Procesa y Responde

**Backend crea PeerConnection:**
```javascript
// Backend (Node.js/Janus):
const peerConnection = new RTCPeerConnection(config);

// Establece el SDP Offer recibido
await peerConnection.setRemoteDescription({
  type: 'offer',
  sdp: receivedSdp
});

// Crea SDP Answer
const answer = await peerConnection.createAnswer();
await peerConnection.setLocalDescription(answer);

// Responde al cliente
res.json({
  streamKey: "2ab5d0b0de614db3879e28f69dc97d08",
  sdp: answer.sdp,
  status: "CONNECTED",
  hlsUrl: "https://r2.ourshop.com/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/index.m3u8"
});
```

**HTTP Response:**
```http
HTTP/1.1 200 OK
Content-Type: application/json

{
  "streamKey": "2ab5d0b0de614db3879e28f69dc97d08",
  "sdp": "v=0\r\no=- 9876543210987654 2 IN IP4 34.56.78.90\r\n...",
  "status": "CONNECTED",
  "hlsUrl": "https://r2.ourshop.com/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/index.m3u8"
}
```

**Logging:**
```
════════════ RESPUESTA DEL BACKEND ════════════
Timestamp recepción: 2026-01-22 10:30:08.456
Status Code: 200
Response Data: {
  streamKey: "2ab5d0b0de614db3879e28f69dc97d08",
  sdp: "v=0...",
  status: "CONNECTED",
  hlsUrl: "https://r2.ourshop.com/..."
}
═══════════════════════════════════════════════
```

### 6.7 - Establecer SDP Answer

**Archivo:** `webrtc_stream_service.dart` línea 475

```dart
final answerDescription = RTCSessionDescription(answer, 'answer');
await _peerConnection!.setRemoteDescription(answerDescription);
```

**Logging:**
```
Answer SDP recibido del backend
Remote description establecida ✅
```

**Estado actual:**
- ✅ Local Description (Offer) establecida
- ✅ Remote Description (Answer) establecida
- 🔄 ICE Candidates comenzando a generarse
- ⏳ Esperando conectividad ICE

---

## 🧊 Fase 7: Intercambio de ICE Candidates (Trickle ICE)

### 7.1 - Generación Automática de ICE Candidates

**Inmediatamente después de `setLocalDescription()`, WebRTC comienza a buscar rutas:**

```dart
// Callback se ejecuta MÚLTIPLES VECES
_peerConnection!.onIceCandidate = (candidate) {
  print('═══════════ ICE CANDIDATE GENERADO ═══════════');
  print('Candidate: ${candidate.candidate}');
  print('SDP Mid: ${candidate.sdpMid}');
  print('SDP MLine Index: ${candidate.sdpMLineIndex}');
  print('Timestamp: ${DateTime.now()}');
  print('════════════════════════════════════════════');
  
  if (candidate.candidate != null && _activeStreamKey != null) {
    _sendIceCandidateToBackend(_activeStreamKey!, candidate);
  }
};
```

### 7.2 - Timeline de Generación de Candidates

**T+8.1s - Candidate #1 (host - IP local)**

```
═══════════ ICE CANDIDATE GENERADO ═══════════
Candidate: candidate:1 1 UDP 2130706431 192.168.1.100 54321 typ host
SDP Mid: 0
SDP MLine Index: 0
Timestamp: 2026-01-22 10:30:08.123
════════════════════════════════════════════
```

**Anatomía del Candidate:**
```
candidate:1 1 UDP 2130706431 192.168.1.100 54321 typ host
          ↑ ↑ ↑   ↑           ↑             ↑     ↑
          │ │ │   │           │             │     Tipo: local
          │ │ │   │           │             Puerto: 54321
          │ │ │   │           IP local (WiFi)
          │ │ │   Prioridad: 2130706431 (más alto = mejor)
          │ │ Protocolo: UDP
          │ Component: 1 (RTP para audio/video)
          Foundation: 1 (ID único del candidate)
```

**Enviado al backend:**
```http
POST https://streaming-api.ourshop.shop/api/streams/webrtc/ice-candidate

{
  "streamKey": "2ab5d0b0de614db3879e28f69dc97d08",
  "candidate": "candidate:1 1 UDP 2130706431 192.168.1.100 54321 typ host",
  "sdpMid": "0",
  "sdpMLineIndex": 0
}
```

**Response:**
```http
HTTP/1.1 200 OK
{ "success": true }
```

**Logging:**
```
══════════ ENVIANDO ICE CANDIDATE ══════════
Stream Key: 2ab5d0b0de614db3879e28f69dc97d08
Candidate: candidate:1 1 UDP 2130706431 192.168.1.100 54321 typ host
SDP Mid: 0
SDP MLine Index: 0
URL: https://streaming-api.ourshop.shop/api/streams/webrtc/ice-candidate
Enviando a: 2026-01-22 10:30:08.125

ICE Candidate enviado exitosamente:
  Status Code: 200
  Response: {success: true}
═════════════════════════════════════════════
```

---

**T+8.3s - Candidate #2 (srflx - IP pública desde STUN)**

**WebRTC contacta STUN:**
```
┌──────────────────────────────────────────────────────┐
│ Tu App → STUN Server                                 │
│ "¿Cuál es mi IP pública?"                           │
│                                                      │
│ STUN (stun:streaming.ourshop.shop:3478) responde:  │
│ "Tu IP pública es: 201.45.67.89:12345"             │
└──────────────────────────────────────────────────────┘
```

**Candidate generado:**
```
candidate:2 1 UDP 1694498815 201.45.67.89 12345 typ srflx raddr 192.168.1.100 rport 54321
          ↑ ↑ ↑   ↑           ↑             ↑     ↑      ↑                    ↑
          │ │ │   │           │             │     Tipo   IP local real        Puerto local
          │ │ │   │           │             Puerto público
          │ │ │   │           IP PÚBLICA (vista desde Internet)
          │ │ │   Prioridad: 1694498815 (menor que host)
          │ │ Protocolo: UDP
          │ Component: 1
          Foundation: 2
```

**Enviado al backend:**
```http
POST https://streaming-api.ourshop.shop/api/streams/webrtc/ice-candidate

{
  "streamKey": "2ab5d0b0de614db3879e28f69dc97d08",
  "candidate": "candidate:2 1 UDP 1694498815 201.45.67.89 12345 typ srflx raddr 192.168.1.100 rport 54321",
  "sdpMid": "0",
  "sdpMLineIndex": 0
}
```

---

**T+8.5s - Candidate #3 (relay - Servidor TURN)**

**Candidate generado:**
```
candidate:3 1 UDP 16777215 streaming.ourshop.shop 3478 typ relay raddr 201.45.67.89 rport 12345
          ↑ ↑ ↑   ↑         ↑                      ↑    ↑       ↑
          │ │ │   │         Servidor TURN          │    Tipo    IP pública real
          │ │ │   │                                 Puerto TURN
          │ │ │   Prioridad: 16777215 (más baja - último recurso)
          │ │ Protocolo: UDP
          │ Component: 1
          Foundation: 3
```

**Enviado al backend:**
```http
POST https://streaming-api.ourshop.shop/api/streams/webrtc/ice-candidate

{
  "streamKey": "2ab5d0b0de614db3879e28f69dc97d08",
  "candidate": "candidate:3 1 UDP 16777215 streaming.ourshop.shop 3478 typ relay raddr 201.45.67.89 rport 12345",
  "sdpMid": "0",
  "sdpMLineIndex": 0
}
```

---

**T+8.7s - Candidate #4 (host para audio - Component 2)**

```
candidate:4 1 UDP 2130706431 192.168.1.100 54322 typ host
          ↑ ↑ ↑   ↑           ↑             ↑
          │ │ │   │           │             Puerto diferente
          │ │ │   │           Misma IP local
          │ │ │   Misma prioridad
          │ │ Protocolo: UDP
          │ Component: 1 (puede ser el mismo si usa bundle)
          Foundation: 4
```

**Enviado al backend:**
```http
POST https://streaming-api.ourshop.shop/api/streams/webrtc/ice-candidate

{
  "streamKey": "2ab5d0b0de614db3879e28f69dc97d08",
  "candidate": "candidate:4 1 UDP 2130706431 192.168.1.100 54322 typ host",
  "sdpMid": "1",        ← MID diferente (audio)
  "sdpMLineIndex": 1    ← Index diferente
}
```

---

**T+9.0s - Gathering Complete (candidate null)**

```
═══════════ ICE CANDIDATE GENERADO ═══════════
Candidate: null
SDP Mid: null
SDP MLine Index: null
Timestamp: 2026-01-22 10:30:09.000
════════════════════════════════════════════

ICE candidate NULL o streamKey NULL:
   - Candidate: null
   - StreamKey: 2ab5d0b0de614db3879e28f69dc97d08

⚠️ NO se envía al backend (es señal de fin de gathering)
```

### 7.3 - Estado de ICE Gathering

```dart
_peerConnection!.onIceGatheringState = (state) {
  print('══════════ ICE GATHERING STATE ══════════');
  print('Estado: $state');
  
  switch (state) {
    case RTCIceGatheringState.RTCIceGatheringStateNew:
      print('Descripción: Nuevo - No se han reunido candidates');
      break;
    case RTCIceGatheringState.RTCIceGatheringStateGathering:
      print('Descripción: REUNIENDO - Recolectando ICE candidates');
      break;
    case RTCIceGatheringState.RTCIceGatheringStateComplete:
      print('Descripción: COMPLETO - Todos los ICE candidates reunidos');
      print('Gathering completado - Debería conectar pronto');
      break;
  }
  
  print('Timestamp: ${DateTime.now()}');
  print('═══════════════════════════════════════════');
};
```

**Timeline de estados:**
```
T+8.0s: RTCIceGatheringStateNew
T+8.1s: RTCIceGatheringStateGathering
T+9.0s: RTCIceGatheringStateComplete
```

### 7.4 - Backend Recibe y Procesa Candidates

**Backend almacena temporalmente:**
```javascript
// Estructura en memoria del backend
const activeSessions = {
  "2ab5d0b0de614db3879e28f69dc97d08": {
    peerConnection: RTCPeerConnection,
    receivedCandidates: [
      {
        candidate: "candidate:1 1 UDP 2130706431 192.168.1.100 54321 typ host",
        sdpMid: "0",
        sdpMLineIndex: 0,
        timestamp: "2026-01-22T10:30:08.125Z"
      },
      {
        candidate: "candidate:2 1 UDP 1694498815 201.45.67.89 12345 typ srflx...",
        sdpMid: "0",
        sdpMLineIndex: 0,
        timestamp: "2026-01-22T10:30:08.345Z"
      },
      {
        candidate: "candidate:3 1 UDP 16777215 streaming.ourshop.shop 3478 typ relay...",
        sdpMid: "0",
        sdpMLineIndex: 0,
        timestamp: "2026-01-22T10:30:08.567Z"
      }
    ]
  }
};

// Backend agrega cada candidate conforme llega
peerConnection.addIceCandidate({
  candidate: candidateString,
  sdpMid: sdpMid,
  sdpMLineIndex: sdpMLineIndex
});
```

### 7.5 - Resumen de Candidates Enviados

```
╔════════════════════════════════════════════════════════════╗
║          RESUMEN ICE CANDIDATES ENVIADOS                   ║
╠════════════════════════════════════════════════════════════╣
║ Total candidates generados: 4+                             ║
║ Total candidates enviados al backend: 4                    ║
║ Endpoint usado: /streams/webrtc/ice-candidate              ║
║ Método: POST (uno por uno)                                 ║
║                                                            ║
║ Breakdown por tipo:                                        ║
║   - host (IP local):     2 candidates                      ║
║   - srflx (IP pública):  1 candidate    ← Típicamente usado║
║   - relay (TURN):        1 candidate    ← Fallback         ║
║                                                            ║
║ Tiempo total de gathering: ~1 segundo                      ║
╚════════════════════════════════════════════════════════════╝
```

---

## 🔌 Fase 8: Conectividad ICE (WebRTC prueba rutas)

### 8.1 - Estados de Conexión ICE

```dart
_peerConnection!.onIceConnectionState = (state) {
  print('══════════ ICE CONNECTION STATE ══════════');
  print('Estado: $state');
  
  switch (state) {
    case RTCIceConnectionState.RTCIceConnectionStateNew:
      print('Descripción: Nuevo - Sin actividad');
      break;
    case RTCIceConnectionState.RTCIceConnectionStateChecking:
      print('Descripción: VERIFICANDO - Probando rutas');
      break;
    case RTCIceConnectionState.RTCIceConnectionStateConnected:
      print('Descripción: CONECTADO - Listo para transmitir');
      print('¡PEER CONNECTION ESTABLECIDO! El stream debería funcionar');
      break;
    case RTCIceConnectionState.RTCIceConnectionStateCompleted:
      print('Descripción: COMPLETADO - Todas las verificaciones finalizadas');
      break;
    case RTCIceConnectionState.RTCIceConnectionStateFailed:
      print('Descripción: FALLO - Error en la conexión');
      break;
    case RTCIceConnectionState.RTCIceConnectionStateDisconnected:
      print('Descripción: DESCONECTADO - Conexión perdida');
      break;
    case RTCIceConnectionState.RTCIceConnectionStateClosed:
      print('Descripción: CERRADO - Conexión terminada');
      break;
  }
  
  print('Timestamp: ${DateTime.now()}');
  print('═══════════════════════════════════════════');
};
```

### 8.2 - Proceso de Verificación de Rutas

**T+9.0s - Estado: CHECKING**

```
══════════ ICE CONNECTION STATE ══════════
Estado: RTCIceConnectionStateChecking
Descripción: VERIFICANDO - Probando rutas
Timestamp: 2026-01-22 10:30:09.000
═══════════════════════════════════════════
```

**WebRTC prueba cada combinación de candidates:**

```
╔════════════════════════════════════════════════════════════╗
║            VERIFICACIÓN DE CONECTIVIDAD ICE                ║
╠════════════════════════════════════════════════════════════╣
║                                                            ║
║ Candidate Pair #1:                                         ║
║   Cliente: 192.168.1.100:54321 (host)                     ║
║   Servidor: 10.0.0.5:45678 (host del backend)             ║
║   Estado: PROBANDO...                                      ║
║   Resultado: ❌ FALLO (red local, no alcanzable)          ║
║                                                            ║
║ Candidate Pair #2:                                         ║
║   Cliente: 201.45.67.89:12345 (srflx - IP pública)       ║
║   Servidor: 34.56.78.90:8080 (srflx del backend)          ║
║   Estado: PROBANDO...                                      ║
║   │                                                        ║
║   ├─► STUN Binding Request enviado                        ║
║   │   → Desde: 201.45.67.89:12345                         ║
║   │   → Hacia: 34.56.78.90:8080                           ║
║   │                                                        ║
║   ├─► STUN Binding Response recibido ✅                   ║
║   │   ← Desde: 34.56.78.90:8080                           ║
║   │   ← Hacia: 201.45.67.89:12345                         ║
║   │                                                        ║
║   └─► Connectivity Check: OK                              ║
║       Latencia: 25ms                                       ║
║       Jitter: 2ms                                          ║
║       Packet Loss: 0%                                      ║
║       Throughput estimado: 50 Mbps                         ║
║                                                            ║
║   Resultado: ✅ ÉXITO - RUTA SELECCIONADA                 ║
║                                                            ║
║ Candidate Pair #3:                                         ║
║   Cliente: streaming.ourshop.shop:3478 (relay)            ║
║   Servidor: relay.backend.com:3478 (relay)                ║
║   Estado: NO PROBADO (ya se encontró ruta mejor)          ║
║                                                            ║
╚════════════════════════════════════════════════════════════╝
```

**T+9.5s - Estado: CONNECTED**

```
══════════ ICE CONNECTION STATE ══════════
Estado: RTCIceConnectionStateConnected
Descripción: CONECTADO - Listo para transmitir
¡PEER CONNECTION ESTABLECIDO! El stream debería funcionar
Timestamp: 2026-01-22 10:30:09.500
═══════════════════════════════════════════
```

**Logging de ruta seleccionada:**
```
╔════════════════════════════════════════════════════════════╗
║              RUTA DE CONEXIÓN ESTABLECIDA                  ║
╠════════════════════════════════════════════════════════════╣
║                                                            ║
║ Tipo de conexión: PEER-TO-PEER (srflx → srflx)            ║
║                                                            ║
║ Cliente (Tu teléfono):                                     ║
║   IP Pública: 201.45.67.89                                ║
║   Puerto: 12345                                            ║
║   Candidate Type: srflx                                    ║
║                                                            ║
║ Servidor (Backend):                                        ║
║   IP Pública: 34.56.78.90                                 ║
║   Puerto: 8080                                             ║
║   Candidate Type: srflx                                    ║
║                                                            ║
║ Métricas de conexión:                                      ║
║   Latencia (RTT): 25ms                                     ║
║   Jitter: 2ms                                              ║
║   Packet Loss: 0.00%                                       ║
║   Bitrate disponible: 50 Mbps                             ║
║                                                            ║
║ Protocolo: UDP                                             ║
║ Encryption: DTLS-SRTP                                      ║
║                                                            ║
║ ✅ STREAM LISTO PARA TRANSMITIR                            ║
║                                                            ║
╚════════════════════════════════════════════════════════════╝
```

### 8.3 - Estado de PeerConnection General

```dart
_peerConnection!.onConnectionState = (state) {
  print('══════════ PEER CONNECTION STATE ══════════');
  print('Estado: $state');
  
  switch (state) {
    case RTCPeerConnectionState.RTCPeerConnectionStateNew:
      print('Descripción: Nuevo - Sin actividad');
      break;
    case RTCPeerConnectionState.RTCPeerConnectionStateConnecting:
      print('Descripción: CONECTANDO - Estableciendo conexión');
      break;
    case RTCPeerConnectionState.RTCPeerConnectionStateConnected:
      print('Descripción: CONECTADO - Listo para transmitir');
      print('¡PEER CONNECTION ESTABLECIDO! El stream debería funcionar');
      break;
    case RTCPeerConnectionState.RTCPeerConnectionStateDisconnected:
      print('Descripción: DESCONECTADO - Conexión perdida');
      break;
    case RTCPeerConnectionState.RTCPeerConnectionStateFailed:
      print('Descripción: FALLO - Error en la conexión');
      break;
    case RTCPeerConnectionState.RTCPeerConnectionStateClosed:
      print('Descripción: CERRADO - Conexión terminada');
      break;
  }
  
  print('Timestamp: ${DateTime.now()}');
  print('═════════════════════════════════════════');
};
```

**Timeline:**
```
T+9.0s: RTCPeerConnectionStateConnecting
T+9.5s: RTCPeerConnectionStateConnected ✅
```

### 8.4 - Actualización de Estado en la App

```dart
_isStreaming = true;
_streamingStatusController.add(true);

print('=== STREAM WEBRTC INICIADO EXITOSAMENTE ===');
print('StreamKey: $streamKey');
print('Estado: TRANSMITIENDO');
print('=======================================');
```

---

## 📡 Fase 9: Transmisión de Video en Tiempo Real

### 9.1 - Flujo de Datos RTP

**Encoder de Video:**
```
┌─────────────────────────────────────────────────────────┐
│ CÁMARA CAPTURA                                          │
│                                                         │
│ Frame #1 (1920x1080, RAW YUV420)                       │
│ Tamaño: ~3 MB sin comprimir                            │
│         ↓                                               │
│ H.264 Encoder                                           │
│   - Profile: Baseline                                   │
│   - Level: 3.1                                          │
│   - Bitrate target: 6 Mbps                             │
│   - Keyframe interval: 60 frames (2s)                  │
│         ↓                                               │
│ Frame #1 comprimido: ~100 KB (I-frame)                 │
│                                                         │
│         ↓                                               │
│ FRAGMENTACIÓN EN RTP PACKETS                            │
│   - MTU: 1200 bytes                                    │
│   - Packets por frame: ~85 packets                     │
│         ↓                                               │
│ RTP Packet #1:                                          │
│   ┌──────────────────────────────────────┐             │
│   │ RTP Header (12 bytes)                │             │
│   ├──────────────────────────────────────┤             │
│   │ V=2, P=0, X=0, CC=0, M=0             │             │
│   │ PT=96 (H.264)                        │             │
│   │ Sequence Number: 1                   │             │
│   │ Timestamp: 90000                     │             │
│   │ SSRC: 123456789                      │             │
│   ├──────────────────────────────────────┤             │
│   │ H.264 Payload (1188 bytes)           │             │
│   │ [NAL unit data...]                   │             │
│   └──────────────────────────────────────┘             │
│         ↓                                               │
│ UDP Encapsulation                                       │
│   Source: 201.45.67.89:12345                           │
│   Dest: 34.56.78.90:8080                               │
│         ↓                                               │
│ DTLS-SRTP Encryption                                    │
│   - Encrypted payload                                   │
│   - HMAC authentication                                 │
│         ↓                                               │
│ 🌐 Enviado por Internet                                │
└─────────────────────────────────────────────────────────┘
```

**Encoder de Audio:**
```
┌─────────────────────────────────────────────────────────┐
│ MICRÓFONO CAPTURA                                       │
│                                                         │
│ Audio sample (20ms @ 48kHz, stereo)                    │
│ Tamaño: 1920 samples × 2 channels × 2 bytes = 7.68 KB  │
│         ↓                                               │
│ Opus Encoder                                            │
│   - Bitrate: 128 kbps                                  │
│   - Complexity: 10                                      │
│   - Frame size: 20ms                                    │
│         ↓                                               │
│ Compressed: ~320 bytes                                  │
│         ↓                                               │
│ RTP Packet:                                             │
│   ┌──────────────────────────────────────┐             │
│   │ RTP Header (12 bytes)                │             │
│   ├──────────────────────────────────────┤             │
│   │ V=2, P=0, X=0, CC=0, M=0             │             │
│   │ PT=111 (Opus)                        │             │
│   │ Sequence Number: 1                   │             │
│   │ Timestamp: 960                       │             │
│   │ SSRC: 987654321                      │             │
│   ├──────────────────────────────────────┤             │
│   │ Opus Payload (320 bytes)             │             │
│   └──────────────────────────────────────┘             │
│         ↓                                               │
│ UDP Encapsulation + DTLS-SRTP                          │
│         ↓                                               │
│ 🌐 Enviado por Internet                                │
└─────────────────────────────────────────────────────────┘
```

### 9.2 - Timeline de Transmisión

```
T+0ms   Frame #1 capturado → Encode → 85 RTP packets enviados
T+16ms  Frame #2 capturado → Encode → 85 RTP packets enviados (60fps = 16.67ms/frame)
T+33ms  Frame #3 capturado → Encode → 85 RTP packets enviados
T+50ms  Frame #4 capturado → Encode → 85 RTP packets enviados
...
T+1000ms  Frame #60 capturado (Keyframe) → Encode → 200 RTP packets

Audio en paralelo:
T+0ms    Audio sample #1 → Opus encode → 1 RTP packet
T+20ms   Audio sample #2 → Opus encode → 1 RTP packet
T+40ms   Audio sample #3 → Opus encode → 1 RTP packet
...
```

### 9.3 - Backend Recibe y Decodifica

```
┌─────────────────────────────────────────────────────────┐
│ BACKEND WEBRTC (Janus/MediaSoup)                        │
│                                                         │
│ 🌐 Recibe RTP Packets                                   │
│         ↓                                               │
│ DTLS-SRTP Decryption                                    │
│         ↓                                               │
│ RTP Depacketization                                     │
│   - Reordena packets (por sequence number)             │
│   - Detecta pérdida de packets                         │
│   - Reconstruye frames                                  │
│         ↓                                               │
│ H.264 Decoder                                           │
│   - Decodifica a YUV420                                │
│         ↓                                               │
│ Raw Video Frames (1920x1080@60fps)                     │
│         ↓                                               │
│ FFmpeg Pipeline                                         │
│   ┌───────────────────────────────────┐                │
│   │ INPUT: Raw YUV420 @ 60fps         │                │
│   ├───────────────────────────────────┤                │
│   │ FILTROS:                          │                │
│   │  - Scale (adaptativos)            │                │
│   │  - hflip (si es cámara frontal)   │                │
│   ├───────────────────────────────────┤                │
│   │ ENCODERS PARALELOS:               │                │
│   │  1. 1080p60 (master)              │                │
│   │     - H.264, 6 Mbps               │                │
│   │  2. 720p30 (adaptativo)           │                │
│   │     - H.264, 3 Mbps               │                │
│   │  3. 480p30 (móviles)              │                │
│   │     - H.264, 1.5 Mbps             │                │
│   ├───────────────────────────────────┤                │
│   │ OUTPUT: HLS Segments              │                │
│   │  - segment_0001.ts (10 segundos)  │                │
│   │  - segment_0002.ts                │                │
│   │  - segment_0003.ts                │                │
│   │  - playlist.m3u8                  │                │
│   └───────────────────────────────────┘                │
│         ↓                                               │
│ Upload a CloudFlare R2                                  │
│   PUT https://r2.ourshop.com/.../segment_0001.ts       │
│   PUT https://r2.ourshop.com/.../playlist.m3u8         │
└─────────────────────────────────────────────────────────┘
```

### 9.4 - Monitoreo de Estadísticas

**Tu código monitorea en tiempo real:**

```dart
void _startStatsMonitoring() {
  Timer.periodic(Duration(seconds: 2), (timer) async {
    if (!_isStreaming) {
      timer.cancel();
      return;
    }
    
    final reports = await _peerConnection!.getStats();
    
    for (var report in reports) {
      if (report.type == 'outbound-rtp' && report.values['mediaType'] == 'video') {
        print('═══════════ VIDEO STATS ═══════════');
        print('Bytes Sent: ${report.values['bytesSent']}');
        print('Packets Sent: ${report.values['packetsSent']}');
        print('Packets Lost: ${report.values['packetsLost']}');
        print('Frames Encoded: ${report.values['framesEncoded']}');
        print('Frame Rate: ${report.values['framesPerSecond']}');
        
        // Calcular bitrate
        final bytesSent = report.values['bytesSent'];
        final timestamp = report.values['timestamp'];
        
        if (_lastBytesSent > 0) {
          final bytesDelta = bytesSent - _lastBytesSent;
          final timeDelta = timestamp - _lastStatsTime.millisecondsSinceEpoch;
          final bitrate = (bytesDelta * 8 * 1000) / timeDelta;  // bps
          
          print('Bitrate: ${(bitrate / 1000000).toStringAsFixed(2)} Mbps');
        }
        
        _lastBytesSent = bytesSent;
        _lastStatsTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
        
        print('═══════════════════════════════════');
      }
    }
  });
}
```

**Ejemplo de salida:**
```
═══════════ VIDEO STATS ═══════════
Bytes Sent: 12500000 (12.5 MB)
Packets Sent: 8750
Packets Lost: 12 (0.14%)
Frames Encoded: 120
Frame Rate: 60 fps
Bitrate: 5.85 Mbps
Round Trip Time: 25 ms
Jitter: 2 ms
Quality Limitation Reason: none
═══════════════════════════════════
```

---

## 🎥 Fase 10: Backend Procesa y Distribuye

### 10.1 - Procesamiento FFmpeg

**Comando FFmpeg ejecutado por el backend:**

```bash
ffmpeg \
  -re \
  -f rawvideo \
  -pix_fmt yuv420p \
  -s 1920x1080 \
  -r 60 \
  -i pipe:0 \
  \
  # Filtros de video
  -vf "hflip" \
  \
  # Output 1: 1080p60 (master)
  -c:v libx264 \
  -preset veryfast \
  -tune zerolatency \
  -b:v 6M \
  -maxrate 6.5M \
  -bufsize 12M \
  -profile:v baseline \
  -level 3.1 \
  -g 120 \
  -keyint_min 120 \
  -sc_threshold 0 \
  -s 1920x1080 \
  -r 60 \
  -f hls \
  -hls_time 10 \
  -hls_list_size 6 \
  -hls_flags delete_segments+append_list \
  -hls_segment_filename "s3://r2-bucket/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/1080p/segment_%03d.ts" \
  "s3://r2-bucket/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/1080p/playlist.m3u8" \
  \
  # Output 2: 720p30 (adaptativo)
  -c:v libx264 \
  -preset veryfast \
  -tune zerolatency \
  -b:v 3M \
  -maxrate 3.5M \
  -bufsize 6M \
  -profile:v baseline \
  -level 3.1 \
  -g 60 \
  -keyint_min 60 \
  -sc_threshold 0 \
  -s 1280x720 \
  -r 30 \
  -f hls \
  -hls_time 10 \
  -hls_list_size 6 \
  -hls_flags delete_segments+append_list \
  -hls_segment_filename "s3://r2-bucket/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/720p/segment_%03d.ts" \
  "s3://r2-bucket/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/720p/playlist.m3u8" \
  \
  # Output 3: 480p30 (móviles)
  -c:v libx264 \
  -preset veryfast \
  -tune zerolatency \
  -b:v 1.5M \
  -maxrate 2M \
  -bufsize 3M \
  -profile:v baseline \
  -level 3.0 \
  -g 60 \
  -keyint_min 60 \
  -sc_threshold 0 \
  -s 854x480 \
  -r 30 \
  -f hls \
  -hls_time 10 \
  -hls_list_size 6 \
  -hls_flags delete_segments+append_list \
  -hls_segment_filename "s3://r2-bucket/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/480p/segment_%03d.ts" \
  "s3://r2-bucket/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/480p/playlist.m3u8"
```

### 10.2 - Estructura de Archivos en R2

```
r2-bucket/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/
├── index.m3u8                    ← Master playlist
├── 1080p/
│   ├── playlist.m3u8             ← Playlist 1080p60
│   ├── segment_001.ts            ← 10 segundos de video
│   ├── segment_002.ts
│   ├── segment_003.ts
│   ├── segment_004.ts
│   ├── segment_005.ts
│   └── segment_006.ts
├── 720p/
│   ├── playlist.m3u8             ← Playlist 720p30
│   ├── segment_001.ts
│   ├── segment_002.ts
│   ├── segment_003.ts
│   ├── segment_004.ts
│   ├── segment_005.ts
│   └── segment_006.ts
└── 480p/
    ├── playlist.m3u8             ← Playlist 480p30
    ├── segment_001.ts
    ├── segment_002.ts
    ├── segment_003.ts
    ├── segment_004.ts
    ├── segment_005.ts
    └── segment_006.ts
```

### 10.3 - Master Playlist (index.m3u8)

```m3u8
#EXTM3U
#EXT-X-VERSION:3
#EXT-X-STREAM-INF:BANDWIDTH=6000000,RESOLUTION=1920x1080,FRAME-RATE=60.000
1080p/playlist.m3u8
#EXT-X-STREAM-INF:BANDWIDTH=3000000,RESOLUTION=1280x720,FRAME-RATE=30.000
720p/playlist.m3u8
#EXT-X-STREAM-INF:BANDWIDTH=1500000,RESOLUTION=854x480,FRAME-RATE=30.000
480p/playlist.m3u8
```

### 10.4 - Playlist Individual (1080p/playlist.m3u8)

```m3u8
#EXTM3U
#EXT-X-VERSION:3
#EXT-X-TARGETDURATION:10
#EXT-X-MEDIA-SEQUENCE:1

#EXTINF:10.0,
segment_001.ts
#EXTINF:10.0,
segment_002.ts
#EXTINF:10.0,
segment_003.ts
#EXTINF:10.0,
segment_004.ts
#EXTINF:10.0,
segment_005.ts
#EXTINF:10.0,
segment_006.ts
```

### 10.5 - Espectadores Reproducen el Stream

**Cliente espectador:**

```dart
// Video player (video_player o better_player)
final player = VideoPlayerController.network(
  'https://r2.ourshop.com/live-webrtc/2ab5d0b0de614db3879e28f69dc97d08/index.m3u8'
);

await player.initialize();
await player.play();
```

**Flujo de reproducción:**

```
1. Cliente descarga: index.m3u8
   → Elige calidad según ancho de banda (ej: 1080p)

2. Cliente descarga: 1080p/playlist.m3u8
   → Obtiene lista de segmentos actuales

3. Cliente descarga: 1080p/segment_001.ts
   → Decodifica y reproduce 10 segundos

4. Cliente descarga: 1080p/segment_002.ts
   → Continúa reproducción

5. Cliente actualiza playlist cada 10 segundos
   → Obtiene nuevos segmentos conforme se generan
```

**Latencia total:**
```
WebRTC encoding: ~50ms
Network transmission: ~25ms (RTT)
Backend processing: ~100ms
HLS segmentation: ~10s (tamaño del segmento)
CDN propagation: ~500ms
Client buffering: ~3s

Total: ~13-15 segundos de latencia
```

---

## ⏱️ Timeline Completo

### Diagrama de Tiempo Detallado

```
T+0.000s ─┐ Usuario presiona "INICIAR LIVE"
          │
T+0.050s  ├─► POST /v1/livestreams (crear stream)
          │   └─► Response: streamKey generado
          │
T+1.000s  ├─► PUT /v1/livestreams/{id}/start (marcar LIVE)
          │
T+1.100s  ├─► GET /streams/webrtc/ice-servers
          │   └─► Response: STUN/TURN servers
          │
T+2.000s  ├─► getUserMedia() - Solicitar cámara/micrófono
          │   └─► Usuario acepta permisos
          │
T+3.000s  ├─► createPeerConnection(iceServers)
          │   ├─► addTrack(videoTrack)
          │   ├─► addTrack(audioTrack)
          │   └─► _setupPeerConnectionHandlers()
          │
T+4.000s  ├─► createOffer()
          │   └─► SDP Offer generado
          │
T+4.500s  ├─► _modifySdpForBitrate(6000 kbps)
          │
T+5.000s  ├─► setLocalDescription(offer)
          │   └─► DISPARA: onIceCandidate callbacks
          │
T+6.000s  ├─► POST /streams/webrtc/offer (enviar SDP)
          │   └─► Response: SDP Answer
          │
T+6.500s  ├─► setRemoteDescription(answer)
          │
T+7.000s  │
          │   ╔═══════════════════════════════════╗
          │   ║   ICE CANDIDATES GENERATION       ║
          │   ╚═══════════════════════════════════╝
          │
T+7.100s  ├─► onIceCandidate #1 (host)
          │   └─► POST /ice-candidate
          │       └─► 200 OK
          │
T+7.300s  ├─► onIceCandidate #2 (srflx)
          │   └─► POST /ice-candidate
          │       └─► 200 OK
          │
T+7.500s  ├─► onIceCandidate #3 (relay)
          │   └─► POST /ice-candidate
          │       └─► 200 OK
          │
T+7.700s  ├─► onIceCandidate #4 (host audio)
          │   └─► POST /ice-candidate
          │       └─► 200 OK
          │
T+8.000s  ├─► onIceCandidate (null - gathering complete)
          │
T+8.500s  │
          │   ╔═══════════════════════════════════╗
          │   ║   ICE CONNECTIVITY CHECKS         ║
          │   ╚═══════════════════════════════════╝
          │
T+8.500s  ├─► ICE State: CHECKING
          │   ├─► Probando candidate pair #1... ❌
          │   ├─► Probando candidate pair #2... ✅
          │   └─► Ruta seleccionada: 201.45.67.89:12345
          │
T+9.000s  ├─► ICE State: CONNECTED ✅
          │   └─► PeerConnection State: CONNECTED ✅
          │
T+9.500s  │
          │   ╔═══════════════════════════════════╗
          │   ║   VIDEO TRANSMISSION STARTS       ║
          │   ╚═══════════════════════════════════╝
          │
T+9.500s  ├─► Primeros RTP packets enviados
          │   ├─► Video frame #1 (60 FPS)
          │   └─► Audio sample #1 (50 Hz)
          │
T+10.0s   ├─► Backend recibe y decodifica
          │   └─► FFmpeg inicia procesamiento
          │
T+20.0s   ├─► Primer segmento HLS generado
          │   └─► segment_001.ts (10 segundos)
          │
T+21.0s   ├─► Upload a CloudFlare R2
          │   └─► PUT segment_001.ts
          │
T+22.0s   └─► ✅ ESPECTADORES PUEDEN VER EL STREAM
              └─► https://r2.ourshop.com/.../index.m3u8
```

### Resumen por Fase

```
╔════════════════════════════════════════════════════════════╗
║                    RESUMEN DE TIEMPOS                      ║
╠════════════════════════════════════════════════════════════╣
║                                                            ║
║ Fase 1: Crear Stream (Social API)          ~1.0s          ║
║ Fase 2: Iniciar WebRTC                     ~0.1s          ║
║ Fase 3: Obtener ICE Servers                ~0.1s          ║
║ Fase 4: Capturar Media (permisos)          ~1.0s          ║
║ Fase 5: Crear PeerConnection               ~1.0s          ║
║ Fase 6: SDP Offer/Answer                   ~2.5s          ║
║ Fase 7: ICE Candidates                     ~1.0s          ║
║ Fase 8: ICE Connectivity                   ~0.5s          ║
║ Fase 9: Transmisión RTP (instantáneo)      ~0.0s          ║
║ Fase 10: HLS disponible                    ~10-13s        ║
║                                                            ║
║ ────────────────────────────────────────────────────       ║
║ TOTAL: Stream transmitiendo                 ~9.5s         ║
║ TOTAL: Espectadores pueden ver              ~22s          ║
║                                                            ║
╚════════════════════════════════════════════════════════════╝
```

---

## 🔧 Troubleshooting

### Problema: ICE Connection Failed

**Síntoma:**
```
ICE Connection State: RTCIceConnectionStateFailed
```

**Posibles causas:**

1. **STUN/TURN servers no disponibles**
   ```dart
   // Verificar en logs:
   print('ICE servers obtenidos: ${iceServers.length} servidores');
   ```
   - **Solución:** Verificar que endpoint `/ice-servers` responde correctamente

2. **Firewall muy restrictivo**
   ```
   Todas las rutas bloqueadas:
   - host: Bloqueado (red local)
   - srflx: Bloqueado (firewall)
   - relay: No disponible o mal configurado
   ```
   - **Solución:** Configurar servidor TURN correctamente

3. **Candidates no se enviaron al backend**
   ```dart
   // Verificar en logs:
   print('ICE Candidate enviado exitosamente');
   ```
   - **Solución:** Verificar que endpoint `/ice-candidate` funciona

### Problema: Video no se ve pero audio sí

**Posibles causas:**

1. **Codec H.264 no soportado**
   - **Solución:** Backend debe soportar H.264 y VP8 como fallback

2. **Bitrate muy alto para la red**
   - **Solución:** Reducir bitrate en `_modifySdpForBitrate()`

### Problema: Latencia muy alta

**Valores normales:**
- WebRTC directo: 50-100ms
- HLS: 10-15 segundos

**Si latencia es mayor:**
1. Verificar RTT en estadísticas
2. Revisar calidad de red
3. Verificar que use conexión directa (srflx) y no relay

### Problema: SDP Inválido

```
SDP inválido - falló validación previa
```

**Verificar:**
1. SDP length > 1000 caracteres
2. Contiene `a=ice-ufrag:` y `a=ice-pwd:`
3. No es SDP mock (`ice-ufrag:test`)

---

## 📚 Referencias

- **WebRTC Specification:** https://www.w3.org/TR/webrtc/
- **ICE RFC:** https://tools.ietf.org/html/rfc5245
- **SDP RFC:** https://tools.ietf.org/html/rfc4566
- **STUN RFC:** https://tools.ietf.org/html/rfc5389
- **TURN RFC:** https://tools.ietf.org/html/rfc5766
- **HLS Specification:** https://datatracker.ietf.org/doc/html/rfc8216

---

**Documento creado:** Enero 2026  
**Autor:** Equipo OurShop  
**Versión:** 2.0
