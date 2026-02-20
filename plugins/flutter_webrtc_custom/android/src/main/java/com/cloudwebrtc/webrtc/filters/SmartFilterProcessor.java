package com.cloudwebrtc.webrtc.filters;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.util.Log;

import java.util.List;

/**
 * Procesador de filtros inteligentes que aplica efectos solo en zonas específicas del rostro
 */
public class SmartFilterProcessor {
    private static final String TAG = "SmartFilterProcessor";
    
    private Paint lipstickPaint;
    private Paint blusherPaint;
    private Paint blurPaint;
    private Paint brightnessPaint;

    public SmartFilterProcessor() {
        initializePaints();
    }

    private void initializePaints() {
        // Paint para labial
        lipstickPaint = new Paint();
        lipstickPaint.setAntiAlias(true);
        lipstickPaint.setStyle(Paint.Style.FILL);
        lipstickPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.OVERLAY));
        
        // Paint para rubor
        blusherPaint = new Paint();
        blusherPaint.setAntiAlias(true);
        blusherPaint.setStyle(Paint.Style.FILL);
        blusherPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.OVERLAY));
        
        // Paint para suavizado
        blurPaint = new Paint();
        blurPaint.setAntiAlias(true);
        blurPaint.setAlpha(128);
        
        // Paint para brillo
        brightnessPaint = new Paint();
        brightnessPaint.setAntiAlias(true);
        brightnessPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SCREEN));
    }

    /**
     * Aplica filtros inteligentes basados en landmarks faciales
     */
    public Bitmap applySmartFilters(Bitmap originalBitmap, 
                                   FaceLandmarkDetector.FaceLandmarks landmarks,
                                   float lipstickIntensity,
                                   float blusherIntensity,
                                   float smoothIntensity,
                                   float brightnessIntensity) {
        
        if (landmarks == null || !landmarks.isValid()) {
            Log.d(TAG, " No valid landmarks, applying basic filters");
            return applyBasicFilters(originalBitmap, lipstickIntensity, blusherIntensity, 
                                   smoothIntensity, brightnessIntensity);
        }

        try {
            // Crear copia mutable del bitmap
            Bitmap processedBitmap = originalBitmap.copy(Bitmap.Config.ARGB_8888, true);
            Canvas canvas = new Canvas(processedBitmap);
            
            Log.d(TAG, " Applying smart filters with landmarks");

            // Aplicar labial en los labios detectados
            if (lipstickIntensity > 0 && landmarks.lips.size() > 0) {
                applyLipstick(canvas, landmarks.lips, lipstickIntensity);
            }

            // Aplicar rubor en las mejillas detectadas
            if (blusherIntensity > 0) {
                if (landmarks.leftCheek.size() > 0) {
                    applyBlusher(canvas, landmarks.leftCheek, blusherIntensity);
                }
                if (landmarks.rightCheek.size() > 0) {
                    applyBlusher(canvas, landmarks.rightCheek, blusherIntensity);
                }
            }

            // Aplicar suavizado en toda la cara (excluyendo ojos)
            if (smoothIntensity > 0) {
                applySkinSmoothing(canvas, landmarks, smoothIntensity);
            }

            // Aplicar brillo en los ojos
            if (brightnessIntensity > 0) {
                if (landmarks.leftEye.size() > 0) {
                    applyEyeBrightness(canvas, landmarks.leftEye, brightnessIntensity);
                }
                if (landmarks.rightEye.size() > 0) {
                    applyEyeBrightness(canvas, landmarks.rightEye, brightnessIntensity);
                }
            }

            return processedBitmap;

        } catch (Exception e) {
            Log.e(TAG, "Error applying smart filters: " + e.getMessage());
            return originalBitmap;
        }
    }

    /**
     * Aplica labial realista en los labios detectados
     */
    private void applyLipstick(Canvas canvas, List<PointF> lipPoints, float intensity) {
        if (lipPoints.size() < 3) return;

        // Crear path para los labios
        Path lipPath = new Path();
        PointF firstPoint = lipPoints.get(0);
        lipPath.moveTo(firstPoint.x, firstPoint.y);
        
        for (int i = 1; i < lipPoints.size(); i++) {
            PointF point = lipPoints.get(i);
            lipPath.lineTo(point.x, point.y);
        }
        lipPath.close();

        // Color labial realista (rojo con alpha basado en intensidad)
        int alpha = (int) (intensity * 180); // Max 180 para ser realista
        int lipColor = Color.argb(alpha, 200, 50, 70); // Rojo labial
        lipstickPaint.setColor(lipColor);

        // Aplicar labial
        canvas.drawPath(lipPath, lipstickPaint);
        
        Log.d(TAG, " Applied lipstick with intensity " + intensity + " to " + lipPoints.size() + " points");
    }

    /**
     * Aplica rubor realista en las mejillas detectadas
     */
    private void applyBlusher(Canvas canvas, List<PointF> cheekPoints, float intensity) {
        if (cheekPoints.size() < 3) return;

        // Crear path para la mejilla
        Path cheekPath = new Path();
        PointF firstPoint = cheekPoints.get(0);
        cheekPath.moveTo(firstPoint.x, firstPoint.y);
        
        for (int i = 1; i < cheekPoints.size(); i++) {
            PointF point = cheekPoints.get(i);
            cheekPath.lineTo(point.x, point.y);
        }
        cheekPath.close();

        // Color rubor realista (rosado con alpha basado en intensidad)
        int alpha = (int) (intensity * 120); // Más sutil que el labial
        int blushColor = Color.argb(alpha, 255, 160, 180); // Rosado suave
        blusherPaint.setColor(blushColor);

        // Aplicar rubor
        canvas.drawPath(cheekPath, blusherPaint);
        
        Log.d(TAG, " Applied blusher with intensity " + intensity + " to " + cheekPoints.size() + " points");
    }

    /**
     * Aplica suavizado solo en la piel (evitando ojos y labios)
     */
    private void applySkinSmoothing(Canvas canvas, FaceLandmarkDetector.FaceLandmarks landmarks, float intensity) {
        // TODO: Implementar suavizado inteligente que evite ojos y labios
        // Por ahora aplicamos un efecto general más sutil
        int alpha = (int) (intensity * 50);
        blurPaint.setColor(Color.argb(alpha, 255, 220, 200)); // Tono piel
        
        // Aplicar en áreas de mejillas (simulando suavizado de piel)
        for (PointF point : landmarks.leftCheek) {
            canvas.drawCircle(point.x, point.y, 20 * intensity, blurPaint);
        }
        for (PointF point : landmarks.rightCheek) {
            canvas.drawCircle(point.x, point.y, 20 * intensity, blurPaint);
        }
        
        Log.d(TAG, "✨ Applied skin smoothing with intensity " + intensity);
    }

    /**
     * Aplica brillo en los ojos detectados
     */
    private void applyEyeBrightness(Canvas canvas, List<PointF> eyePoints, float intensity) {
        if (eyePoints.size() < 3) return;

        // Calcular centro del ojo
        float centerX = 0, centerY = 0;
        for (PointF point : eyePoints) {
            centerX += point.x;
            centerY += point.y;
        }
        centerX /= eyePoints.size();
        centerY /= eyePoints.size();

        // Aplicar brillo en el centro del ojo
        int alpha = (int) (intensity * 150);
        brightnessPaint.setColor(Color.argb(alpha, 255, 255, 255));
        canvas.drawCircle(centerX, centerY, 15 * intensity, brightnessPaint);
        
        Log.d(TAG, "️ Applied eye brightness with intensity " + intensity);
    }

    /**
     * Aplica filtros básicos cuando no hay landmarks disponibles
     */
    private Bitmap applyBasicFilters(Bitmap originalBitmap, float lipstick, float blusher, 
                                   float smooth, float brightness) {
        // Fallback a filtros básicos globales
        Bitmap processedBitmap = originalBitmap.copy(Bitmap.Config.ARGB_8888, true);
        Canvas canvas = new Canvas(processedBitmap);
        
        // Aplicar efectos globales básicos
        if (lipstick > 0) {
            int alpha = (int) (lipstick * 30);
            Paint globalPaint = new Paint();
            globalPaint.setColor(Color.argb(alpha, 200, 50, 70));
            globalPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.OVERLAY));
            canvas.drawRect(0, 0, originalBitmap.getWidth(), originalBitmap.getHeight(), globalPaint);
        }
        
        Log.d(TAG, " Applied basic fallback filters");
        return processedBitmap;
    }
}