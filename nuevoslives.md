urshop Streaming – Documentación API (WebRTC → Janus → HLS)
Archivo estático para el workshop: endpoints + JSON de ejemplo + flujo completo (sin sessionId en el cliente).

1) Overview
Este backend expone APIs para:

Gestión de stream meta (crear/listar/iniciar/finalizar)
Señalización WebRTC (offer/answer + ICE), sin sesiones en el cliente
Playback HLS por HTTP (playlist index.m3u8 + segmentos .ts)
Base URL típica en VPS (single domain + paths)
Ejemplo: https://taller.ourshop.work
Convención
Los endpoints REST están bajo /api/v1. El HLS se sirve bajo /webrtc-hls.


2) Flujo End-to-End (Cliente → API → Janus → FFmpeg → HLS)
Crear stream meta → obtienes streamId y streamKey.
Configurar ICE → llamas a /api/v1/webrtc/ice-servers y configuras tu RTCPeerConnection con esos iceServers.
Offer → generas SDP offer en el navegador/app y lo envías a: POST /api/v1/streams/{streamId}/webrtc/offer.
El backend crea/usa 1 publisher interno (por streamId).
El backend negocia con Janus y devuelve SDP answer.
El backend inicia el pipeline RTP→FFmpeg y devuelve hlsUrl para el playback.
ICE Trickle → cada RTCIceCandidate se envía a: POST /api/v1/streams/{streamId}/webrtc/ice.
Playback → reproducir hlsUrl con hls.js o player HLS.
Cerrar → cuando el cliente termina: DELETE /api/v1/streams/{streamId}/webrtc.
Importante
Aunque el backend maneje “estado” internamente, el cliente NO administra sessionId. El identificador estable del flujo es streamId.


3) Streams (Meta)
Endpoints para crear y administrar el “registro” del stream (título/estado) y obtener el streamKey.

POST
/api/v1/streams
Request JSON
{
  "title": "Clase 01 - WebRTC",
  "description": "Demo WebRTC → HLS"
}
Response JSON
{
  "id": "7c1c4c8a-3c0b-4d4a-a4f1-9f6b03fb8a34",
  "streamKey": "s_7c1c4c8a3c0b4d4aa4f19f6b03fb8a34",
  "title": "Clase 01 - WebRTC",
  "description": "Demo WebRTC → HLS",
  "status": "CREATED",
  "createdAt": "2026-01-22T10:00:00Z",
  "startedAt": null,
  "endedAt": null
}
cURL
curl -X POST "https://taller.ourshop.work/api/v1/streams" \
  -H "Content-Type: application/json" \
  -d '{"title":"Clase 01 - WebRTC","description":"Demo WebRTC → HLS"}'
GET
/api/v1/streams?page=0&size=20&search=&fields=title
Response JSON
{
  "items": [
    {
      "id": "7c1c4c8a-3c0b-4d4a-a4f1-9f6b03fb8a34",
      "streamKey": "s_7c1c4c8a3c0b4d4aa4f19f6b03fb8a34",
      "title": "Clase 01 - WebRTC",
      "description": "Demo WebRTC → HLS",
      "status": "CREATED",
      "createdAt": "2026-01-22T10:00:00Z",
      "startedAt": null,
      "endedAt": null
    }
  ],
  "page": 0,
  "size": 20,
  "totalElements": 1,
  "totalPages": 1
}
cURL
curl "https://taller.ourshop.work/api/v1/streams?page=0&size=20"
GET
/api/v1/streams/{id}
cURL
curl "https://taller.ourshop.work/api/v1/streams/7c1c4c8a-3c0b-4d4a-a4f1-9f6b03fb8a34"
PUT
/api/v1/streams/{id}/start
cURL
curl -X PUT "https://taller.ourshop.work/api/v1/streams/7c1c4c8a-3c0b-4d4a-a4f1-9f6b03fb8a34/start"
PUT
/api/v1/streams/{id}/end
cURL
curl -X PUT "https://taller.ourshop.work/api/v1/streams/7c1c4c8a-3c0b-4d4a-a4f1-9f6b03fb8a34/end"
4) WebRTC Config
Endpoints de diagnóstico y para que el cliente obtenga STUN/TURN (ICE servers).

GET
/api/v1/webrtc/health
Response (OK)
{
  "enabled": true,
  "turnConfigured": false,
  "iceServersCount": 2
}
Response (disabled → 503)
{
  "enabled": false,
  "turnConfigured": false,
  "iceServersCount": 0
}
cURL
curl "https://taller.ourshop.work/api/v1/webrtc/health"
GET
/api/v1/webrtc/ice-servers
Response (sin TURN)
{
  "enabled": true,
  "iceServers": [
    { "urls": ["stun:stun.l.google.com:19302", "stun:stun1.l.google.com:19302"] }
  ],
  "turnAvailable": false,
  "turnCredentials": null
}
Response (con TURN)
{
  "enabled": true,
  "iceServers": [
    { "urls": ["stun:stun.l.google.com:19302"] },
    { "urls": ["turn:turn.example.com:3478"], "username": "user", "credential": "pass" }
  ],
  "turnAvailable": true,
  "turnCredentials": { "username": "user", "credential": "pass" }
}
cURL
curl "https://taller.ourshop.work/api/v1/webrtc/ice-servers"
Cómo se usa en JS
const cfg = await fetch('/api/v1/webrtc/ice-servers').then(r => r.json());
const pc = new RTCPeerConnection({ iceServers: cfg.iceServers });
5) WebRTC Signaling (sin sesiones)
El cliente envía offer/ICE y recibe answer + URL HLS. El backend administra el estado interno por streamId.

POST
/api/v1/streams/{streamId}/webrtc/offer
Request JSON
{
  "type": "offer",
  "sdp": "v=0... (SDP OFFER COMPLETO)",
  "streamKey": "s_7c1c4c8a3c0b4d4aa4f19f6b03fb8a34",
  "facing": "user",
  "platform": "web",
  "filtersEnabled": false
}
Response JSON
{
  "type": "answer",
  "sdp": "v=0... (SDP ANSWER COMPLETO)",
  "status": "OK",
  "timestamp": 1769076000000,
  "hlsUrl": "https://taller.ourshop.work/webrtc-hls/s_7c1c4c8a3c0b4d4aa4f19f6b03fb8a34/index.m3u8",
  "streamKey": "s_7c1c4c8a3c0b4d4aa4f19f6b03fb8a34"
}
cURL
curl -X POST "https://taller.ourshop.work/api/v1/streams/7c1c4c8a-3c0b-4d4a-a4f1-9f6b03fb8a34/webrtc/offer" \
  -H "Content-Type: application/json" \
  -d '{
    "type":"offer",
    "sdp":"v=0...",
    "streamKey":"s_7c1c4c8a3c0b4d4aa4f19f6b03fb8a34",
    "facing":"user",
    "platform":"web",
    "filtersEnabled":false
  }'
JS (mínimo)
// 1) createOffer + setLocalDescription
const offer = await pc.createOffer({ offerToReceiveAudio: true, offerToReceiveVideo: true });
await pc.setLocalDescription(offer);

// 2) POST /offer
const answer = await fetch(`/api/v1/streams/${streamId}/webrtc/offer`, {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ sdp: offer.sdp, type: offer.type, streamKey, platform: 'web' })
}).then(r => r.json());

// 3) setRemoteDescription
await pc.setRemoteDescription({ type: 'answer', sdp: answer.sdp });

// 4) usar answer.hlsUrl para reproducir HLS
POST
/api/v1/streams/{streamId}/webrtc/ice
Request JSON
{
  "candidate": "candidate:842163049 1 udp 1677729535 192.168.1.10 50463 typ srflx raddr 0.0.0.0 rport 0",
  "sdpMid": "0",
  "sdpMLineIndex": 0
}
Response
// 204 No Content
cURL
curl -X POST "https://taller.ourshop.work/api/v1/streams/7c1c4c8a-3c0b-4d4a-a4f1-9f6b03fb8a34/webrtc/ice" \
  -H "Content-Type: application/json" \
  -d '{"candidate":"candidate:...","sdpMid":"0","sdpMLineIndex":0}'
JS (trickle ICE)
pc.onicecandidate = (ev) => {
  if (!ev.candidate) return;
  fetch(`/api/v1/streams/${streamId}/webrtc/ice`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      candidate: ev.candidate.candidate,
      sdpMid: ev.candidate.sdpMid,
      sdpMLineIndex: ev.candidate.sdpMLineIndex
    })
  });
};
DELETE
/api/v1/streams/{streamId}/webrtc
Response
// 204 No Content
cURL
curl -X DELETE "https://taller.ourshop.work/api/v1/streams/7c1c4c8a-3c0b-4d4a-a4f1-9f6b03fb8a34/webrtc"
6) HLS (Playback)
Estos endpoints sirven archivos desde disco. Normalmente los consume hls.js; no requieren JSON.

GET
/webrtc-hls/{streamKey}/index.m3u8
Ejemplo
GET https://taller.ourshop.work/webrtc-hls/s_7c1c4c8a3c0b4d4aa4f19f6b03fb8a34/index.m3u8
Notas
- Content-Type: application/vnd.apple.mpegurl
- Cache-Control: no-store
GET
/webrtc-hls/{streamKey}/{segment}.ts
Ejemplo
GET https://taller.ourshop.work/webrtc-hls/s_7c1c4c8a3c0b4d4aa4f19f6b03fb8a34/000001.ts
Notas
- Content-Type: video/mp2t
- Cache-Control: public, max-age=30
Mini ejemplo de reproducción (hls.js)
// const video = document.querySelector('video');
// const hlsUrl = answer.hlsUrl;
// if (Hls.isSupported()) {
//   const hls = new Hls();
//   hls.loadSource(hlsUrl);
//   hls.attachMedia(video);
// } else {
//   video.src = hlsUrl; // Safari
// }
7) Errores comunes
503 en /api/v1/webrtc/*: WEBRTC_ENABLED=false o config no cargada.
HLS 404: aún no se generó el playlist/segmento, o el WEBRTC_HLS_OUTPUT_DIR no coincide, o permisos del directorio.
HLS sin segmentos: revisar ffmpeg.log del stream (en el output dir) y puertos UDP/rtp_forward.
ICE falla en redes móviles: configurar TURN y confirmar que Nginx/Firewall permite el tráfico necesario.
8) Variables & Config
Propiedades principales (ver application.yml):

server.port=8087

# Janus
a) JANUS_URL=http://localhost:8088

# WebRTC
WEBRTC_ENABLED=true
WEBRTC_STUN_SERVERS=stun:stun.l.google.com:19302,stun:stun1.l.google.com:19302
WEBRTC_TURN_SERVER=
WEBRTC_TURN_USERNAME=
WEBRTC_TURN_CREDENTIAL=

# HLS
WEBRTC_HLS_OUTPUT_DIR=/var/lib/ourshop/webrtc-hls
WEBRTC_HLS_PUBLIC_BASE_URL=https://taller.ourshop.work
Output dir en VPS
sudo mkdir -p /var/lib/ourshop/webrtc-hls
sudo chown -R deploy:deploy /var/lib/ourshop/webrtc-hls
Extra: copiar ejemplos rápido
Tip: selecciona un bloque pre y copia. Si quieres, puedo agregar botones “Copy” en cada bloque (JS) para que sea más cómodo.