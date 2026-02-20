package com.cloudwebrtc.webrtc.video;

import android.Manifest;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.ImageFormat;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CaptureRequest;
import android.media.Image;
import android.media.ImageReader;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.util.Log;
import android.util.Size;
import android.view.Surface;

import androidx.core.app.ActivityCompat;

import java.nio.ByteBuffer;
import java.util.Arrays;

import ai.deepar.ar.DeepAR;
import ai.deepar.ar.DeepARImageFormat;

/**
 * Camera2Reader - Lee frames de Camera2 y los alimenta a DeepAR
 * 
 * Esta es la FUENTE REAL de video que resuelve el ciclo:
 * Camera2 → ImageReader → DeepAR.receiveFrame() → frameAvailable → WebRTC
 */
public class Camera2Reader {
    private static final String TAG = "Camera2Reader";
    
    private Context context;
    private DeepAR deepAR;
    private CameraManager cameraManager;
    private CameraDevice cameraDevice;
    private CameraCaptureSession captureSession;
    private ImageReader imageReader;
    private HandlerThread backgroundThread;
    private Handler backgroundHandler;
    private Handler uiHandler; // Handler del UI thread para receiveFrame
    
    // Buffer pool para evitar allocaciones constantes y OutOfMemoryError
    private ByteBuffer reusableBuffer = null;
    private long lastFrameTime = 0;
    private static final long MIN_FRAME_INTERVAL_MS = 16; // Max 60 fps - Optimización máxima
    
    private int width = 1280;  // 720p HD landscape - Óptimo para DeepAR en tiempo real
    private int height = 720;  // 720p HD - Balance calidad/rendimiento
    private boolean isRunning = false;
    private boolean isFrontFacing = true; // Por defecto cámara frontal
    
    public Camera2Reader(Context context, DeepAR deepAR) {
        this.context = context;
        this.deepAR = deepAR;
        this.cameraManager = (CameraManager) context.getSystemService(Context.CAMERA_SERVICE);
        this.uiHandler = new Handler(Looper.getMainLooper()); // Handler para UI thread
    }
    
    /**
     * Inicia la captura de cámara
     */
    public void startCamera(int width, int height) {
        this.width = width;
        this.height = height;
        
        startBackgroundThread();
        
        try {
            // Buscar cámara (frontal por defecto)
            String cameraId = getCameraId(isFrontFacing);
            if (cameraId == null) {
                Log.e(TAG, "No se encontró cámara " + (isFrontFacing ? "frontal" : "trasera"));
                return;
            }
            
            // Crear ImageReader para recibir frames
            imageReader = ImageReader.newInstance(width, height, ImageFormat.YUV_420_888, 2);
            imageReader.setOnImageAvailableListener(new ImageReader.OnImageAvailableListener() {
                @Override
                public void onImageAvailable(ImageReader reader) {
                    Image image = null;
                    try {
                        image = reader.acquireLatestImage();
                        if (image != null && deepAR != null) {
                            // CRÍTICO: Convertir Image a ByteBuffer y alimentar a DeepAR
                            convertAndSendFrame(image);
                            image.close();
                        }
                    } catch (Exception e) {
                        Log.e(TAG, "Error procesando frame", e);
                        if (image != null) {
                            image.close();
                        }
                    }
                }
            }, backgroundHandler);
            
            // Verificar permisos
            if (ActivityCompat.checkSelfPermission(context, Manifest.permission.CAMERA) 
                    != PackageManager.PERMISSION_GRANTED) {
                Log.e(TAG, "Sin permiso de cámara");
                return;
            }
            
            // Abrir cámara
            cameraManager.openCamera(cameraId, new CameraDevice.StateCallback() {
                @Override
                public void onOpened(CameraDevice camera) {
                    cameraDevice = camera;
                    createCaptureSession();
                    Log.i(TAG, "Cámara abierta correctamente");
                }
                
                @Override
                public void onDisconnected(CameraDevice camera) {
                    camera.close();
                    cameraDevice = null;
                    Log.w(TAG, "Cámara desconectada");
                }
                
                @Override
                public void onError(CameraDevice camera, int error) {
                    camera.close();
                    cameraDevice = null;
                    Log.e(TAG, "Error abriendo cámara: " + error);
                }
            }, backgroundHandler);
            
        } catch (CameraAccessException e) {
            Log.e(TAG, "Error accediendo a la cámara", e);
        }
    }
    
    /**
     * Crea la sesión de captura
     */
    private void createCaptureSession() {
        try {
            Surface surface = imageReader.getSurface();
            
            final CaptureRequest.Builder captureBuilder = 
                    cameraDevice.createCaptureRequest(CameraDevice.TEMPLATE_PREVIEW);
            captureBuilder.addTarget(surface);
            
            cameraDevice.createCaptureSession(Arrays.asList(surface),
                    new CameraCaptureSession.StateCallback() {
                        @Override
                        public void onConfigured(CameraCaptureSession session) {
                            if (cameraDevice == null) return;
                            
                            captureSession = session;
                            try {
                                // Iniciar captura continua
                                captureBuilder.set(CaptureRequest.CONTROL_MODE,
                                        CaptureRequest.CONTROL_MODE_AUTO);
                                session.setRepeatingRequest(captureBuilder.build(),
                                        null, backgroundHandler);
                                        
                                isRunning = true;
                                Log.i(TAG, "Sesión de captura iniciada");
                            } catch (CameraAccessException e) {
                                Log.e(TAG, "Error iniciando captura", e);
                            }
                        }
                        
                        @Override
                        public void onConfigureFailed(CameraCaptureSession session) {
                            Log.e(TAG, "Falló la configuración de la sesión");
                        }
                    }, backgroundHandler);
                    
        } catch (CameraAccessException e) {
            Log.e(TAG, "Error creando sesión de captura", e);
        }
    }
    
    /**
     * Detiene la captura
     */
    public void stopCamera() {
        isRunning = false;
        
        if (captureSession != null) {
            captureSession.close();
            captureSession = null;
        }
        
        if (cameraDevice != null) {
            cameraDevice.close();
            cameraDevice = null;
        }
        
        if (imageReader != null) {
            imageReader.close();
            imageReader = null;
        }
        
        stopBackgroundThread();
        
        Log.i(TAG, "Cámara detenida");
    }
    
    /**
     * Convierte Image de Camera2 a ByteBuffer y lo envía a DeepAR EN EL UI THREAD
     * OPTIMIZACIÓN 60 FPS: Sin logging en hot path
     */
    private void convertAndSendFrame(final Image image) {
        try {
            // Skip frames si procesamos muy rápido (throttling para reducir carga)
            long currentTime = System.currentTimeMillis();
            if (currentTime - lastFrameTime < MIN_FRAME_INTERVAL_MS) {
                return; // Skip este frame
            }
            lastFrameTime = currentTime;
            
            final int width = image.getWidth();
            final int height = image.getHeight();
            
            // Verificar formato
            if (image.getFormat() != ImageFormat.YUV_420_888) {
                return;
            }
            
            // YUV_420_888 tiene 3 planos: Y, U, V
            Image.Plane[] planes = image.getPlanes();
            if (planes.length < 3) {
                return;
            }
            
            // Calcular tamaño total del buffer
            int ySize = planes[0].getBuffer().remaining();
            int uSize = planes[1].getBuffer().remaining();
            int vSize = planes[2].getBuffer().remaining();
            int totalSize = ySize + uSize + vSize;
            
            // Reutilizar buffer existente o crear uno nuevo solo si es necesario
            if (reusableBuffer == null || reusableBuffer.capacity() != totalSize) {
                // Liberar buffer anterior
                if (reusableBuffer != null) {
                    reusableBuffer.clear();
                    reusableBuffer = null;
                }
                reusableBuffer = ByteBuffer.allocateDirect(totalSize);
            } else {
                // Reutilizar buffer existente
                reusableBuffer.clear();
            }
            
            final ByteBuffer buffer = reusableBuffer;
            
            // Copiar plano Y
            ByteBuffer yBuffer = planes[0].getBuffer();
            yBuffer.rewind();
            buffer.put(yBuffer);
            
            // Intercambiar U y V para corregir tinte rojo
            // Algunos dispositivos Android tienen YUV_420_888 como YVU en lugar de YUV
            // Copiar plano V primero (como si fuera U)
            ByteBuffer vBuffer = planes[2].getBuffer();
            vBuffer.rewind();
            buffer.put(vBuffer);
            
            // Copiar plano U segundo (como si fuera V)
            ByteBuffer uBuffer = planes[1].getBuffer();
            uBuffer.rewind();
            buffer.put(uBuffer);
            
            buffer.rewind();
            
            // Parámetros para DeepAR
            // CRÍTICO: Rotación diferente para cada cámara
            // Frontal: 270° (sensor rotado 90° antihorario desde landscape)
            // Trasera: 90° (sensor rotado 90° horario desde landscape)
            final int rotationDegrees = isFrontFacing ? 270 : 90;
            final int pixelStride = planes[1].getPixelStride(); // Stride del plano U
            
            // CRÍTICO: Mirror solo para cámara frontal
            final boolean mirror = isFrontFacing;
            
            // CRÍTICO: Llamar a receiveFrame en el UI thread (mismo thread donde se inicializó DeepAR)
            // OPTIMIZACIÓN 60 FPS: Sin logging en hot path
            uiHandler.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        // DeepAR ya fue activado con setPaused(false) en DeepARController.startCapture()
                        // Solo enviamos el frame
                        deepAR.receiveFrame(
                            buffer,
                            width,
                            height,
                            rotationDegrees,
                            mirror,
                            DeepARImageFormat.YUV_420_888,
                            pixelStride
                        );
                    } catch (Exception e) {
                        // Error crítico - mantener solo este log
                        Log.e(TAG, "Error en receiveFrame (UI thread)", e);
                    }
                }
            });
            
        } catch (Exception e) {
            Log.e(TAG, "Error convirtiendo frame a ByteBuffer", e);
        }
    }
    
    /**
     * Obtiene el ID de la cámara según orientación
     */
    private String getCameraId(boolean frontFacing) throws CameraAccessException {
        int targetFacing = frontFacing ? 
            CameraCharacteristics.LENS_FACING_FRONT : 
            CameraCharacteristics.LENS_FACING_BACK;
            
        for (String cameraId : cameraManager.getCameraIdList()) {
            CameraCharacteristics characteristics = 
                    cameraManager.getCameraCharacteristics(cameraId);
            Integer facing = characteristics.get(CameraCharacteristics.LENS_FACING);
            if (facing != null && facing == targetFacing) {
                return cameraId;
            }
        }
        return null;
    }
    
    /**
     * Obtiene el ID de la cámara frontal (compatibilidad retroactiva)
     */
    private String getFrontCameraId() throws CameraAccessException {
        return getCameraId(true);
    }
    
    /**
     * Cambia entre cámara frontal y trasera
     */
    public void switchCamera(final Runnable onSuccess, final Runnable onError) {
        Log.d(TAG, "Cambiando cámara de " + (isFrontFacing ? "frontal" : "trasera") + 
                   " a " + (!isFrontFacing ? "frontal" : "trasera"));
        
        // Detener cámara actual
        stopCamera();
        
        // Cambiar orientación
        isFrontFacing = !isFrontFacing;
        
        // CRÍTICO: Reiniciar background thread ANTES de usarlo
        startBackgroundThread();
        
        // Reiniciar con nueva orientación
        backgroundHandler.post(new Runnable() {
            @Override
            public void run() {
                try {
                    Thread.sleep(300); // Dar tiempo para liberar recursos
                    startCamera(width, height);
                    
                    if (onSuccess != null) {
                        onSuccess.run();
                    }
                    Log.i(TAG, "Cámara cambiada exitosamente a " + (isFrontFacing ? "frontal" : "trasera"));
                } catch (Exception e) {
                    Log.e(TAG, "Error cambiando cámara", e);
                    // Revertir cambio
                    isFrontFacing = !isFrontFacing;
                    if (onError != null) {
                        onError.run();
                    }
                }
            }
        });
    }
    
    /**
     * Obtiene el ID de la cámara frontal (DEPRECATED - usar getCameraId)
     */
    private String getFrontCameraId_OLD() throws CameraAccessException {
        for (String cameraId : cameraManager.getCameraIdList()) {
            CameraCharacteristics characteristics = 
                    cameraManager.getCameraCharacteristics(cameraId);
            Integer facing = characteristics.get(CameraCharacteristics.LENS_FACING);
            if (facing != null && facing == CameraCharacteristics.LENS_FACING_FRONT) {
                return cameraId;
            }
        }
        return null;
    }
    
    private void startBackgroundThread() {
        // Evitar crear threads duplicados
        if (backgroundThread != null && backgroundThread.isAlive()) {
            Log.d(TAG, "Background thread ya está corriendo");
            return;
        }
        
        backgroundThread = new HandlerThread("Camera2ReaderThread");
        backgroundThread.start();
        backgroundHandler = new Handler(backgroundThread.getLooper());
        Log.d(TAG, " Background thread iniciado");
    }
    
    private void stopBackgroundThread() {
        if (backgroundThread != null) {
            backgroundThread.quitSafely();
            try {
                backgroundThread.join();
                backgroundThread = null;
                backgroundHandler = null;
            } catch (InterruptedException e) {
                Log.e(TAG, "Error deteniendo background thread", e);
            }
        }
    }
    
    public boolean isRunning() {
        return isRunning;
    }
}
