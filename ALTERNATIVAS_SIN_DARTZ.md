# 🔄 Alternativas SIN usar Dartz

Si NO quieres usar `dartz`, aquí tienes 3 opciones para reemplazar `Either<Failure, Success>`:

---

## **Opción 1: Excepciones Tradicionales (try-catch)**

### Cambios en Repository:

```dart
// ANTES (con dartz)
Future<Either<Failure, LiveStream>> createLiveStream({
  required String title,
  String? description,
}) async {
  try {
    final stream = await remoteDataSource.createLiveStream(...);
    return Right(stream);
  } on ServerException catch (e) {
    return Left(ServerFailure(message: e.message));
  }
}

// DESPUÉS (sin dartz)
Future<LiveStream> createLiveStream({
  required String title,
  String? description,
}) async {
  try {
    return await remoteDataSource.createLiveStream(
      title: title,
      description: description,
    );
  } on ServerException catch (e) {
    throw Exception('Server error: ${e.message}');
  } on NetworkException catch (e) {
    throw Exception('Network error: ${e.message}');
  }
}
```

### Cambios en UseCase:

```dart
// ANTES (con dartz)
@override
Future<Either<Failure, LiveStream>> call(CreateLiveStreamParams params) async {
  return await repository.createLiveStream(
    title: params.title,
    description: params.description,
  );
}

// DESPUÉS (sin dartz)
@override
Future<LiveStream> call(CreateLiveStreamParams params) async {
  return await repository.createLiveStream(
    title: params.title,
    description: params.description,
  );
}
```

### Cambios en BLoC:

```dart
// ANTES (con dartz)
final result = await createLiveStreamUseCase(
  CreateLiveStreamParams(title: event.title, description: event.description),
);

result.fold(
  (failure) => emit(LiveStreamError(message: failure.message)),
  (liveStream) => emit(LiveStreamCreated(liveStream: liveStream)),
);

// DESPUÉS (sin dartz)
try {
  final liveStream = await createLiveStreamUseCase(
    CreateLiveStreamParams(title: event.title, description: event.description),
  );
  emit(LiveStreamCreated(liveStream: liveStream));
} catch (e) {
  emit(LiveStreamError(message: e.toString()));
}
```

### ✅ Ventajas:
- Más simple, sin dependencias extra
- Familiar para desarrolladores tradicionales

### ❌ Desventajas:
- Tienes que recordar usar try-catch siempre
- No es type-safe (puedes olvidar manejar errores)
- Stack traces pueden ser confusos

---

## **Opción 2: Sealed Classes (Dart 3.0+)**

### Crear clase Result:

```dart
// core/utils/result.dart
sealed class Result<T> {
  const Result();
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

class Error<T> extends Result<T> {
  final String message;
  final Exception? exception;
  const Error(this.message, [this.exception]);
}
```

### Usar en Repository:

```dart
Future<Result<LiveStream>> createLiveStream({
  required String title,
  String? description,
}) async {
  try {
    final stream = await remoteDataSource.createLiveStream(...);
    return Success(stream);
  } on ServerException catch (e) {
    return Error('Server error: ${e.message}', e);
  } on NetworkException catch (e) {
    return Error('Network error: ${e.message}', e);
  }
}
```

### Usar en BLoC:

```dart
final result = await createLiveStreamUseCase(...);

switch (result) {
  case Success(:final data):
    emit(LiveStreamCreated(liveStream: data));
  case Error(:final message):
    emit(LiveStreamError(message: message));
}

// O usando pattern matching:
if (result is Success<LiveStream>) {
  emit(LiveStreamCreated(liveStream: result.data));
} else if (result is Error<LiveStream>) {
  emit(LiveStreamError(message: result.message));
}
```

### ✅ Ventajas:
- Type-safe (el compilador te obliga a manejar ambos casos)
- Sin dependencias externas
- Pattern matching nativo de Dart 3

### ❌ Desventajas:
- Requiere Dart 3.0+
- Un poco más verboso que Either

---

## **Opción 3: Nullable con Custom Exception**

### Usar en Repository:

```dart
// Retorna null si falla
Future<LiveStream?> createLiveStream({
  required String title,
  String? description,
}) async {
  try {
    return await remoteDataSource.createLiveStream(...);
  } catch (e) {
    AppLogger.e('Failed to create stream', e);
    return null; // Indica fallo
  }
}
```

### Usar en BLoC:

```dart
final liveStream = await createLiveStreamUseCase(...);

if (liveStream != null) {
  emit(LiveStreamCreated(liveStream: liveStream));
} else {
  emit(LiveStreamError(message: 'Failed to create stream'));
}
```

### ✅ Ventajas:
- Muy simple
- Sin dependencias

### ❌ Desventajas:
- Pierdes información del error (no sabes POR QUÉ falló)
- No es explícito en la firma (¿null es válido o es error?)

---

## 📊 Comparación

| Característica | Dartz Either | Try-Catch | Sealed Result | Nullable |
|----------------|--------------|-----------|---------------|----------|
| Type-safe | ✅ | ❌ | ✅ | ⚠️ |
| Sin dependencias | ❌ | ✅ | ✅ | ✅ |
| Info del error | ✅ | ⚠️ | ✅ | ❌ |
| Fácil de usar | ⚠️ | ✅ | ✅ | ✅ |
| Clean Architecture | ✅ | ⚠️ | ✅ | ❌ |

---

## 🎯 Mi Recomendación

### Si ya tienes experiencia con Flutter:
→ **Opción 2: Sealed Classes** (Dart 3.0+)

### Si eres nuevo o quieres simplicidad:
→ **Opción 1: Try-Catch tradicional**

### Si quieres lo más profesional y type-safe:
→ **Dartz Either** (lo que ya implementé)

---

## 🔧 ¿Cómo cambiar de Dartz a otra opción?

### Para cambiar a Try-Catch:

1. **Elimina dartz del pubspec.yaml**
2. **Reemplaza en todos los repositories:**
   - `Future<Either<Failure, T>>` → `Future<T>`
   - `return Right(data)` → `return data`
   - `return Left(failure)` → `throw Exception(failure.message)`

3. **Reemplaza en todos los use cases:**
   - `Future<Either<Failure, T>>` → `Future<T>`

4. **Reemplaza en todos los BLoCs:**
   - `result.fold(...)` → `try { ... } catch { ... }`

5. **Elimina la carpeta `core/error/failures.dart`** (ya no la necesitas)

---

## 📝 Ejemplo Completo SIN Dartz

### Repository:
```dart
class LiveStreamRepositoryImpl implements LiveStreamRepository {
  final LiveStreamRemoteDataSource remoteDataSource;

  LiveStreamRepositoryImpl({required this.remoteDataSource});

  @override
  Future<LiveStream> createLiveStream({
    required String title,
    String? description,
  }) async {
    return await remoteDataSource.createLiveStream(
      title: title,
      description: description,
    );
  }
}
```

### UseCase:
```dart
class CreateLiveStream {
  final LiveStreamRepository repository;

  CreateLiveStream(this.repository);

  Future<LiveStream> call(CreateLiveStreamParams params) async {
    return await repository.createLiveStream(
      title: params.title,
      description: params.description,
    );
  }
}
```

### BLoC:
```dart
Future<void> _onCreateLiveStream(
  CreateLiveStreamEvent event,
  Emitter<LiveStreamState> emit,
) async {
  emit(const LiveStreamLoading());

  try {
    final liveStream = await createLiveStreamUseCase(
      CreateLiveStreamParams(
        title: event.title,
        description: event.description,
      ),
    );
    emit(LiveStreamCreated(liveStream: liveStream));
  } catch (e) {
    AppLogger.e('Failed to create live stream', e);
    emit(LiveStreamError(message: e.toString()));
  }
}
```

---

## ✅ Conclusión

- **Dartz NO es obligatorio**, es solo un patrón de Clean Architecture
- Puedes usar **try-catch tradicional** y funciona perfectamente
- La ventaja de Dartz/Either es **type-safety** y **explicititud**
- Elige la opción que mejor se adapte a tu equipo y proyecto

**¿Cuál prefieres que use? Te puedo regenerar el código con la alternativa que elijas. 🚀**
