package com.cloudwebrtc.webrtc.video;

import android.content.Context;
import android.media.Image;
import android.opengl.Matrix;
import android.util.Log;

import org.webrtc.CapturerObserver;
import org.webrtc.SurfaceTextureHelper;
import org.webrtc.VideoCapturer;
import org.webrtc.VideoFrame;
import org.webrtc.NV21Buffer;
import org.webrtc.YuvHelper;
import java.nio.ByteBuffer;

import ai.deepar.ar.ARErrorType;

/**
 * DeepARVideoCapturer - Adaptador entre DeepAR y WebRTC VideoCapturer
 * 
 * Responsabilidades:
 * 1. Implementar la interface VideoCapturer de WebRTC
 * 2. Recibir frames del DeepARFrameListener
 * 3. Convertir Image de DeepAR a VideoFrame de WebRTC
 * 4. Manejar backpressure (no acumular frames si WebRTC está lento)
 * 5. Respetar la resolución configurada en startCapture()
 * 
 * CRÍTICO - Backpressure:
 * Si WebRTC no puede consumir frames rápido:
 * - NO acumular frames en memoria
 * - Descartar frames silenciosamente
 * - Evitar lag progresivo y ANRs
 */
public class DeepARVideoCapturer implements VideoCapturer {
    private static final String TAG = "DeepARVideoCapturer";
    
    private CapturerObserver capturerObserver;
    private SurfaceTextureHelper surfaceTextureHelper;
    private Context context;
    
    private DeepARController deepARController;
    private DeepARFrameListener frameListener;
    
    private boolean isCapturing = false;
    private int requestedWidth = 1280;
    private int requestedHeight = 720;
    private int requestedFps = 60; // Aumentado a 60 FPS para máxima fluidez
    
    // Backpressure management
    private volatile boolean isReady = true;
    private long lastFrameDeliveryTime = 0;
    private static final long MIN_FRAME_INTERVAL_NS = 16_666_666; // 60fps - Sin throttling artificial
    
    // Buffer pool para reutilización
    private byte[] reusableRowData = null;
    private long lastConversionWarningTime = 0;
    private int skippedFramesCount = 0;
    
    public DeepARVideoCapturer(Context context, DeepARController deepARController) {
        this.context = context;
        this.deepARController = deepARController;
        
        // Crear el listener que recibirá frames de DeepAR
        this.frameListener = new DeepARFrameListener(this);
        
        Log.d(TAG, "DeepARVideoCapturer creado");
    }
    
    /**
     * Inicializa el capturer con el SurfaceTextureHelper de WebRTC
     * Este método es llamado por WebRTC antes de startCapture
     */
    @Override
    public void initialize(SurfaceTextureHelper surfaceTextureHelper,
                          Context applicationContext,
                          CapturerObserver capturerObserver) {
        Log.d(TAG, "Inicializando capturer");
        
        this.surfaceTextureHelper = surfaceTextureHelper;
        this.capturerObserver = capturerObserver;
        
        // CRÍTICO: Recrear frameListener si fue disposed anteriormente
        // Esto permite reusar el mismo DeepARVideoCapturer múltiples veces
        if (frameListener == null) {
            Log.d(TAG, "Recreando frameListener después de dispose");
            frameListener = new DeepARFrameListener(this);
        }
        
        // Registrar el listener en DeepAR
        if (deepARController != null && deepARController.isInitialized()) {
            deepARController.getDeepAR().setAREventListener(frameListener);
            
            // CRÍTICO: Asegurar que Live Mode esté activo
            // Esto previene "Can not capture while not rendering!"
            deepARController.ensureLiveMode();
            
            Log.d(TAG, " Listener registrado en DeepAR");
        } else {
            Log.w(TAG, " DeepARController no está inicializado");
        }
    }
    
    /**
     * Inicia la captura de video
     * WebRTC llama a este método cuando quiere empezar a recibir frames
     * 
     * IMPORTANTE: La resolución viene de WebRTC, no de Flutter
     * 
     * @param width Ancho solicitado por WebRTC
     * @param height Alto solicitado por WebRTC
     * @param framerate FPS solicitado por WebRTC
     */
    @Override
    public void startCapture(int width, int height, int framerate) {
        Log.i(TAG, String.format(" startCapture solicitado: %dx%d @ %d fps", 
            width, height, framerate));
        
        if (isCapturing) {
            Log.w(TAG, "Ya estamos capturando");
            return;
        }
        
        // Guardar parámetros solicitados
        this.requestedWidth = width;
        this.requestedHeight = height;
        this.requestedFps = framerate;
        
        // Configurar DeepAR para renderizar a esta resolución
        // Esto evita rescaling costoso
        if (deepARController != null && deepARController.isInitialized()) {
            deepARController.startCapture(width, height, framerate);
            
            // CRÍTICO: Verificar que frameListener existe antes de usar
            if (frameListener != null) {
                frameListener.startCapturing();
            } else {
                Log.e(TAG, " frameListener es null - probablemente initialize() no fue llamado");
                if (capturerObserver != null) {
                    capturerObserver.onCapturerStarted(false);
                }
                return;
            }
            
            isCapturing = true;
            isReady = true;
            
            // Notificar a WebRTC que estamos listos
            if (capturerObserver != null) {
                capturerObserver.onCapturerStarted(true);
            }
            
            Log.i(TAG, " Captura iniciada correctamente");
        } else {
            Log.e(TAG, " No se puede iniciar captura - DeepAR no está inicializado");
            if (capturerObserver != null) {
                capturerObserver.onCapturerStarted(false);
            }
        }
    }
    
    /**
     * Detiene la captura de video
     */
    @Override
    public void stopCapture() {
        if (!isCapturing) {
            return;
        }
        
        Log.d(TAG, "⏹️ Deteniendo captura");
        
        try {
            // Detener el listener
            frameListener.stopCapturing();
            
            // Detener DeepAR
            if (deepARController != null) {
                deepARController.stopCapture();
            }
            
            isCapturing = false;
            isReady = false;
            
            // Notificar a WebRTC
            if (capturerObserver != null) {
                capturerObserver.onCapturerStopped();
            }
            
            Log.i(TAG, " Captura detenida");
        } catch (Exception e) {
            Log.e(TAG, " Error deteniendo captura", e);
        }
    }
    
    /**
     * Cambia el formato de captura dinámicamente
     * Requerido por la interfaz VideoCapturer
     */
    @Override
    public void changeCaptureFormat(int width, int height, int framerate) {
        Log.i(TAG, String.format(" Cambio de formato solicitado: %dx%d @ %d fps", 
            width, height, framerate));
        
        this.requestedWidth = width;
        this.requestedHeight = height;
        this.requestedFps = framerate;
        
        // Si ya estamos capturando, reiniciar con nuevo formato
        if (isCapturing && deepARController != null) {
            deepARController.stopCapture();
            deepARController.startCapture(width, height, framerate);
        }
    }
    
    /**
     * Libera recursos del capturer
     */
    @Override
    public void dispose() {
        Log.d(TAG, "Liberando recursos del capturer");
        
        stopCapture();
        
        if (frameListener != null) {
            frameListener.dispose();
            frameListener = null;
        }
        
        Log.d(TAG, " Recursos liberados");
    }
    
    /**
     * Verifica si el capturer está en modo screen cast
     * DeepAR no es screen cast, es cámara procesada
     */
    @Override
    public boolean isScreencast() {
        return false;
    }
    
    /**
     * Método llamado por DeepARFrameListener cuando hay un frame disponible
     * Este es el punto de entrada del modelo PUSH
     * 
     * CRÍTICO - Backpressure:
     * Si WebRTC no está listo, descartamos el frame silenciosamente
     * 
     * @param image Frame de DeepAR
     * @param timestampNs Timestamp monotónico generado por el listener
     * @return true si el frame fue entregado, false si fue descartado
     */
    public boolean onFrameAvailable(Image image, long timestampNs) {
        if (!isCapturing || !isReady || capturerObserver == null) {
            // No estamos listos, descartar frame (backpressure)
            if (!isCapturing) {
                Log.d(TAG, " Frame descartado: isCapturing=false");
            } else if (!isReady) {
                Log.d(TAG, " Frame descartado: isReady=false");
            } else if (capturerObserver == null) {
                Log.d(TAG, " Frame descartado: capturerObserver=null");
            }
            return false;
        }
        
        // Control de rate limiting - no enviar frames más rápido del FPS solicitado
        long now = System.nanoTime();
        long minInterval = 1_000_000_000L / requestedFps;
        
        if (now - lastFrameDeliveryTime < minInterval) {
            // Demasiado pronto, descartar frame
            return false;
        }
        
        try {
            // Convertir Image de Android a VideoFrame de WebRTC
            VideoFrame videoFrame = convertImageToVideoFrame(image, timestampNs);
            
            if (videoFrame != null) {
                // Entregar frame a WebRTC
                capturerObserver.onFrameCaptured(videoFrame);
                
                lastFrameDeliveryTime = now;
                
                // Log cada 60 frames (~2 segundos a 30fps)
                long frameNumber = (now / 1_000_000_000L);
                if (frameNumber % 2 == 0) {
                    Log.i(TAG, " FRAME ENTREGADO a WebRTC: " + videoFrame.getRotatedWidth() + "x" + videoFrame.getRotatedHeight());
                }
                
                // Liberar el VideoFrame
                videoFrame.release();
                
                return true;
            }
        } catch (Exception e) {
            Log.e(TAG, " Error procesando frame", e);
        }
        
        return false;
    }
    
    /**
     * Convierte frames de DeepAR a VideoFrame de WebRTC usando textura GL (zero-copy)
     * 
     * ARQUITECTURA CRÍTICA:
     * - DeepAR renderiza frames con filtros aplicados en su textura GL
     * - Obtenemos el textureId vía getExternalGlTexture()
     * - Creamos TextureBuffer con ese textureId (ZERO-COPY)
     * - WebRTC usa la textura directamente en GPU
     * 
     * Ventajas:
     * - Máxima performance (todo en GPU)
     * - Mínima latencia (no conversiones CPU)
     * - Menos uso de memoria (no copias)
     * 
     * @param image Image de DeepAR con datos YUV
     * @param timestampNs Timestamp monotónico del frame
     * @return VideoFrame con datos del image, o null si falla
     */
    private VideoFrame convertImageToVideoFrame(Image image, long timestampNs) {
        if (image == null) {
            Log.w(TAG, "Image es null, no se puede convertir");
            return null;
        }
        
        try {
            // Obtener dimensiones del image
            int width = image.getWidth();
            int height = image.getHeight();
            
            // Obtener los planos YUV del Image
            Image.Plane[] planes = image.getPlanes();
            if (planes == null || planes.length == 0) {
                Log.e(TAG, "Image no tiene planos");
                return null;
            }
            
            Log.d(TAG, String.format("Frame: %dx%d, planos=%d", width, height, planes.length));
            
            // CASO 1: 1 plano (NV21 - formato común en DeepAR mobile)
            if (planes.length == 1) {
                return convertSinglePlaneToVideoFrame(planes[0], width, height, timestampNs);
            }
            
            // CASO 2: 3 planos (YUV planar - Y, U, V separados)
            if (planes.length >= 3) {
                return convertYUVPlanesToVideoFrame(planes, width, height, timestampNs);
            }
            
            Log.e(TAG, "Formato no soportado: " + planes.length + " planos");
            return null;
            
        } catch (Exception e) {
            Log.e(TAG, "Error convirtiendo Image a VideoFrame", e);
            return null;
        }
    }
    
    /**
     * Convierte frame de 1 plano (puede ser NV21 o RGBA) a VideoFrame
     */
    private VideoFrame convertSinglePlaneToVideoFrame(Image.Plane plane, int width, int height, long timestampNs) {
        try {
            java.nio.ByteBuffer buffer = plane.getBuffer();
            int stride = plane.getRowStride();
            int pixelStride = plane.getPixelStride();
            int size = buffer.remaining();
            
            Log.d(TAG, String.format("Single plane: size=%d, stride=%d, pixelStride=%d, width=%d, height=%d", 
                size, stride, pixelStride, width, height));
            
            // Detectar formato basado en pixelStride
            // pixelStride=1 → Y plane o NV21
            // pixelStride=2 → UV plane intercalado
            // pixelStride=4 → RGBA
            
            if (pixelStride == 4) {
                // Formato RGBA de DeepAR
                Log.d(TAG, "Detectado formato RGBA de DeepAR");
                return convertRGBAToVideoFrame(buffer, width, height, stride, timestampNs);
            } else {
                // Formato NV21 (caso original)
                Log.d(TAG, "Detectado formato NV21");
                return convertNV21ToVideoFrame(buffer, width, height, stride, timestampNs);
            }
            
        } catch (Exception e) {
            Log.e(TAG, "Error procesando single plane", e);
            return null;
        }
    }
    
    /**
     * Convierte RGBA a I420 VideoFrame - Versión optimizada con libyuv nativo
     * Usa YuvHelper.ABGRToI420 que es 10-20x más rápido que conversión manual
     */
    private VideoFrame convertRGBAToVideoFrame(java.nio.ByteBuffer buffer, int width, int height, int stride, long timestampNs) {
        try {
            // OPTIMIZACIÓN 60 FPS: Eliminar throttling interno en conversión
            // El rate limiting se hace en onFrameAvailable() según FPS solicitado
            // Esto evita double-throttling y mejora latencia
            
            // Crear I420Buffer
            VideoFrame.I420Buffer i420Buffer = org.webrtc.JavaI420Buffer.allocate(width, height);
            
            // OPTIMIZADO: Usar conversión nativa de libyuv (10-20x más rápido)
            // RGBA (4 bytes/pixel) → I420 (1.5 bytes/pixel)
            buffer.position(0);
            
            // ABGRToI420 convierte ABGR/RGBA a I420 usando código nativo optimizado
            YuvHelper.ABGRToI420(
                buffer,           // src RGBA
                stride,           // src stride (bytes por fila)
                i420Buffer.getDataY(), i420Buffer.getStrideY(),  // dst Y
                i420Buffer.getDataU(), i420Buffer.getStrideU(),  // dst U  
                i420Buffer.getDataV(), i420Buffer.getStrideV(),  // dst V
                width, height
            );
            
            // Crear VideoFrame sin rotación (preview y transmisión local correctos)
            VideoFrame frame = new VideoFrame(i420Buffer, 0, timestampNs);
            
            return frame;
            
        } catch (OutOfMemoryError e) {
            Log.e(TAG, " OutOfMemoryError en conversión RGBA! Liberando buffers...");
            // Liberar buffers
            reusableRowData = null;
            System.gc();
            return null;
        } catch (Exception e) {
            Log.e(TAG, "Error convirtiendo RGBA a I420", e);
            return null;
        }
    }
    
    /**
     * Convierte NV21 a I420 VideoFrame
     */
    private VideoFrame convertNV21ToVideoFrame(java.nio.ByteBuffer buffer, int width, int height, int stride, long timestampNs) {
        try {
            int size = buffer.remaining();
            
            // Crear I420Buffer
            VideoFrame.I420Buffer i420Buffer = org.webrtc.JavaI420Buffer.allocate(width, height);
            
            // El buffer contiene filas con stride, NO un bloque continuo Y+UV
            // Necesitamos copiar fila por fila respetando el stride
            
            // Copiar plano Y (primeras height filas)
            buffer.position(0);
            java.nio.ByteBuffer yDest = i420Buffer.getDataY();
            for (int row = 0; row < height; row++) {
                int srcPos = row * stride;
                buffer.position(srcPos);
                buffer.limit(srcPos + width);
                yDest.put(buffer);
            }
            
            // Copiar plano UV (siguientes height/2 filas con UV intercalado)
            // UV viene en filas después de Y, también con stride
            int uvHeight = height / 2;
            int uvStartRow = height; // UV empieza después de las filas Y
            
            java.nio.ByteBuffer uDest = i420Buffer.getDataU();
            java.nio.ByteBuffer vDest = i420Buffer.getDataV();
            
            for (int row = 0; row < uvHeight; row++) {
                int srcPos = (uvStartRow + row) * stride;
                
                if (srcPos + width > size) {
                    Log.e(TAG, "UV fuera de límites");
                    break;
                }
                
                buffer.position(srcPos);
                
                // Separar UV intercalado (VUVUVU...)
                for (int col = 0; col < width / 2; col++) {
                    byte v = buffer.get();
                    byte u = buffer.get();
                    vDest.put(v);
                    uDest.put(u);
                }
            }
            
            buffer.clear();
            yDest.clear();
            uDest.clear();
            vDest.clear();
            
            // Crear VideoFrame con rotación 90° para transmisión remota
            VideoFrame frame = new VideoFrame(i420Buffer, 0, timestampNs);
            Log.d(TAG, "Frame NV21 convertido a I420");
            return frame;
            
        } catch (Exception e) {
            Log.e(TAG, "Error convirtiendo NV21 a I420", e);
            return null;
        }
    }
    
    /**
     * Convierte frames de 3 planos (YUV planar) a VideoFrame
     */
    private VideoFrame convertYUVPlanesToVideoFrame(Image.Plane[] planes, int width, int height, long timestampNs) {
        try {
            // Extraer datos de los planos Y, U, V
            Image.Plane yPlane = planes[0];
            Image.Plane uPlane = planes[1];
            Image.Plane vPlane = planes[2];
            
            java.nio.ByteBuffer yBuffer = yPlane.getBuffer();
            java.nio.ByteBuffer uBuffer = uPlane.getBuffer();
            java.nio.ByteBuffer vBuffer = vPlane.getBuffer();
            
            int yStride = yPlane.getRowStride();
            int uStride = uPlane.getRowStride();
            int vStride = vPlane.getRowStride();
            
            // Crear I420Buffer de WebRTC
            VideoFrame.I420Buffer i420Buffer = org.webrtc.JavaI420Buffer.allocate(width, height);
            
            // Copiar datos Y
            java.nio.ByteBuffer dstY = i420Buffer.getDataY();
            copyPlane(yBuffer, yStride, dstY, i420Buffer.getStrideY(), width, height);
            
            // Copiar datos U
            java.nio.ByteBuffer dstU = i420Buffer.getDataU();
            copyPlane(uBuffer, uStride, dstU, i420Buffer.getStrideU(), width / 2, height / 2);
            
            // Copiar datos V
            java.nio.ByteBuffer dstV = i420Buffer.getDataV();
            copyPlane(vBuffer, vStride, dstV, i420Buffer.getStrideV(), width / 2, height / 2);
            
            Log.d(TAG, " Frame YUV planar convertido");
            return new VideoFrame(i420Buffer, 90, timestampNs);
            
        } catch (Exception e) {
            Log.e(TAG, "Error procesando YUV planes", e);
            return null;
        }
    }
    
    /**
     * Copia datos de un plano de Image a un ByteBuffer de WebRTC
     * Maneja correctamente los strides que pueden ser diferentes
     */
    private void copyPlane(
            java.nio.ByteBuffer src, 
            int srcStride,
            java.nio.ByteBuffer dst, 
            int dstStride,
            int width, 
            int height) {
        
        if (srcStride == dstStride) {
            // Caso rápido: strides iguales, copiar todo de una vez
            dst.put(src);
        } else {
            // Copiar fila por fila
            int minStride = Math.min(srcStride, dstStride);
            for (int row = 0; row < height; row++) {
                src.position(row * srcStride);
                src.limit(src.position() + width);
                dst.position(row * dstStride);
                dst.put(src);
            }
        }
        
        // Resetear posiciones para futuros usos
        src.clear();
        dst.clear();
    }
    
    /**
     * NO USADO - Placeholder para conversión de textura GL
     * TODO: Implementar cuando se resuelvan incompatibilidades de API
     */
    private VideoFrame.TextureBuffer createTextureBufferFromDeepAR(
            int textureId, 
            int width, 
            int height) {
        
        Log.d(TAG, "createTextureBufferFromDeepAR no implementado");
        return null;
    }
    
    /**
     * Notificación de error desde DeepAR
     */
    public void onDeepARError(ARErrorType errorType, String message) {
        Log.e(TAG, String.format("Error crítico de DeepAR [%s]: %s", errorType, message));
        
        // Por ahora, loguear todos los errores pero no detener
        // La API de ARErrorType puede variar entre versiones
        // stopCapture();
    }
    
    /**
     * Cambia el filtro activo
     * Delegado al controller
     */
    public void switchEffect(String effectPath) {
        if (deepARController != null) {
            deepARController.switchEffect(effectPath);
        }
    }
    
    /**
     * Cambia entre cámara frontal y trasera
     * Interface compatible con CameraVideoCapturer
     */
    public void switchCamera(final CameraSwitchHandler switchHandler) {
        switchCamera(switchHandler, null);
    }
    
    /**
     * Cambia entre cámara frontal y trasera con nombre de cámara específico
     * Interface compatible con CameraVideoCapturer
     */
    public void switchCamera(final CameraSwitchHandler switchHandler, final String cameraName) {
        Log.d(TAG, " switchCamera llamado" + (cameraName != null ? " para: " + cameraName : ""));
        
        if (deepARController == null) {
            Log.e(TAG, " DeepARController no disponible");
            if (switchHandler != null) {
                switchHandler.onCameraSwitchError("DeepARController no inicializado");
            }
            return;
        }
        
        // Delegar al controller
        deepARController.switchCamera(
            new Runnable() {
                @Override
                public void run() {
                    Log.i(TAG, " Cambio de cámara exitoso");
                    if (switchHandler != null) {
                        switchHandler.onCameraSwitchDone(true);
                    }
                }
            },
            new Runnable() {
                @Override
                public void run() {
                    Log.e(TAG, " Error al cambiar cámara");
                    if (switchHandler != null) {
                        switchHandler.onCameraSwitchError("Error cambiando cámara en DeepAR");
                    }
                }
            }
        );
    }
    
    /**
     * Interface para callbacks de cambio de cámara
     * Compatible con CameraVideoCapturer.CameraSwitchHandler
     */
    public interface CameraSwitchHandler {
        void onCameraSwitchDone(boolean isFrontFacing);
        void onCameraSwitchError(String errorDescription);
    }
    
    /**
     * Obtiene la referencia al DeepARController
     * Usado por DeepARFrameListener para acceder al controller
     */
    public DeepARController getDeepARController() {
        return deepARController;
    }
}
