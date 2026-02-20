# 📱 Live Streaming Flutter - Arquitectura Simple

## 🎯 Arquitectura del Proyecto

Este proyecto usa una arquitectura **simple y directa** pensada para enseñar en cursos:

```
┌─────────────────────────────────────────┐
│              UI (Pages)                  │
│   - CreateLiveStreamPage                │
│   - LiveStreamBroadcastingPage          │
└──────────────┬──────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────┐
│            BLoC (State)                  │
│   - LiveStreamBloc                       │
│   - WebRTCBloc                           │
└──────────────┬──────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────┐
│          Services (HTTP)                 │
│   - LiveStreamService                    │
│   - WebRTCService                        │
└──────────────┬──────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────┐
│      Models (JSON ↔ Dart)               │
│   - LiveStream                           │
│   - StreamStats                          │
│   - IceServer                            │
└─────────────────────────────────────────┘
```

### ✅ Por qué es simple

**No usamos:**
- ❌ Clean Architecture (demasiadas capas)
- ❌ Repository Pattern (abstracción innecesaria)
- ❌ UseCases (capa extra sin beneficio)
- ❌ DataSources (sobre-ingeniería)
- ❌ Dartz (funcional complejo)

**Usamos:**
- ✅ Models: Clases simples con `fromJson` / `toJson`
- ✅ Services: HTTP calls directos con Dio
- ✅ BLoC: State management con `try-catch`
- ✅ Dependency Injection: GetIt básico

---

## 📁 Estructura de Carpetas

```
lib_nuevo/
├── models/                    # 📦 Modelos de datos
│   ├── live_stream.dart      # LiveStream con JSON
│   ├── stream_stats.dart     # Estadísticas WebRTC
│   └── ice_server.dart       # Servidores STUN/TURN
│
├── services/                  # 🌐 Servicios HTTP
│   ├── live_stream_service.dart  # API de streams
│   └── webrtc_service.dart      # WebRTC + Signaling
│
├── features/live_streaming/
│   └── presentation/
│       ├── bloc/             # 🔄 State Management
│       │   ├── live_stream_bloc.dart
│       │   ├── live_stream_event.dart
│       │   ├── live_stream_state.dart
│       │   ├── webrtc_bloc.dart
│       │   ├── webrtc_event.dart
│       │   └── webrtc_state.dart
│       │
│       ├── pages/            # 📱 Pantallas
│       │   ├── create_live_stream_page.dart
│       │   └── live_stream_broadcasting_page.dart
│       │
│       └── widgets/          # 🧩 Componentes UI
│           ├── stream_controls_widget.dart
│           └── stream_stats_widget.dart
│
├── core/
│   ├── config/
│   │   └── environment.dart  # Variables de entorno
│   ├── constants/
│   │   ├── api_constants.dart
│   │   └── webrtc_constants.dart
│   └── utils/
│       └── logger.dart
│
└── injection_container.dart  # 💉 Dependency Injection
```

---

## 🚀 Flujo de Datos

### Ejemplo: Crear un Live Stream

```dart
// 1️⃣ Usuario presiona botón
onPressed: () {
  context.read<LiveStreamBloc>().add(
    CreateLiveStreamEvent(
      title: 'Mi Stream',
      description: 'Descripción',
    ),
  );
}

// 2️⃣ BLoC recibe evento
class LiveStreamBloc {
  Future<void> _onCreateLiveStream(...) async {
    try {
      // 3️⃣ Llama service directamente
      final liveStream = await liveStreamService.createLiveStream(
        title: event.title,
        description: event.description,
      );
      
      // 4️⃣ Emite nuevo estado
      emit(LiveStreamCreated(liveStream: liveStream));
    } catch (e) {
      emit(LiveStreamError(message: e.toString()));
    }
  }
}

// 5️⃣ Service hace HTTP call
class LiveStreamService {
  Future<LiveStream> createLiveStream(...) async {
    final response = await _dio.post('/api/v1/streams', data: {...});
    return LiveStream.fromJson(response.data);
  }
}

// 6️⃣ UI reacciona al estado
BlocBuilder<LiveStreamBloc, LiveStreamState>(
  builder: (context, state) {
    if (state is LiveStreamCreated) {
      return Text('Stream creado: ${state.liveStream.streamKey}');
    }
    return SizedBox.shrink();
  },
)
```

---

## 🔧 Componentes Principales

### 1️⃣ Models (Modelos de Datos)

```dart
// Clases simples con JSON serialization
class LiveStream extends Equatable {
  final String streamId;
  final String streamKey;
  final String title;
  final String status;

  // Constructor, fromJson, toJson
  factory LiveStream.fromJson(Map<String, dynamic> json) => ...
  Map<String, dynamic> toJson() => ...
}
```

### 2️⃣ Services (Lógica HTTP)

```dart
class LiveStreamService {
  final Dio _dio;

  LiveStreamService(this._dio);

  // Métodos simples con try-catch
  Future<LiveStream> createLiveStream({
    required String title,
    String? description,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.createStream(),
        data: {'title': title, 'description': description},
      );
      return LiveStream.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Error: ${e.message}');
    }
  }
}
```

### 3️⃣ BLoC (State Management)

```dart
class LiveStreamBloc extends Bloc<LiveStreamEvent, LiveStreamState> {
  final LiveStreamService liveStreamService;

  LiveStreamBloc({required this.liveStreamService}) 
    : super(LiveStreamInitial()) {
    on<CreateLiveStreamEvent>(_onCreateLiveStream);
  }

  // Métodos con try-catch (sin .fold() ni Either)
  Future<void> _onCreateLiveStream(...) async {
    emit(LiveStreamLoading());
    
    try {
      final stream = await liveStreamService.createLiveStream(...);
      emit(LiveStreamCreated(liveStream: stream));
    } catch (e) {
      emit(LiveStreamError(message: e.toString()));
    }
  }
}
```

### 4️⃣ Dependency Injection

```dart
// Inyección simple con GetIt
final sl = GetIt.instance;

Future<void> init() async {
  // Services (singleton)
  sl.registerLazySingleton<LiveStreamService>(
    () => LiveStreamService(sl()),
  );

  // BLoCs (factory - nueva instancia cada vez)
  sl.registerFactory(
    () => LiveStreamBloc(liveStreamService: sl()),
  );

  // Dio
  sl.registerLazySingleton<Dio>(() => Dio(BaseOptions(...)));
}
```

---

## 🌍 Variables de Entorno

```dart
// core/config/environment.dart
class Environment {
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://taller.ourshop.work',
  );

  static const int defaultVideoWidth = int.fromEnvironment(
    'VIDEO_WIDTH',
    defaultValue: 1920,
  );

  static const bool isDebug = bool.fromEnvironment(
    'DEBUG_MODE',
    defaultValue: true,
  );
}
```

### Usar en producción:

```bash
flutter run --dart-define=API_BASE_URL=https://production.com
```

---

## 📝 Comparación con Clean Architecture

| Aspecto | Clean Architecture | Nuestra Arquitectura |
|---------|-------------------|----------------------|
| **Capas** | Data → Domain → Presentation | Services → BLoC → UI |
| **Archivos** | 47 archivos (3 capas) | 20 archivos (directo) |
| **Complejidad** | Alta (interfaces, abstracciones) | Baja (clases concretas) |
| **Error Handling** | `Either<Failure, Success>` | `try-catch` |
| **Curva aprendizaje** | Empinada | Suave |
| **Ideal para** | Empresas grandes | Cursos, MVPs |

---

## 🎓 Conceptos para Enseñar

1. **Models**: Cómo convertir JSON a objetos Dart
2. **Services**: HTTP calls con Dio, manejo de errores
3. **BLoC**: Events → States, async/await
4. **Dependency Injection**: GetIt básico
5. **Environment Variables**: Configuración con `--dart-define`

---

## 🛠️ Tecnologías

- **Flutter**: Framework UI
- **BLoC**: State Management
- **Dio**: HTTP Client
- **GetIt**: Dependency Injection
- **Equatable**: Value equality
- **flutter_webrtc**: WebRTC para streaming

---

## 📚 Siguiente Paso

Lee la documentación de cada componente:

1. `models/` - Entender estructura de datos
2. `services/` - Ver cómo se hacen HTTP calls
3. `features/live_streaming/presentation/bloc/` - Aprender BLoC pattern
4. `injection_container.dart` - Entender DI

---

## ✨ Ventajas de esta Arquitectura

✅ **Fácil de entender**: Sin capas complejas  
✅ **Rápido de implementar**: Menos boilerplate  
✅ **Mantenible**: Todo el código relacionado junto  
✅ **Testeable**: Services y BLoCs aislados  
✅ **Escalable**: Agregar features es simple  

---

**Hecho para cursos de Flutter 📱**
