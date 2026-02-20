# Flutter WebRTC Custom Plugin con Filtros

Este es un fork personalizado del plugin `flutter_webrtc` versión 1.2.0 que incluye soporte para filtros de belleza y fondos virtuales.

## 🚀 Características Nuevas

### Filtros de Belleza
- **Suavizado de piel** (Smooth): Reduce imperfecciones
- **Blanqueamiento** (White): Efecto de blanqueamiento de piel
- **Adelgazar rostro** (Thin Face): Efecto de adelgazamiento facial
- **Agrandar ojos** (Big Eyes): Agranda los ojos
- **Labial** (Lipstick): Aplicación de color de labios
- **Rubor** (Blusher): Aplicación de rubor en mejillas

### Fondos Virtuales
- **Desenfoque** (Blur): Desenfocar el fondo
- **Imagen personalizada**: Reemplazar fondo con imagen
- **Color sólido**: Fondo de color uniforme
- **Sin fondo**: Modo normal

## 📋 Uso Básico

### Importar el Plugin

```dart
import 'package:flutter_webrtc/flutter_webrtc.dart';
```

### Aplicar Filtros de Belleza

```dart
// Crear configuración de filtros
const filters = BeautyFilters(
  smoothValue: 0.5,     // 50% de suavizado
  whiteValue: 0.2,      // 20% de blanqueamiento
  bigEyeValue: 0.1,     // 10% de agrandamiento de ojos
  thinFaceValue: 0.03,  // 3% de adelgazamiento
  lipstickValue: 0.3,   // 30% de intensidad de labial
  blusherValue: 0.2,    // 20% de intensidad de rubor
);

// Aplicar filtros
await FilterHelper.applyBeautyFilters(filters);
```

### Aplicar Fondo Virtual

```dart
// Fondo con desenfoque
const backgroundBlur = VirtualBackground(
  type: VirtualBackgroundType.blur,
  blurStrength: 0.8,
  enabled: true,
);

// Fondo con imagen personalizada
const backgroundImage = VirtualBackground(
  type: VirtualBackgroundType.image,
  imagePath: '/path/to/background.jpg',
  enabled: true,
);

// Fondo de color sólido
const backgroundColor = VirtualBackground(
  type: VirtualBackgroundType.color,
  color: 0xFF00FF00, // Verde
  enabled: true,
);

// Aplicar fondo virtual
await FilterHelper.applyVirtualBackground(backgroundBlur);
```

### Métodos Individuales (Estilo Waterbus)

```dart
// Aplicar filtros individuales
await FilterHelper.setSmoothValue(0.5);
await FilterHelper.setWhiteValue(0.2);
await FilterHelper.setBigEyeValue(0.1);
await FilterHelper.setThinFaceValue(0.03);
await FilterHelper.setLipstickValue(0.3);
await FilterHelper.setBlusherValue(0.2);
```

### Limpiar Filtros

```dart
// Limpiar todos los filtros
await FilterHelper.clearAllFilters();
```

### Verificar Capacidades

```dart
// Obtener capacidades soportadas por la plataforma
final capabilities = await FilterHelper.getFilterCapabilities();

if (capabilities['beautyFilters'] == true) {
  // Los filtros de belleza están disponibles
}

if (capabilities['virtualBackground'] == true) {
  // Los fondos virtuales están disponibles
}

if (capabilities['gpuAcceleration'] == true) {
  // La aceleración GPU está disponible
}
```

## 🛠️ Estado de Implementación

### ✅ Completado
- [x] Modelos de datos (`BeautyFilters`, `VirtualBackground`)
- [x] Interfaz Dart (`FilterHelper`, `FilterProcessor`)
- [x] Estructura del plugin modificada
- [x] Integración con proyecto principal

### 🔧 En Progreso
- [ ] Implementación nativa Android (Java/Kotlin + C++)
- [ ] Implementación nativa iOS (Objective-C/Swift + Core Image)
- [ ] Implementación Web (JavaScript + WebGL)
- [ ] Comunicación entre Dart y código nativo

### 📋 Pendiente
- [ ] Integración con GPUPixel (Android/iOS)
- [ ] Integración con MediaPipe (Fondo virtual)
- [ ] Testing completo en dispositivos
- [ ] Optimización de rendimiento
- [ ] Documentación completa

## 🏗️ Arquitectura de Implementación

```
flutter_webrtc_custom/
├── lib/
│   ├── src/
│   │   └── filters.dart                    # ✅ API Dart de filtros
│   └── flutter_webrtc.dart                # ✅ Export principal
├── android/
│   └── src/main/java/com/cloudwebrtc/webrtc/
│       ├── filters/                        # 🔧 Filtros Android
│       │   ├── BeautyFilterProcessor.java  # TODO: Implementar
│       │   └── VirtualBackgroundProcessor.java
│       └── native/                         # 🔧 Código C++
├── ios/
│   └── Classes/
│       ├── Filters/                        # 🔧 Filtros iOS
│       │   ├── BeautyFilterProcessor.h/m   # TODO: Implementar
│       │   └── VirtualBackgroundProcessor.h/m
│       └── VideoProcessingAdapter.h/m      # ✅ Existente
└── web/
    └── assets/
        └── js/
            └── filters/                    # 🔧 Filtros Web
                ├── beauty_filters.js       # TODO: Implementar
                └── virtual_background.js
```

## 🚨 Dependencias Nativas Requeridas

### Android
- **OpenCV**: Para procesamiento de imágenes
- **MediaPipe**: Para segmentación de fondo
- **GPUPixel**: Para filtros de belleza (opcional)

### iOS
- **Core Image**: Para procesamiento de imágenes
- **Vision Framework**: Para segmentación de personas
- **GPUPixel**: Para filtros de belleza (opcional)

### Web
- **MediaPipe Tasks Vision**: Para segmentación
- **WebGL**: Para filtros con GPU
- **Canvas API**: Para procesamiento de imágenes

## 📝 Notas de Desarrollo

### Diferencias con flutter_webrtc Original
1. **Nuevos archivos**: `src/filters.dart`
2. **Export adicional**: Filtros exportados en `flutter_webrtc.dart`
3. **Versión modificada**: `1.2.0+filters.1`
4. **Nombre del plugin**: `flutter_webrtc_filters` (para evitar conflictos)

### Compatibilidad
- ✅ **Retrocompatible**: Todas las APIs existentes funcionan igual
- ✅ **Opcional**: Los filtros son una característica adicional opcional
- ✅ **Graceful fallback**: Si los filtros no están disponibles, las funciones base continúan funcionando

### Integración con Waterbus
- 📚 **Inspirado en**: Arquitectura y diseño de Waterbus
- 🔄 **Adaptado para**: flutter_webrtc original en lugar de flutter_webrtc_plus
- ⚡ **Optimizado para**: Mejor rendimiento y compatibilidad

## 🔗 Referencias

- [Flutter WebRTC Original](https://pub.dev/packages/flutter_webrtc)
- [Waterbus Project](https://github.com/waterbustech/waterbus)
- [GPUPixel](https://github.com/pixpark/gpupixel)
- [MediaPipe](https://mediapipe.dev/)

---

## 🚀 Próximos Pasos

1. **Implementar comunicación nativa**: Method channels entre Dart y código nativo
2. **Agregar procesadores nativos**: Implementación real de filtros en Android/iOS
3. **Testing**: Pruebas en dispositivos reales
4. **Optimización**: Mejorar rendimiento y uso de memoria
5. **Documentación**: Guías completas de uso