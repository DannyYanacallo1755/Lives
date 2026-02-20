# 🔧 Configuración de Variables de Entorno

## ✅ Configuración Actual

El proyecto usa **variables de entorno** para configuración flexible.

### 📁 Estructura de Configuración

```
lib_nuevo/
├── core/
│   └── config/
│       └── environment.dart          # ← Maneja todas las variables de entorno
└── .env.example                      # ← Ejemplo de configuración
```

---

## 🚀 Cómo Usar Variables de Entorno

### Opción 1: Usando --dart-define (Recomendado)

```bash
flutter run --dart-define=API_BASE_URL=https://taller.ourshop.work \
            --dart-define=VIDEO_WIDTH=1920 \
            --dart-define=VIDEO_HEIGHT=1080 \
            --dart-define=FRAME_RATE=60 \
            --dart-define=BITRATE=6000 \
            --dart-define=DEBUG_MODE=true \
            --dart-define=ENABLE_LOGGING=true
```

### Opción 2: Crear script de ejecución

Crea un archivo `run_dev.sh`:

```bash
#!/bin/bash
flutter run \
  --dart-define=API_BASE_URL=https://taller.ourshop.work \
  --dart-define=VIDEO_WIDTH=1920 \
  --dart-define=VIDEO_HEIGHT=1080 \
  --dart-define=FRAME_RATE=60 \
  --dart-define=BITRATE=6000 \
  --dart-define=DEBUG_MODE=true \
  --dart-define=ENABLE_LOGGING=true
```

Dar permisos y ejecutar:
```bash
chmod +x run_dev.sh
./run_dev.sh
```

### Opción 3: VS Code launch.json

Crea `.vscode/launch.json`:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Live Stream App (Dev)",
      "request": "launch",
      "type": "dart",
      "program": "lib/main.dart",
      "args": [
        "--dart-define=API_BASE_URL=https://taller.ourshop.work",
        "--dart-define=VIDEO_WIDTH=1920",
        "--dart-define=VIDEO_HEIGHT=1080",
        "--dart-define=FRAME_RATE=60",
        "--dart-define=BITRATE=6000",
        "--dart-define=DEBUG_MODE=true",
        "--dart-define=ENABLE_LOGGING=true"
      ]
    },
    {
      "name": "Live Stream App (Production)",
      "request": "launch",
      "type": "dart",
      "program": "lib/main.dart",
      "args": [
        "--dart-define=API_BASE_URL=https://api.production.com",
        "--dart-define=VIDEO_WIDTH=1920",
        "--dart-define=VIDEO_HEIGHT=1080",
        "--dart-define=FRAME_RATE=60",
        "--dart-define=BITRATE=6000",
        "--dart-define=DEBUG_MODE=false",
        "--dart-define=ENABLE_LOGGING=false"
      ]
    }
  ]
}
```

---

## 📋 Variables Disponibles

| Variable | Tipo | Default | Descripción |
|----------|------|---------|-------------|
| `API_BASE_URL` | String | `https://taller.ourshop.work` | URL del backend |
| `VIDEO_WIDTH` | int | `1920` | Ancho del video |
| `VIDEO_HEIGHT` | int | `1080` | Alto del video |
| `FRAME_RATE` | int | `60` | FPS del video |
| `BITRATE` | int | `6000` | Bitrate en kbps |
| `DEBUG_MODE` | bool | `true` | Habilita modo debug |
| `ENABLE_LOGGING` | bool | `true` | Habilita logs |

---

## 🎯 Uso en el Código

### Acceder a variables:

```dart
import 'package:your_app/core/config/environment.dart';

// URL del backend
final url = Environment.apiBaseUrl;

// Configuración de video
final width = Environment.defaultVideoWidth;
final height = Environment.defaultVideoHeight;

// Debug
if (Environment.isDebug) {
  print('Modo desarrollo');
}
```

### Ejemplo en ApiConstants:

```dart
import '../config/environment.dart';

class ApiConstants {
  static String get baseUrl => Environment.apiBaseUrl;
  // ...
}
```

---

## 🏭 Ambientes Diferentes

### Desarrollo
```bash
--dart-define=API_BASE_URL=https://dev.ourshop.work
--dart-define=DEBUG_MODE=true
--dart-define=ENABLE_LOGGING=true
```

### Staging
```bash
--dart-define=API_BASE_URL=https://staging.ourshop.work
--dart-define=DEBUG_MODE=true
--dart-define=ENABLE_LOGGING=true
```

### Producción
```bash
--dart-define=API_BASE_URL=https://taller.ourshop.work
--dart-define=DEBUG_MODE=false
--dart-define=ENABLE_LOGGING=false
```

---

## 🔐 Buenas Prácticas

1. **Nunca** hagas commit de valores sensibles
2. Usa `.env.example` para documentar variables requeridas
3. Usa diferentes valores para dev/staging/prod
4. Documenta cada variable en el README

---

## ⚠️ Importante para el Curso

Para simplificar en el curso, los valores por defecto están configurados en `environment.dart`:

```dart
static const String apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'https://taller.ourshop.work', // ← Valor por defecto
);
```

**Esto significa que si NO pasas `--dart-define`, usará los defaults.**

Así los estudiantes pueden ejecutar directamente:
```bash
flutter run  # ← Usa los valores por defecto
```

---

## 📚 Para Aprender Más

- [Flutter Environment Variables](https://dart.dev/guides/language/language-tour#compile-time-constants)
- [--dart-define Documentation](https://flutter.dev/docs/deployment/flavors)
- [Best Practices for Environment Configuration](https://docs.flutter.dev/deployment/flavors)

---

**¡Ahora tu app está lista para múltiples ambientes! 🚀**
