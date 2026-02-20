// FILTROS DE BELLEZA Y FONDO VIRTUAL PARA FLUTTER WEBRTC
// Basado en la implementación de Waterbus pero adaptado para flutter_webrtc original

import 'dart:async';
import 'package:flutter/services.dart';

/// Modelo de filtros de belleza
class BeautyFilters {
  //  FILTROS DE BELLEZA ORIGINALES (mantenidos intactos)
  final double smoothValue;    // 0.0 - 1.0 (suavizado de piel)
  final double whiteValue;     // 0.0 - 0.5 (blanqueamiento)
  final double thinFaceValue;  // 0.0 - 0.05 (adelgazar rostro)
  final double bigEyeValue;    // 0.0 - 0.1 (agrandar ojos)
  final double lipstickValue;  // 0.0 - 1.0 (labial)
  final double blusherValue;   // 0.0 - 1.0 (rubor)
  
  //  FILTROS GLOBALES DE IMAGEN (nuevos - tipo TikTok)
  final double brightnessValue;  // 0.0 - 1.0 (brillo global)
  final double contrastValue;    // 0.0 - 1.0 (contraste)
  final double saturationValue;  // 0.0 - 1.0 (saturación/colores vívidos)
  final double vibranceValue;    // 0.0 - 1.0 (vibrance sin sobreexponer)
  final double sharpnessValue;   // 0.0 - 1.0 (nitidez)
  final double warmthValue;      // 0.0 - 1.0 (calidez de color)

  const BeautyFilters({
    // Valores originales
    this.smoothValue = 0.0,
    this.whiteValue = 0.0,
    this.thinFaceValue = 0.0,
    this.bigEyeValue = 0.0,
    this.lipstickValue = 0.0,
    this.blusherValue = 0.0,
    //  CORREGIDO: Valores en 0.0 por defecto para NO degradar calidad
    // Los usuarios pueden activar los filtros manualmente si lo desean
    this.brightnessValue = 0.0,    // Desactivado por defecto
    this.contrastValue = 0.0,      // Desactivado por defecto
    this.saturationValue = 0.0,    // Desactivado por defecto
    this.vibranceValue = 0.0,      // Desactivado por defecto
    this.sharpnessValue = 0.0,     // Desactivado por defecto
    this.warmthValue = 0.0,        // Desactivado por defecto
  });

  BeautyFilters copyWith({
    double? smoothValue,
    double? whiteValue,
    double? thinFaceValue,
    double? bigEyeValue,
    double? lipstickValue,
    double? blusherValue,
    double? brightnessValue,
    double? contrastValue,
    double? saturationValue,
    double? vibranceValue,
    double? sharpnessValue,
    double? warmthValue,
  }) {
    return BeautyFilters(
      smoothValue: smoothValue ?? this.smoothValue,
      whiteValue: whiteValue ?? this.whiteValue,
      thinFaceValue: thinFaceValue ?? this.thinFaceValue,
      bigEyeValue: bigEyeValue ?? this.bigEyeValue,
      lipstickValue: lipstickValue ?? this.lipstickValue,
      blusherValue: blusherValue ?? this.blusherValue,
      brightnessValue: brightnessValue ?? this.brightnessValue,
      contrastValue: contrastValue ?? this.contrastValue,
      saturationValue: saturationValue ?? this.saturationValue,
      vibranceValue: vibranceValue ?? this.vibranceValue,
      sharpnessValue: sharpnessValue ?? this.sharpnessValue,
      warmthValue: warmthValue ?? this.warmthValue,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'smoothValue': smoothValue,
      'whiteValue': whiteValue,
      'thinFaceValue': thinFaceValue,
      'bigEyeValue': bigEyeValue,
      'lipstickValue': lipstickValue,
      'blusherValue': blusherValue,
      'brightnessValue': brightnessValue,
      'contrastValue': contrastValue,
      'saturationValue': saturationValue,
      'vibranceValue': vibranceValue,
      'sharpnessValue': sharpnessValue,
      'warmthValue': warmthValue,
    };
  }

  factory BeautyFilters.fromMap(Map<String, dynamic> map) {
    return BeautyFilters(
      smoothValue: map['smoothValue']?.toDouble() ?? 0.0,
      whiteValue: map['whiteValue']?.toDouble() ?? 0.0,
      thinFaceValue: map['thinFaceValue']?.toDouble() ?? 0.0,
      bigEyeValue: map['bigEyeValue']?.toDouble() ?? 0.0,
      lipstickValue: map['lipstickValue']?.toDouble() ?? 0.0,
      blusherValue: map['blusherValue']?.toDouble() ?? 0.0,
      brightnessValue: map['brightnessValue']?.toDouble() ?? 0.0,
      contrastValue: map['contrastValue']?.toDouble() ?? 0.0,
      saturationValue: map['saturationValue']?.toDouble() ?? 0.0,
      vibranceValue: map['vibranceValue']?.toDouble() ?? 0.0,
      sharpnessValue: map['sharpnessValue']?.toDouble() ?? 0.0,
      warmthValue: map['warmthValue']?.toDouble() ?? 0.0,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is BeautyFilters &&
      other.smoothValue == smoothValue &&
      other.whiteValue == whiteValue &&
      other.thinFaceValue == thinFaceValue &&
      other.bigEyeValue == bigEyeValue &&
      other.lipstickValue == lipstickValue &&
      other.blusherValue == blusherValue &&
      other.brightnessValue == brightnessValue &&
      other.contrastValue == contrastValue &&
      other.saturationValue == saturationValue &&
      other.vibranceValue == vibranceValue &&
      other.sharpnessValue == sharpnessValue &&
      other.warmthValue == warmthValue;
  }

  @override
  int get hashCode {
    return smoothValue.hashCode ^
      whiteValue.hashCode ^
      thinFaceValue.hashCode ^
      bigEyeValue.hashCode ^
      lipstickValue.hashCode ^
      blusherValue.hashCode ^
      brightnessValue.hashCode ^
      contrastValue.hashCode ^
      saturationValue.hashCode ^
      vibranceValue.hashCode ^
      sharpnessValue.hashCode ^
      warmthValue.hashCode;
  }

  @override
  String toString() {
    return 'BeautyFilters(smooth: $smoothValue, white: $whiteValue, thinFace: $thinFaceValue, bigEye: $bigEyeValue, lipstick: $lipstickValue, blusher: $blusherValue, brightness: $brightnessValue, contrast: $contrastValue, saturation: $saturationValue, vibrance: $vibranceValue, sharpness: $sharpnessValue, warmth: $warmthValue)';
  }
}

/// Tipos de fondo virtual
enum VirtualBackgroundType {
  none,        // Sin fondo virtual
  blur,        // Desenfoque del fondo
  image,       // Imagen personalizada
  color,       // Color sólido
}

/// Modelo de fondo virtual
class VirtualBackground {
  final VirtualBackgroundType type;
  final String? imagePath;    // Ruta de imagen para tipo 'image'
  final int? color;           // Color para tipo 'color' (ARGB)
  final double blurStrength;  // Intensidad del desenfoque (0.0 - 1.0)
  final bool enabled;

  const VirtualBackground({
    this.type = VirtualBackgroundType.none,
    this.imagePath,
    this.color,
    this.blurStrength = 0.5,
    this.enabled = false,
  });

  VirtualBackground copyWith({
    VirtualBackgroundType? type,
    String? imagePath,
    int? color,
    double? blurStrength,
    bool? enabled,
  }) {
    return VirtualBackground(
      type: type ?? this.type,
      imagePath: imagePath ?? this.imagePath,
      color: color ?? this.color,
      blurStrength: blurStrength ?? this.blurStrength,
      enabled: enabled ?? this.enabled,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'type': type.index,
      'imagePath': imagePath,
      'color': color,
      'blurStrength': blurStrength,
      'enabled': enabled,
    };
  }

  factory VirtualBackground.fromMap(Map<String, dynamic> map) {
    return VirtualBackground(
      type: VirtualBackgroundType.values[map['type'] ?? 0],
      imagePath: map['imagePath'],
      color: map['color'],
      blurStrength: map['blurStrength']?.toDouble() ?? 0.5,
      enabled: map['enabled'] ?? false,
    );
  }
}

/// Interfaz principal para filtros de video
abstract class FilterProcessor {
  /// Aplicar filtros de belleza al frame de video
  Future<void> applyBeautyFilters(BeautyFilters filters);
  
  /// Aplicar fondo virtual al frame de video
  Future<void> applyVirtualBackground(VirtualBackground background);
  
  /// Limpiar todos los filtros
  Future<void> clearFilters();
  
  /// Obtener capacidades de filtros soportadas
  Future<Map<String, bool>> getSupportedFilters();
}

/// Helper estático para la aplicación de filtros
/// Wrapper que se comunica con el código nativo
class FilterHelper {
  static const String _channelName = 'FlutterWebRTC.Method';
  static final MethodChannel _channel = const MethodChannel(_channelName);
  
  /// Aplicar filtros de belleza
  static Future<void> applyBeautyFilters(BeautyFilters filters) async {
    try {
      //  VERIFICAR FILTROS ACTIVOS (incluyendo filtros globales)
      bool hasActiveFilters = filters.smoothValue > 0 || 
                             filters.whiteValue > 0 || 
                             filters.bigEyeValue > 0 || 
                             filters.thinFaceValue > 0 || 
                             filters.lipstickValue > 0 || 
                             filters.blusherValue > 0 ||
                             filters.brightnessValue > 0 ||
                             filters.contrastValue > 0 ||
                             filters.saturationValue > 0 ||
                             filters.vibranceValue > 0 ||
                             filters.sharpnessValue > 0 ||
                             filters.warmthValue > 0;
      
      await _channel.invokeMethod('setFiltersEnabled', {'enabled': hasActiveFilters});
      
      await setSmoothValue(filters.smoothValue);
      await setWhiteValue(filters.whiteValue);
      await setBigEyeValue(filters.bigEyeValue);
      await setThinFaceValue(filters.thinFaceValue);
      await setLipstickValue(filters.lipstickValue);
      await setBlusherValue(filters.blusherValue);
      
      //  APLICAR FILTROS GLOBALES DE IMAGEN (tipo TikTok)
      await setBrightnessValue(filters.brightnessValue);
      await setContrastValue(filters.contrastValue);
      await setSaturationValue(filters.saturationValue);
      await setVibranceValue(filters.vibranceValue);
      await setSharpnessValue(filters.sharpnessValue);
      await setWarmthValue(filters.warmthValue);
      
      //  LOG DE ÉXITO CON DETALLES
      print(' [FilterHelper]  TODOS LOS FILTROS APLICADOS:');
      print('    Belleza: smooth=${filters.smoothValue}, white=${filters.whiteValue}, bigEye=${filters.bigEyeValue}');
      print('    Globales: brightness=${filters.brightnessValue}, contrast=${filters.contrastValue}, saturation=${filters.saturationValue}');
      print('    Filtros activos: $hasActiveFilters');
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  applyBeautyFilters no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }
  
  /// Aplicar fondo virtual
  static Future<void> applyVirtualBackground(VirtualBackground background) async {
    try {
      final Map<String, dynamic> params = {
        'type': background.type.name,
        'intensity': background.blurStrength,
      };
      
      switch (background.type) {
        case VirtualBackgroundType.blur:
          params['blurRadius'] = background.blurStrength * 20.0; // Convertir a radio de desenfoque
          break;
        case VirtualBackgroundType.color:
          params['color'] = background.color?.toRadixString(16).padLeft(8, '0') ?? '#00FF00';
          break;
        case VirtualBackgroundType.image:
          params['imagePath'] = background.imagePath ?? '';
          break;
        case VirtualBackgroundType.none:
          break;
      }
      
      // Activar filtros para fondos virtuales (excepto para 'none')
      bool enableFilters = background.type != VirtualBackgroundType.none;
      await _channel.invokeMethod('setFiltersEnabled', {'enabled': enableFilters});
      
      await _channel.invokeMethod('setVirtualBackground', params);
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  applyVirtualBackground no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }
  
  /// Limpiar filtros
  static Future<void> clearAllFilters() async {
    try {
      await _channel.invokeMethod('setFiltersEnabled', {'enabled': false});
      
      // Resetear todos los filtros de belleza a 0
      await setSmoothValue(0.0);
      await setWhiteValue(0.0);
      await setBigEyeValue(0.0);
      await setThinFaceValue(0.0);
      await setLipstickValue(0.0);
      await setBlusherValue(0.0);
      
      //  Resetear filtros globales a valores base (no cero para mantener mejora)
      await setBrightnessValue(0.0);  // Sin brillo adicional
      await setContrastValue(0.0);    // Sin contraste adicional
      await setSaturationValue(0.0);  // Sin saturación adicional
      await setVibranceValue(0.0);    // Sin vibrance
      await setSharpnessValue(0.0);   // Sin nitidez adicional
      await setWarmthValue(0.0);      // Sin calidez adicional
      
      // Limpiar fondo virtual
      await _channel.invokeMethod('setVirtualBackground', {
        'type': 'none',
        'intensity': 0.0,
      });
    } catch (e) {
      //  CRÍTICO: Ignorar errores de DataPacketCryptor en iOS WebRTC SDK 125.x
      if (e.toString().contains('DataPacketCryptor') || 
          e.toString().contains('NotSupported')) {
        print('[FilterHelper]  Filtros no soportados en esta versión de WebRTC SDK: $e');
        return; // Salir silenciosamente
      }
      // Re-lanzar otros errores
      rethrow;
    }
  }
  
  /// Obtener capacidades
  static Future<Map<String, bool>> getFilterCapabilities() async {
    return {
      'beautyFilters': true,
      'virtualBackground': true,
      'gpuAcceleration': true,
    };
  }
  
  // Métodos individuales para filtros de belleza
  static Future<void> setSmoothValue(double value) async {
    try {
      await _channel.invokeMethod('updateBeautyFilter', {
        'filterName': 'smooth',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setSmoothValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }
  
  static Future<void> setWhiteValue(double value) async {
    try {
      await _channel.invokeMethod('updateBeautyFilter', {
        'filterName': 'white',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setWhiteValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }
  
  static Future<void> setBigEyeValue(double value) async {
    try {
      await _channel.invokeMethod('updateBeautyFilter', {
        'filterName': 'bigEye',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setBigEyeValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }
  
  static Future<void> setThinFaceValue(double value) async {
    try {
      await _channel.invokeMethod('updateBeautyFilter', {
        'filterName': 'thinFace',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setThinFaceValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }
  
  static Future<void> setLipstickValue(double value) async {
    try {
      await _channel.invokeMethod('updateBeautyFilter', {
        'filterName': 'lipstick',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setLipstickValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }
  
  static Future<void> setBlusherValue(double value) async {
    try {
      await _channel.invokeMethod('updateBeautyFilter', {
        'filterName': 'blusher',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setBlusherValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }

  //  FILTROS GLOBALES DE IMAGEN (tipo TikTok)
  
  static Future<void> setBrightnessValue(double value) async {
    try {
      await _channel.invokeMethod('updateGlobalImageFilter', {
        'filterName': 'brightness',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setBrightnessValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }

  static Future<void> setContrastValue(double value) async {
    try {
      await _channel.invokeMethod('updateGlobalImageFilter', {
        'filterName': 'contrast',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setContrastValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }

  static Future<void> setSaturationValue(double value) async {
    try {
      await _channel.invokeMethod('updateGlobalImageFilter', {
        'filterName': 'saturation',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setSaturationValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }

  static Future<void> setVibranceValue(double value) async {
    try {
      await _channel.invokeMethod('updateGlobalImageFilter', {
        'filterName': 'vibrance',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setVibranceValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }

  static Future<void> setSharpnessValue(double value) async {
    try {
      await _channel.invokeMethod('updateGlobalImageFilter', {
        'filterName': 'sharpness',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setSharpnessValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }

  static Future<void> setWarmthValue(double value) async {
    try {
      await _channel.invokeMethod('updateGlobalImageFilter', {
        'filterName': 'warmth',
        'intensity': value,
      });
    } catch (e) {
      if (e.toString().contains('DataPacketCryptor') || e.toString().contains('NotSupported')) {
        print('[FilterHelper]  setWarmthValue no soportado en WebRTC SDK 125.x');
        return;
      }
      rethrow;
    }
  }
}