# INSTRUCCIONES DE INSTALACIÓN

## 📦 Cómo usar este código en tu nuevo proyecto Flutter

### Paso 1: Crear nuevo proyecto Flutter
```bash
flutter create mi_app_live_streaming
cd mi_app_live_streaming
```

### Paso 2: Copiar el código
```bash
# Elimina la carpeta lib existente
rm -rf lib/

# Copia el contenido de lib_nuevo a lib
cp -r /ruta/a/lib_nuevo lib/
```

### Paso 3: Configurar pubspec.yaml
Copia el contenido de `PUBSPEC_EXAMPLE.yaml` a tu `pubspec.yaml`

**IMPORTANTE:** Ajusta la ruta de tu fork de WebRTC:
```yaml
flutter_webrtc:
  path: ../plugins/flutter_webrtc_custom  # Ajusta esta ruta
```

### Paso 4: Instalar dependencias
```bash
flutter pub get
```

### Paso 5: Configurar permisos

#### Android (`android/app/src/main/AndroidManifest.xml`)
Añade estos permisos dentro de `<manifest>`:
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
<uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS" />
```

#### iOS (`ios/Runner/Info.plist`)
Añade estas claves dentro de `<dict>`:
```xml
<key>NSCameraUsageDescription</key>
<string>Necesitamos acceso a tu cámara para transmitir en vivo</string>
<key>NSMicrophoneUsageDescription</key>
<string>Necesitamos acceso a tu micrófono para transmitir audio</string>
```

### Paso 6: Ejecutar
```bash
# En Android
flutter run

# En iOS
flutter run --device-id <tu_device_id>
```

---

## 🎯 Estructura del Proyecto

```
lib/
├── core/                           # Código compartido
│   ├── constants/
│   │   ├── api_constants.dart      # URLs y endpoints
│   │   └── webrtc_constants.dart   # Configuración WebRTC
│   ├── error/
│   │   ├── exceptions.dart         # Excepciones personalizadas
│   │   └── failures.dart           # Tipos de fallos
│   ├── network/
│   │   └── dio_client.dart         # Cliente HTTP
│   ├── usecases/
│   │   └── usecase.dart            # Clase base de casos de uso
│   └── utils/
│       └── logger.dart             # Sistema de logging
│
├── features/live_streaming/
│   ├── data/
│   │   ├── datasources/            # Comunicación con API
│   │   │   ├── live_stream_remote_data_source.dart
│   │   │   └── webrtc_remote_data_source.dart
│   │   ├── models/                 # Modelos de datos (JSON)
│   │   │   ├── live_stream_model.dart
│   │   │   ├── ice_server_model.dart
│   │   │   ├── webrtc_config_model.dart
│   │   │   └── stream_stats_model.dart
│   │   └── repositories/           # Implementaciones
│   │       ├── live_stream_repository_impl.dart
│   │       └── webrtc_repository_impl.dart
│   │
│   ├── domain/
│   │   ├── entities/               # Entidades de negocio
│   │   │   ├── live_stream.dart
│   │   │   ├── ice_server.dart
│   │   │   ├── webrtc_config.dart
│   │   │   └── stream_stats.dart
│   │   ├── repositories/           # Interfaces
│   │   │   ├── live_stream_repository.dart
│   │   │   └── webrtc_repository.dart
│   │   └── usecases/               # Lógica de negocio
│   │       ├── create_live_stream.dart
│   │       ├── delete_live_stream.dart
│   │       ├── get_ice_servers.dart
│   │       ├── setup_local_media.dart
│   │       ├── start_webrtc_stream.dart
│   │       └── send_ice_candidate.dart
│   │
│   └── presentation/
│       ├── bloc/                   # Manejo de estado
│       │   ├── live_stream_bloc.dart
│       │   ├── live_stream_event.dart
│       │   ├── live_stream_state.dart
│       │   ├── webrtc_bloc.dart
│       │   ├── webrtc_event.dart
│       │   └── webrtc_state.dart
│       ├── pages/                  # Páginas
│       │   ├── create_live_stream_page.dart
│       │   └── live_stream_broadcasting_page.dart
│       └── widgets/                # Widgets reutilizables
│           ├── stream_controls_widget.dart
│           └── stream_stats_widget.dart
│
├── injection_container.dart        # DI con GetIt
├── app.dart                        # Configuración de la app
└── main.dart                       # Punto de entrada
```

---

## 🔧 Características Implementadas

### ✅ Clean Architecture
- Separación en capas: Data, Domain, Presentation
- Inversión de dependencias
- Principios SOLID

### ✅ BLoC Pattern
- LiveStreamBloc: Gestión de streams
- WebRTCBloc: Gestión de conexión WebRTC
- Estados y eventos bien definidos

### ✅ Dependency Injection
- GetIt para inyección de dependencias
- Lazy singletons para repositorios
- Factory para BLoCs

### ✅ Error Handling
- Excepciones tipadas (ServerException, NetworkException, etc.)
- Failures para la capa de dominio
- Either<Failure, Success> con dartz

### ✅ WebRTC Completo
- Configuración automática de ICE servers
- Trickle ICE (envío individual de candidatos)
- SDP Offer/Answer exchange
- Control de bitrate (6 Mbps)
- Estadísticas en tiempo real

### ✅ UI/UX
- Formulario de creación de stream
- Preview de cámara en tiempo real
- Controles de transmisión (play/stop, audio, video, cambiar cámara)
- Estadísticas visuales (bitrate, packets, latency)
- Indicador LIVE

---

## 🎬 Flujo de Usuario

1. **Usuario abre la app** → Pantalla de creación
2. **Ingresa título y descripción** → Presiona "Create Live Stream"
3. **Backend crea stream** → Retorna streamId y streamKey
4. **App inicializa WebRTC** → Obtiene ICE servers
5. **Setup de cámara** → Preview visible
6. **Usuario presiona START** → Comienza transmisión
7. **ICE candidates se envían automáticamente** → 3-10 candidatos
8. **SDP Offer/Answer exchange** → Conexión establecida
9. **Stream en vivo** → Usuario ve estadísticas en tiempo real
10. **Usuario presiona STOP** → Stream termina, recursos liberados

---

## 📊 Endpoints Utilizados

### Base URL
```
https://taller.ourshop.work
```

### Live Streams
```
POST   /api/v1/streams              → Crear stream
GET    /api/v1/streams/{streamId}   → Obtener stream
DELETE /api/v1/streams/{streamId}   → Eliminar stream
```

### WebRTC
```
GET    /api/v1/webrtc/ice-servers           → ICE servers
POST   /api/v1/webrtc/{streamKey}/offer     → Enviar SDP offer
POST   /api/v1/webrtc/{streamKey}/ice       → Enviar ICE candidate
DELETE /api/v1/streams/{streamId}/webrtc    → Cerrar conexión
```

### HLS
```
GET /webrtc-hls/{streamKey}/index.m3u8      → Playlist HLS
```

---

## 🐛 Debugging

### Logs
Todos los logs usan `AppLogger`:
```dart
AppLogger.i('Info message');
AppLogger.w('Warning message');
AppLogger.e('Error message', exception, stackTrace);
```

### Estados de Conexión
```
WebRTCInitial → WebRTCLoading → WebRTCInitialized → 
MediaSetupComplete → StreamingActive → StreamingStopped
```

### Verificar ICE Candidates
Busca en los logs:
```
[DIO] POST /api/v1/webrtc/{streamKey}/ice
Sending ICE candidate 1
Sending ICE candidate 2
...
```

---

## 🚀 Próximos Pasos

Después de pegar el código:

1. ✅ Instalar dependencias
2. ✅ Configurar permisos (Android/iOS)
3. ✅ Ajustar ruta de `flutter_webrtc_custom`
4. ✅ Ejecutar y probar
5. 🔜 Agregar tests
6. 🔜 Implementar reconexión automática
7. 🔜 Añadir filtros de video (usando tu fork)

---

## 📞 Soporte

Si encuentras errores o tienes dudas:
1. Revisa los logs en consola
2. Verifica la configuración de permisos
3. Confirma que el backend esté accesible
4. Asegúrate de que tu fork de WebRTC esté en la ruta correcta

---

**¡Listo para crear tu proyecto! 🎉**
