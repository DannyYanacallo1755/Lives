package com.cloudwebrtc.webrtc.video;

import android.graphics.Bitmap;
import android.media.Image;
import android.util.Log;

import ai.deepar.ar.ARErrorType;
import ai.deepar.ar.AREventListener;

/**
 * DeepARFrameListener - Capa intermedia entre DeepAR SDK y WebRTC
 * 
 * Responsabilidades:
 * 1. Implementar el callback de DeepAR (AREventListener)
 * 2. Recibir frames cuando DeepAR los produce (modelo PUSH)
 * 3. Generar timestamps monotónicos confiables (System.nanoTime())
 * 4. Delegar frames al VideoCapturer para conversión
 * 5. Separar el SDK de la implementación WebRTC
 * 
 * Ventajas de esta separación:
 * - Si cambia DeepAR SDK, solo se modifica esta clase
 * - Mejor testabilidad
 * - Separación de responsabilidades clara
 */
public class DeepARFrameListener implements AREventListener {
    private static final String TAG = "DeepARFrameListener";
    
    private DeepARVideoCapturer videoCapturer;
    private DeepARController controller; // Referencia al controller para ejecutar startCapture pendiente
    private boolean isCapturing = false;
    
    // Estadísticas de frames
    private long frameCount = 0;
    private long lastStatsTime = 0;
    private long droppedFrames = 0;
    
    public DeepARFrameListener(DeepARVideoCapturer videoCapturer) {
        this.videoCapturer = videoCapturer;
        // Obtener referencia al controller desde el capturer
        if (videoCapturer != null) {
            this.controller = videoCapturer.getDeepARController();
        }
    }
    
    /**
     * Inicia la escucha de frames
     */
    public void startCapturing() {
        isCapturing = true;
        frameCount = 0;
        droppedFrames = 0;
        lastStatsTime = System.currentTimeMillis();
        Log.d(TAG, " Listener iniciado - esperando frames de DeepAR");
    }
    
    /**
     * Detiene la escucha de frames
     */
    public void stopCapturing() {
        isCapturing = false;
        printStats();
        Log.d(TAG, "⏹️ Listener detenido");
    }
    
    /**
     * Callback de DeepAR cuando hay un frame disponible
     * Este es el punto de entrada del modelo PUSH
     * 
     * IMPORTANTE:
     * - Este método se llama desde el thread GL de DeepAR
     * - NO BLOQUEAR este thread
     * - Procesar rápido y delegar
     * 
     * @param image Frame procesado por DeepAR con filtro aplicado
     */
    @Override
    public void frameAvailable(Image image) {
        if (!isCapturing || videoCapturer == null) {
            // No estamos capturando, ignorar frame silenciosamente
            return;
        }
        
        // NOTA: DeepAR en modo Live envía frames como texturas GPU (1 plano), NO YUV (3 planos)
        // Esto es correcto - las texturas se procesan en onFrameRendered()
        
        try {
            // Generar timestamp monotónico y confiable
            // NO usar timestamps del SDK - pueden ser inconsistentes
            long timestampNs = System.nanoTime();
            
            // Delegar al VideoCapturer para conversión y envío a WebRTC
            // El capturer manejará backpressure si WebRTC está ocupado
            boolean delivered = videoCapturer.onFrameAvailable(image, timestampNs);
            
            if (delivered) {
                frameCount++;
                
                // Estadísticas cada 10 segundos (reducir overhead de logs)
                long now = System.currentTimeMillis();
                if (now - lastStatsTime > 10000) {
                    printStats();
                    frameCount = 0;
                    droppedFrames = 0;
                    lastStatsTime = now;
                }
            } else {
                droppedFrames++;
            }
            
        } catch (Exception e) {
            Log.e(TAG, " Error procesando frame de DeepAR", e);
        }
    }
    
    /**
     * Callback cuando DeepAR termina de renderizar un frame
     * Útil para debugging pero no lo usamos para el flujo principal
     */
    @Override
    public void screenshotTaken(Bitmap bitmap) {
        // No usado en el flujo de streaming
    }
    
    /**
     * Callback cuando ocurre un error en DeepAR
     */
    @Override
    public void error(ARErrorType errorType, String message) {
        Log.e(TAG, String.format(" Error DeepAR [%s]: %s", errorType, message));
        
        // Notificar al capturer para todos los errores
        // La lógica de qué hacer con el error la maneja el capturer
        if (videoCapturer != null) {
            videoCapturer.onDeepARError(errorType, message);
        }
    }
    
    /**
     * Callback cuando se cambia un efecto exitosamente
     */
    @Override
    public void effectSwitched(String effectName) {
        Log.d(TAG, " Efecto cambiado: " + effectName);
    }
    
    /**
     * Callback cuando cambia la visibilidad de una imagen en el efecto
     * Requerido por AREventListener
     */
    @Override
    public void imageVisibilityChanged(String gameObject, boolean visible) {
        // No usado en el flujo de streaming
        Log.d(TAG, String.format("Image visibility changed: %s = %b", gameObject, visible));
    }
    
    /**
     * Callback cuando cambia la visibilidad de una cara
     * Requerido por AREventListener en versiones recientes
     */
    @Override
    public void faceVisibilityChanged(boolean visible) {
        // No usado en el flujo de streaming
        Log.d(TAG, String.format("Face visibility changed: %b", visible));
    }
    
    /**
     * Callback cuando DeepAR se inicializa completamente
     * Requerido por AREventListener
     */
    @Override
    public void initialized() {
        Log.d(TAG, " DeepAR initialized callback");
        
        //  Notificar al controller que DeepAR está listo
        // Esto ejecutará deepAR.startCapture() si está pendiente
        if (controller != null) {
            controller.onDeepARInitialized();
        }
    }
    
    /**
     * Callback cuando DeepAR termina de apagarse
     * Requerido por AREventListener
     */
    @Override
    public void shutdownFinished() {
        Log.d(TAG, "DeepAR shutdown finished callback");
    }
    
    /**
     * Callback cuando la grabación de video está preparada
     * Requerido por AREventListener (no usado en streaming)
     */
    @Override
    public void videoRecordingPrepared() {
        // No usado en streaming
    }
    
    /**
     * Callback cuando la grabación de video inicia
     * Requerido por AREventListener (no usado en streaming)
     */
    @Override
    public void videoRecordingStarted() {
        // No usado en streaming
    }
    
    /**
     * Callback cuando la grabación de video termina
     * Requerido por AREventListener (no usado en streaming)
     */
    @Override
    public void videoRecordingFinished() {
        // No usado en streaming
    }
    
    /**
     * Callback cuando la grabación de video falla
     * Requerido por AREventListener (no usado en streaming)
     */
    @Override
    public void videoRecordingFailed() {
        // No usado en streaming
    }
    
    /**
     * Limpia recursos
     */
    public void dispose() {
        stopCapturing();
        videoCapturer = null;
        Log.d(TAG, "Listener disposed");
    }
    
    /**
     * Imprime estadísticas de frames
     */
    private void printStats() {
        if (frameCount > 0) {
            double fps = frameCount / 5.0; // 5 segundos
            double dropRate = (droppedFrames * 100.0) / (frameCount + droppedFrames);
            
            Log.i(TAG, String.format(
                " Stats: %.1f fps | Entregados: %d | Descartados: %d (%.1f%%)",
                fps, frameCount, droppedFrames, dropRate
            ));
        }
    }
}
