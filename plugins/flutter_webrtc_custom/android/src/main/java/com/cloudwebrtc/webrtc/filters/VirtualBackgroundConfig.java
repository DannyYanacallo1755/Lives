package com.cloudwebrtc.webrtc.filters;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;

/**
 * Configuration class for virtual background settings
 */
public class VirtualBackgroundConfig {
    public enum Type {
        NONE,
        BLUR,
        COLOR,
        IMAGE
    }
    
    private Type type = Type.NONE;
    private boolean enabled = false;
    private float intensity = 0.5f;
    
    // For blur background
    private float blurRadius = 10.0f;
    
    // For color background
    private int backgroundColor = 0xFF00FF00; // Default green
    
    // For image background
    private String imagePath = null;
    private byte[] imageData = null;
    
    public VirtualBackgroundConfig() {
    }
    
    public static VirtualBackgroundConfig createNone() {
        return new VirtualBackgroundConfig();
    }
    
    public static VirtualBackgroundConfig createBlur(float radius, float intensity) {
        VirtualBackgroundConfig config = new VirtualBackgroundConfig();
        config.type = Type.BLUR;
        config.enabled = true;
        config.blurRadius = radius;
        config.intensity = intensity;
        return config;
    }
    
    public static VirtualBackgroundConfig createColor(int color, float intensity) {
        VirtualBackgroundConfig config = new VirtualBackgroundConfig();
        config.type = Type.COLOR;
        config.enabled = true;
        config.backgroundColor = color;
        config.intensity = intensity;
        return config;
    }
    
    public static VirtualBackgroundConfig createImage(@NonNull String imagePath, float intensity) {
        VirtualBackgroundConfig config = new VirtualBackgroundConfig();
        config.type = Type.IMAGE;
        config.enabled = true;
        config.imagePath = imagePath;
        config.intensity = intensity;
        return config;
    }
    
    public static VirtualBackgroundConfig createImage(@NonNull byte[] imageData, float intensity) {
        VirtualBackgroundConfig config = new VirtualBackgroundConfig();
        config.type = Type.IMAGE;
        config.enabled = true;
        config.imageData = imageData;
        config.intensity = intensity;
        return config;
    }
    
    // Getters
    public Type getType() {
        return type;
    }
    
    public boolean isEnabled() {
        return enabled;
    }
    
    public float getIntensity() {
        return intensity;
    }
    
    public float getBlurRadius() {
        return blurRadius;
    }
    
    public int getBackgroundColor() {
        return backgroundColor;
    }
    
    @Nullable
    public String getImagePath() {
        return imagePath;
    }
    
    @Nullable
    public byte[] getImageData() {
        return imageData;
    }
    
    // Setters
    public void setType(Type type) {
        this.type = type;
    }
    
    public void setEnabled(boolean enabled) {
        this.enabled = enabled;
    }
    
    public void setIntensity(float intensity) {
        this.intensity = Math.max(0.0f, Math.min(1.0f, intensity));
    }
    
    public void setBlurRadius(float blurRadius) {
        this.blurRadius = Math.max(0.0f, blurRadius);
    }
    
    public void setBackgroundColor(int backgroundColor) {
        this.backgroundColor = backgroundColor;
    }
    
    public void setImagePath(@Nullable String imagePath) {
        this.imagePath = imagePath;
        this.imageData = null; // Clear image data when setting path
    }
    
    public void setImageData(@Nullable byte[] imageData) {
        this.imageData = imageData;
        this.imagePath = null; // Clear image path when setting data
    }
    
    @Override
    public String toString() {
        return "VirtualBackgroundConfig{" +
                "type=" + type +
                ", enabled=" + enabled +
                ", intensity=" + intensity +
                ", blurRadius=" + blurRadius +
                ", backgroundColor=" + String.format("#%08X", backgroundColor) +
                ", imagePath='" + imagePath + '\'' +
                ", hasImageData=" + (imageData != null) +
                '}';
    }
}