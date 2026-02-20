# 🔧 Diagnóstico: Forzar TURN Relay

## 🎯 Problema

Tu backend dice que **NO recibe paquetes** pese a que:
- ✅ ICE se conecta exitosamente
- ✅ Peer connection en estado "connected"
- ✅ Codecs de audio/video activos

## 🔍 ¿Por qué sucede esto?

WebRTC intenta usar la conexión más eficiente:

### Prioridad de Conexiones ICE:
1. **Host** (conexión directa) - Máxima prioridad
2. **Server Reflexive (srflx)** - Usa STUN para obtener IP pública
3. **Relay** - Usa TURN como intermediario (última opción)

**El problema:** Si tu backend está detrás de un firewall restrictivo:
- Acepta la conexión ICE inicial
- Pero bloquea los paquetes RTP que vienen directamente
- Necesita que TODO el tráfico pase por TURN relay

## ✅ Solución: Forzar Relay-Only Mode

### Paso 1: Activar Modo Relay

Edita: `lib/core/constants/webrtc_constants.dart`

```dart
/// DIAGNÓSTICO: Forzar uso de TURN relay
static const bool forceRelayOnly = true; // ⚠️ Cambiar a true
```

### Paso 2: Ejecutar la App

Verás estos logs:

```
⚠️ FORCING RELAY-ONLY mode (iceTransportPolicy: relay)
   This will ONLY use TURN server - no direct connections
📋 Peer connection config: {
   iceServers: [...],
   iceTransportPolicy: relay  ← CLAVE
}
```

### Paso 3: Observar ICE Candidates

**Antes (sin relay-only):**
```
🧊 ICE Candidate #1: host (127.0.0.1)
🧊 ICE Candidate #2: host (::1)
🧊 ICE Candidate #3: srflx (tu IP pública)
✅ ICE: CONNECTED (usando host o srflx)
❌ Backend: No recibo paquetes
```

**Después (con relay-only):**
```
🧊 ICE Candidate #1: relay (TURN server)
🧊 ICE Candidate #2: relay (TURN server)
🔍 ICE CHECKING connectivity...
   RELAY MODE: Testing TURN server connection...
```

## 📊 Resultados del Diagnóstico

### Escenario A: ICE se conecta con relay ✅

```
✅ ICE connection CONNECTED
   RELAY MODE: All traffic is going through TURN server
✅ Peer connection CONNECTED
   RELAY MODE: Connected through TURN server successfully
```

**Conclusión:**
- ✅ Tu teléfono puede llegar al TURN
- ✅ El backend necesita relay mode
- 🎯 **Solución:** Dejar `forceRelayOnly = true` en producción

### Escenario B: ICE se queda en "checking" ❌

```
🔍 ICE CHECKING connectivity...
   RELAY MODE: Testing TURN server connection...
⏱️ (pasan varios segundos)
❌ ICE connection FAILED!
   RELAY MODE FAILED: Your device cannot reach the TURN server
   Check: 1) TURN server URL, 2) Credentials, 3) Firewall/Network
```

**Conclusión:**
- ❌ Tu teléfono NO puede llegar al TURN
- 🔍 **Revisar:**
  1. ¿Está el TURN server corriendo en `taller.ourshop.work:3478`?
  2. ¿Las credenciales son correctas?
  3. ¿Tu red móvil/WiFi bloquea el puerto 3478?

## 🌐 Verificar TURN Server

Tu configuración actual (de los logs):

```json
{
  "urls": [
    "turn:taller.ourshop.work:3478?transport=udp",
    "turn:taller.ourshop.work:3478?transport=tcp"
  ],
  "credential": "taller@333*2026",
  "username": "ourshop"
}
```

### Prueba Manual del TURN:

```bash
# Instalar herramienta de prueba
npm install -g turnserver-test

# Probar TURN server
turnserver-test taller.ourshop.work:3478 \
  --username=ourshop \
  --credential=taller@333*2026
```

## 🎯 Recomendaciones

### Para Desarrollo:
- ✅ Usar `forceRelayOnly = true` si backend lo requiere
- ⚠️ Puede aumentar latencia (~50-100ms extra)
- ⚠️ Consume más recursos del TURN server

### Para Producción:

#### Opción 1: Relay para todos
```dart
static const bool forceRelayOnly = true;
```
**Pros:** Funciona siempre
**Contras:** Mayor latencia, más carga en TURN

#### Opción 2: Arreglar backend
Configurar backend para aceptar conexiones directas:
- Abrir puertos para RTP (UDP)
- Configurar firewall correctamente
- Habilitar STUN responses

#### Opción 3: Híbrido (ideal)
Dejar `forceRelayOnly = false` pero asegurar TURN funciona:
- WebRTC intentará conexión directa primero
- Si falla, usará TURN automáticamente
- Mejor balance entre rendimiento y compatibilidad

## 📝 Checklist de Diagnóstico

- [ ] Activar `forceRelayOnly = true`
- [ ] Ejecutar app y verificar logs
- [ ] Observar qué ICE candidates se generan
- [ ] Verificar si ICE se conecta o falla
- [ ] Consultar con backend si ahora recibe paquetes
- [ ] Si funciona → el problema era la política ICE
- [ ] Si no funciona → el problema es el TURN server

## 🔄 Volver al Modo Normal

Cuando termines el diagnóstico:

```dart
static const bool forceRelayOnly = false; // Volver al default
```

Esto permitirá que WebRTC use la mejor conexión disponible.

---

**Última actualización:** 23 de enero 2026
