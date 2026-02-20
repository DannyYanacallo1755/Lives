package com.cloudwebrtc.webrtc.video;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.SurfaceTexture;
import android.media.Image;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.Surface;

import org.webrtc.EglBase;

import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

import ai.deepar.ar.ARErrorType;
import ai.deepar.ar.AREventListener;
import ai.deepar.ar.DeepAR;

/**
 * DeepARController - El cerebro de la integración DeepAR + WebRTC
 * 
 * Responsabilidades:
 * 1. Inicializar DeepAR con un Surface para renderizar
 * 2. Controlar el lifecycle (start/stop/dispose)
 * 3. Cambiar filtros (switchEffect)
 * 4. Exponer la instancia de DeepAR al FrameListener
 * 
 * NO maneja frames directamente - eso es responsabilidad del FrameListener
 */
public class DeepARController {
    private static final String TAG = "DeepARController";
    
    private DeepAR deepAR;
    private Context context;
    private EglBase.Context eglContext;
    private boolean isInitialized = false;
    private volatile boolean isDeepARReady = false; // Flag para saber cuándo DeepAR completó initialized()
    private volatile boolean shouldStartCaptureWhenReady = false; // Flag para iniciar captura cuando initialized() llegue
    private Handler mainHandler;
    private DeepARFrameListener frameListener;
    
    // Camera2Reader - FUENTE REAL de video
    private Camera2Reader camera2Reader;
    
    // Surface para renderizado de DeepAR
    private SurfaceTexture surfaceTexture;
    private Surface surface;
    
    // Configuración por defecto - 720p @ 60fps (optimización máxima)
    private int targetWidth = 1280;
    private int targetHeight = 720;
    private int targetFps = 60;
    
    public DeepARController(Context context) {
        // CRÍTICO: DeepAR necesita Activity context, NO applicationContext
        // Guardar el context tal cual (debe ser una Activity)
        Log.d(TAG, "Constructor: context = " + context);
        Log.d(TAG, "Constructor: context class = " + (context != null ? context.getClass().getName() : "null"));
        if (context == null) {
            Log.e(TAG, " Constructor recibió context NULL!");
            throw new IllegalArgumentException("Context cannot be null");
        }
        
        // NO convertir a applicationContext - DeepAR necesita Activity
        this.context = context;
        Log.d(TAG, "Constructor: this.context guardado = " + this.context);
        
        // Crear Handler para el thread principal
        // DeepAR necesita ser inicializado en el UI thread
        this.mainHandler = new Handler(Looper.getMainLooper());
    }
    
    /**
     * Inicializa DeepAR con un Surface para renderizado
     * CRÍTICO: DeepAR NECESITA un Surface para funcionar Y debe crearse en UI thread
     * 
     * @param eglContext EGL context de WebRTC (para futura compatibilidad)
     * @param licenseKey License key de DeepAR
     * @return true si la inicialización fue exitosa
     */
    public synchronized boolean initialize(EglBase.Context eglContext, String licenseKey) {
        if (isInitialized) {
            Log.w(TAG, "DeepAR ya está inicializado");
            return true;
        }
        
        this.eglContext = eglContext;
        
        // IMPORTANTE: DeepAR debe ser creado en el UI thread
        // Si ya estamos en el UI thread, crear directamente
        if (Looper.myLooper() == Looper.getMainLooper()) {
            return initializeDeepARInternal(licenseKey);
        }
        
        // Si no estamos en UI thread, ejecutar en él de forma sincrónica
        final boolean[] result = new boolean[]{false}; // Inicializar en false
        final CountDownLatch latch = new CountDownLatch(1);
        
        mainHandler.post(() -> {
            try {
                result[0] = initializeDeepARInternal(licenseKey);
            } catch (Exception e) {
                Log.e(TAG, "Error en initializeDeepARInternal", e);
                result[0] = false;
            } finally {
                latch.countDown(); // Siempre liberar el latch
            }
        });
        
        // Esperar a que termine la inicialización
        try {
            boolean completed = latch.await(10000, TimeUnit.MILLISECONDS); // Timeout de 10 segundos
            if (!completed) {
                Log.e(TAG, "Timeout esperando inicialización de DeepAR en UI thread");
                return false;
            }
        } catch (InterruptedException e) {
            Log.e(TAG, "Inicialización de DeepAR interrumpida", e);
            return false;
        }
        
        Log.d(TAG, "initialize() completado - resultado: " + result[0]);
        return result[0];
    }
    
    /**
     * Método interno que realiza la inicialización real de DeepAR
     * DEBE ser llamado desde el UI thread
     */
    private boolean initializeDeepARInternal(String licenseKey) {
        try {
            Log.d(TAG, "Inicializando DeepAR en UI thread (Looper: " + Looper.myLooper() + ")");
            
            // Reiniciar flag de inicialización
            isDeepARReady = false;
            
            // Crear instancia de DeepAR
            deepAR = new DeepAR(context);
            Log.d(TAG, "DeepAR instance creada: " + deepAR);
            
            // Configurar license key
            deepAR.setLicenseKey(licenseKey);
            Log.d(TAG, "License key configurada");
            
            // CRÍTICO: Inicializar DeepAR con el context ANTES de setRenderSurface
            // Esto es necesario para que DeepAR configure correctamente sus recursos internos
            // Usamos un listener temporal vacío por ahora
            AREventListener tempListener = new AREventListener() {
                @Override public void screenshotTaken(Bitmap bitmap) {}
                @Override public void videoRecordingStarted() {}
                @Override public void videoRecordingFinished() {}
                @Override public void videoRecordingFailed() {}
                @Override public void videoRecordingPrepared() {}
                @Override public void shutdownFinished() {}
                @Override public void initialized() { 
                    Log.d(TAG, " DeepAR initialized callback - SDK está listo!");
                    isDeepARReady = true;
                    
                    //  Si hay un startCapture pendiente, ejecutarlo AHORA
                    if (shouldStartCaptureWhenReady) {
                        shouldStartCaptureWhenReady = false;
                        Log.d(TAG, " Ejecutando startCapture pendiente desde initialized()");
                        try {
                            deepAR.startCapture();
                            Log.i(TAG, " Captura DeepAR iniciada en Live Mode (desde initialized)");
                        } catch (Exception e) {
                            Log.e(TAG, " Error iniciando captura DeepAR desde initialized()", e);
                        }
                    }
                }
                @Override public void faceVisibilityChanged(boolean visible) {}
                @Override public void imageVisibilityChanged(String gameObject, boolean visible) {}
                @Override public void frameAvailable(Image image) {}
                @Override public void error(ARErrorType errorType, String message) {
                    Log.e(TAG, "DeepAR error: " + errorType + " - " + message);
                }
                @Override public void effectSwitched(String effect) {}
            };
            
            deepAR.initialize(context, tempListener);
            Log.d(TAG, "DeepAR.initialize() llamado con context y tempListener");
            
            // USAR Live Mode - necesitamos proporcionar frames con receiveFrame()
            // DeepAR procesará los frames y nos los devolverá en frameAvailable()
            deepAR.changeLiveMode(true);
            Log.d(TAG, "DeepAR Live Mode activado");
            
            // Crear SurfaceTexture para que DeepAR pueda renderizar
            // Usar 720x1280 portrait (después de rotación 270° de 1280x720)
            int targetWidth = 720;
            int targetHeight = 1280;
            surfaceTexture = new SurfaceTexture(0);
            surfaceTexture.setDefaultBufferSize(targetWidth, targetHeight);
            
            // CRÍTICO: Necesitamos consumir frames del SurfaceTexture
            // Si no lo hacemos, DeepAR detecta que no hay consumidor y no renderiza
            surfaceTexture.setOnFrameAvailableListener(new SurfaceTexture.OnFrameAvailableListener() {
                @Override
                public void onFrameAvailable(SurfaceTexture surfaceTexture) {
                    // Actualizar la textura para liberar el frame
                    // Esto le indica a DeepAR que estamos consumiendo frames
                    try {
                        surfaceTexture.updateTexImage();
                    } catch (Exception e) {
                        // Ignorar errores silenciosamente (puede ocurrir en shutdown)
                    }
                }
            });
            
            Log.d(TAG, "SurfaceTexture creada: " + targetWidth + "x" + targetHeight);
            
            // Crear Surface desde SurfaceTexture
            surface = new Surface(surfaceTexture);
            Log.d(TAG, "Surface creada: " + surface);
            
            // Configurar el Surface en DeepAR
            Log.d(TAG, "Llamando a setRenderSurface con surface: " + surface + ", context usado: " + context);
            deepAR.setRenderSurface(surface, targetWidth, targetHeight);
            Log.d(TAG, "setRenderSurface completado exitosamente");
            
            // ✅ OCULTAR MARCA DE AGUA Y ESTADÍSTICAS DE DEEPAR
            try {
                deepAR.showStats(false);
                Log.i(TAG, "✅ Marca de agua y estadísticas de DeepAR desactivadas");
            } catch (Exception e) {
                Log.w(TAG, "⚠️ No se pudo desactivar showStats (puede requerir license comercial): " + e.getMessage());
            }
            
            // Crear Camera2Reader - fuente de frames reales
            // Este es el componente CRÍTICO que alimenta DeepAR con frames de cámara
            camera2Reader = new Camera2Reader(context, deepAR);
            Log.d(TAG, " Camera2Reader creado - listo para alimentar frames a DeepAR");
            
            // IMPORTANTE: Desactivar TODO procesamiento y efectos por defecto
            try {
                // Limpiar TODOS los slots posibles de DeepAR
                deepAR.switchEffect("effect", (String) null);      // Efectos
                deepAR.switchEffect("mask", (String) null);        // Máscaras faciales
                deepAR.switchEffect("filter", (String) null);      // Filtros de color
                deepAR.switchEffect("background", (String) null);  // Fondos
                
                // CRÍTICO: Desactivar beauty/face beautification (puede causar color rojo)
                deepAR.switchEffect("beauty", (String) null);
                
                Log.d(TAG, " TODOS los efectos, filtros y beauty desactivados");
            } catch (Exception e) {
                Log.w(TAG, "Error limpiando efectos (continuando): " + e.getMessage());
            }
            
            isInitialized = true;
            Log.i(TAG, " DeepAR inicializado correctamente con Surface");
            return true;
            
        } catch (Exception e) {
            Log.e(TAG, " Error inicializando DeepAR", e);
            isInitialized = false;
            return false;
        }
    }
    
    /**
     * Cambia el efecto/filtro activo
     * 
     * @param effectPath Ruta al archivo .deepar (ej: "assets/filters/look1.deepar")
     */
    public synchronized void switchEffect(String effectPath) {
        if (!isInitialized || deepAR == null) {
            Log.w(TAG, "DeepAR no está inicializado - ignorando switchEffect");
            return;
        }
        
        try {
            Log.d(TAG, " Cambiando efecto a: " + effectPath);
            
            // DeepAR en Android no puede leer directamente desde assets APK
            // Necesitamos copiar el archivo a cache primero
            String tempFilePath = copyAssetToCache(effectPath);
            if (tempFilePath == null) {
                Log.e(TAG, " No se pudo copiar asset a cache");
                return;
            }
            
            Log.d(TAG, " Archivo temporal creado: " + tempFilePath);
            
            // IMPORTANTE: Para archivos .deepar, el slot debe ser "effect"
            deepAR.switchEffect("effect", tempFilePath);
            Log.d(TAG, " Efecto aplicado correctamente");
        } catch (Exception e) {
            Log.e(TAG, " Error cambiando efecto: " + effectPath, e);
        }
    }
    
    /**
     * Copia un asset del APK a un archivo temporal en cache
     */
    private String copyAssetToCache(String assetPath) {
        try {
            // El assetPath viene como: "flutter_assets/assets/filters/Fire_Effect.deepar"
            // En el APK de Flutter, los assets están directamente en "flutter_assets/"
            // Así que usamos el path completo tal cual
            
            Log.d(TAG, " Copiando asset: " + assetPath);
            
            // Obtener el nombre del archivo
            String fileName = assetPath.substring(assetPath.lastIndexOf("/") + 1);
            
            // Crear archivo temporal en cache
            java.io.File cacheDir = context.getCacheDir();
            java.io.File tempFile = new java.io.File(cacheDir, fileName);
            
            // Si el archivo ya existe y es válido, reutilizarlo
            if (tempFile.exists() && tempFile.length() > 0) {
                Log.d(TAG, "♻️ Reutilizando archivo en cache: " + tempFile.getAbsolutePath());
                return tempFile.getAbsolutePath();
            }
            
            // Copiar asset a archivo temporal
            java.io.InputStream inputStream = context.getAssets().open(assetPath);
            java.io.FileOutputStream outputStream = new java.io.FileOutputStream(tempFile);
            
            byte[] buffer = new byte[8192];
            int length;
            while ((length = inputStream.read(buffer)) > 0) {
                outputStream.write(buffer, 0, length);
            }
            
            outputStream.flush();
            outputStream.close();
            inputStream.close();
            
            Log.d(TAG, " Asset copiado: " + assetPath + " -> " + tempFile.getAbsolutePath());
            return tempFile.getAbsolutePath();
            
        } catch (Exception e) {
            Log.e(TAG, " Error copiando asset: " + assetPath, e);
            return null;
        }
    }
    
    /**
     * Limpia el efecto actual (sin filtro)
     */
    public synchronized void clearEffect() {
        if (!isInitialized || deepAR == null) {
            return;
        }
        
        try {
            Log.d(TAG, "Limpiando TODOS los efectos");
            // Limpiar TODOS los slots de efectos
            deepAR.switchEffect("effect", (String) null);
            deepAR.switchEffect("mask", (String) null);
            deepAR.switchEffect("filter", (String) null);
            deepAR.switchEffect("background", (String) null);
            deepAR.switchEffect("beauty", (String) null);
        } catch (Exception e) {
            Log.e(TAG, "Error limpiando efectos", e);
        }
    }
    
    /**
     * Asegura que el modo Live esté activado
     * Asegura que la cámara esté activa
     * Útil para reconexiones donde DeepAR puede perder el estado
     */
    public synchronized void ensureLiveMode() {
        if (!isInitialized || deepAR == null) {
            Log.w(TAG, "DeepAR no está inicializado");
            return;
        }
        
        // En modo Camera (NO Live), simplemente verificamos estado
        Log.d(TAG, " Verificando estado de cámara DeepAR");
    }
    
    /**
     * Inicia la captura de video
     * Configura la resolución objetivo que DeepAR debe renderizar
     * 
     * @param width Ancho objetivo
     * @param height Alto objetivo
     * @param fps FPS objetivo
     */
    public synchronized void startCapture(int width, int height, int fps) {
        if (!isInitialized || deepAR == null) {
            Log.w(TAG, "DeepAR no está inicializado - ignorando startCapture");
            return;
        }
        
        this.targetWidth = width;
        this.targetHeight = height;
        this.targetFps = fps;
        
        Log.i(TAG, String.format(" Iniciando captura: %dx%d @ %d fps", width, height, fps));
        
        try {
            // CRÍTICO: NO actualizar Surface después de inicialización
            // El Surface ya tiene el tamaño correcto de 640x480
            // Cambiar el tamaño causa "Can not capture while not rendering!"
            
            // IMPORTANTE: Usar 1280x720 landscape (720p HD - óptimo para DeepAR)
            int actualWidth = 1280;
            int actualHeight = 720;
            Log.i(TAG, String.format(" Usando resolución 720p HD: %dx%d @ 40fps (balance óptimo)", 
                                      actualWidth, actualHeight));
            
            // CRÍTICO: Iniciar Camera2Reader - FUENTE REAL de frames
            if (camera2Reader == null) {
                camera2Reader = new Camera2Reader(context, deepAR);
            }
            
            // Iniciar cámara que alimentará a DeepAR con receiveFrame()
            camera2Reader.startCamera(actualWidth, actualHeight);
            Log.i(TAG, " Camera2Reader iniciado @ 720p40 - Balance rendimiento/calidad");
            
            //  CRÍTICO: Activar DeepAR ANTES de startCapture
            // Si no hacemos esto, DeepAR rechaza capturar con "Can not capture while not rendering!"
            deepAR.setPaused(false);
            Log.d(TAG, " DeepAR activado (setPaused(false))");
            
            //  SOLUCIÓN SIMPLE: Si DeepAR ya está listo, iniciar inmediatamente
            // Si NO está listo, marcar flag para que initialized() lo inicie
            if (isDeepARReady) {
                Log.d(TAG, " DeepAR ya está listo - iniciando captura inmediatamente");
                try {
                    deepAR.startCapture();
                    Log.i(TAG, " Captura DeepAR iniciada en Live Mode");
                } catch (Exception e) {
                    Log.e(TAG, " Error iniciando captura DeepAR", e);
                }
            } else {
                Log.d(TAG, "⏳ DeepAR aún no está listo - marcando para iniciar desde initialized()");
                shouldStartCaptureWhenReady = true;
            }
            
        } catch (Exception e) {
            Log.e(TAG, " Error iniciando captura", e);
        }
    }
    
    /**
     * Detiene la captura de video
     */
    public synchronized void stopCapture() {
        if (!isInitialized || deepAR == null) {
            return;
        }
        
        try {
            Log.d(TAG, "Deteniendo captura");
            
            // Detener Camera2Reader primero - fuente de frames
            if (camera2Reader != null) {
                camera2Reader.stopCamera();
                Log.d(TAG, " Camera2Reader detenido");
            }
            
            // Luego detener captura de DeepAR
            deepAR.stopCapture();
            Log.d(TAG, " Captura DeepAR detenida");
        } catch (Exception e) {
            Log.e(TAG, "Error deteniendo captura", e);
        }
    }
    
    /**
     * Libera todos los recursos
     * Debe llamarse cuando se cierra el stream
     */
    public synchronized void dispose() {
        if (!isInitialized) {
            return;
        }
        
        try {
            Log.d(TAG, "Liberando recursos de DeepAR");
            
            // Reiniciar flags de inicialización
            isDeepARReady = false;
            shouldStartCaptureWhenReady = false;
            
            // Detener y liberar Camera2Reader primero
            if (camera2Reader != null) {
                camera2Reader.stopCamera();
                camera2Reader = null;
                Log.d(TAG, " Camera2Reader liberado");
            }
            
            if (deepAR != null) {
                stopCapture();
                deepAR.release();
                deepAR = null;
            }
            
            // Liberar Surface y SurfaceTexture
            if (surface != null) {
                surface.release();
                surface = null;
            }
            
            if (surfaceTexture != null) {
                surfaceTexture.release();
                surfaceTexture = null;
            }
            
            isInitialized = false;
            Log.i(TAG, " Recursos liberados");
        } catch (Exception e) {
            Log.e(TAG, "Error liberando recursos", e);
        }
    }
    
    /**
     * Obtiene la instancia de DeepAR
     * Usada por el FrameListener para registrar callbacks
     */
    public DeepAR getDeepAR() {
        return deepAR;
    }
    
    /**
     * Verifica si DeepAR está inicializado y listo
     */
    public boolean isInitialized() {
        return isInitialized && deepAR != null;
    }
    
    /**
     * Obtiene la resolución objetivo configurada
     */
    public int getTargetWidth() {
        return targetWidth;
    }
    
    public int getTargetHeight() {
        return targetHeight;
    }
    
    public int getTargetFps() {
        return targetFps;
    }
    
    /**
     * Cambia entre cámara frontal y trasera
     * Delega la operación al Camera2Reader
     */
    public void switchCamera(final Runnable onSuccess, final Runnable onError) {
        if (camera2Reader == null) {
            Log.e(TAG, " Camera2Reader no está disponible");
            if (onError != null) {
                onError.run();
            }
            return;
        }
        
        Log.d(TAG, " Iniciando cambio de cámara...");
        camera2Reader.switchCamera(onSuccess, onError);
    }
    
    /**
     * Callback llamado desde DeepARFrameListener cuando initialized() se ejecuta
     * Ejecuta deepAR.startCapture() si estaba pendiente
     */
    public void onDeepARInitialized() {
        Log.d(TAG, " onDeepARInitialized() llamado desde FrameListener");
        isDeepARReady = true;
        
        // Si hay un startCapture pendiente, ejecutarlo AHORA
        if (shouldStartCaptureWhenReady) {
            shouldStartCaptureWhenReady = false;
            Log.d(TAG, " Ejecutando startCapture pendiente desde initialized()");
            try {
                deepAR.startCapture();
                Log.i(TAG, " Captura DeepAR iniciada en Live Mode (desde initialized)");
            } catch (Exception e) {
                Log.e(TAG, " Error iniciando captura DeepAR desde initialized()", e);
            }
        }
    }
}
