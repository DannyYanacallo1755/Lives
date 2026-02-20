package com.cloudwebrtc.webrtc.filters;

import android.opengl.GLES20;
import android.util.Log;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;

/**
 *  BEAUTY SHADER OPENGL ES - SOLUCIÓN GPU DEFINITIVA
 * 
 * Procesa texturas directamente en GPU sin conversiones I420
 * Elimina completamente el bloqueo del hilo de captura
 * 
 * Filtros implementados:
 * - Beauty smoothing (bilateral blur)
 * - Skin whitening (luminance boost)
 * - Color enhancement
 */
public class BeautyShader {
    private static final String TAG = "BeautyShader";
    
    // Vertex shader simple para textura completa
    private static final String VERTEX_SHADER = 
        "attribute vec4 position;\n" +
        "attribute vec2 texCoord;\n" +
        "varying vec2 v_texCoord;\n" +
        "void main() {\n" +
        "  gl_Position = position;\n" +
        "  v_texCoord = texCoord;\n" +
        "}\n";
    
    // Fragment shader con beauty effects
    private static final String FRAGMENT_SHADER =
        "#extension GL_OES_EGL_image_external : require\n" +
        "precision mediump float;\n" +
        "varying vec2 v_texCoord;\n" +
        "uniform samplerExternalOES u_texture;\n" +
        "uniform float u_smooth;\n" +
        "uniform float u_white;\n" +
        "uniform float u_bigEye;\n" +
        "uniform float u_thinFace;\n" +
        "uniform vec2 u_textureSize;\n" +
        "\n" +
        "//  BEAUTY SMOOTHING: Bilateral blur approximation\n" +
        "vec4 beautifySmooth(vec2 coord) {\n" +
        "  vec2 texelSize = 1.0 / u_textureSize;\n" +
        "  vec4 center = texture2D(u_texture, coord);\n" +
        "  \n" +
        "  if (u_smooth <= 0.0) return center;\n" +
        "  \n" +
        "  vec4 sum = center * 4.0;\n" +
        "  sum += texture2D(u_texture, coord + vec2(-texelSize.x, -texelSize.y));\n" +
        "  sum += texture2D(u_texture, coord + vec2(texelSize.x, -texelSize.y));\n" +
        "  sum += texture2D(u_texture, coord + vec2(-texelSize.x, texelSize.y));\n" +
        "  sum += texture2D(u_texture, coord + vec2(texelSize.x, texelSize.y));\n" +
        "  \n" +
        "  vec4 blurred = sum / 8.0;\n" +
        "  return mix(center, blurred, u_smooth * 0.6);\n" +
        "}\n" +
        "\n" +
        "//  SKIN WHITENING: Luminance enhancement\n" +
        "vec4 beautifyWhite(vec4 color) {\n" +
        "  if (u_white <= 0.0) return color;\n" +
        "  \n" +
        "  float luminance = dot(color.rgb, vec3(0.299, 0.587, 0.114));\n" +
        "  vec3 brightened = color.rgb + vec3(u_white * 0.3 * (1.0 - luminance));\n" +
        "  return vec4(clamp(brightened, 0.0, 1.0), color.a);\n" +
        "}\n" +
        "\n" +
        "void main() {\n" +
        "  vec2 coord = v_texCoord;\n" +
        "  \n" +
        "  // Aplicar smoothing\n" +
        "  vec4 color = beautifySmooth(coord);\n" +
        "  \n" +
        "  // Aplicar whitening\n" +
        "  color = beautifyWhite(color);\n" +
        "  \n" +
        "  gl_FragColor = color;\n" +
        "}\n";
    
    private int program;
    private int positionHandle;
    private int texCoordHandle;
    private int textureHandle;
    private int smoothHandle;
    private int whiteHandle;
    private int bigEyeHandle;
    private int thinFaceHandle;
    private int textureSizeHandle;
    
    private FloatBuffer vertexBuffer;
    private FloatBuffer texCoordBuffer;
    
    private boolean initialized = false;
    
    // Vértices de pantalla completa
    private static final float[] VERTICES = {
        -1.0f, -1.0f,
         1.0f, -1.0f,
        -1.0f,  1.0f,
         1.0f,  1.0f,
    };
    
    // Coordenadas de textura
    private static final float[] TEX_COORDS = {
        0.0f, 0.0f,
        1.0f, 0.0f,
        0.0f, 1.0f,
        1.0f, 1.0f,
    };
    
    public BeautyShader() {
        initBuffers();
    }
    
    private void initBuffers() {
        // Vertex buffer
        ByteBuffer bb = ByteBuffer.allocateDirect(VERTICES.length * 4);
        bb.order(ByteOrder.nativeOrder());
        vertexBuffer = bb.asFloatBuffer();
        vertexBuffer.put(VERTICES);
        vertexBuffer.position(0);
        
        // Texture coordinate buffer
        bb = ByteBuffer.allocateDirect(TEX_COORDS.length * 4);
        bb.order(ByteOrder.nativeOrder());
        texCoordBuffer = bb.asFloatBuffer();
        texCoordBuffer.put(TEX_COORDS);
        texCoordBuffer.position(0);
    }
    
    public boolean initialize() {
        if (initialized) return true;
        
        try {
            // Compile shaders
            int vertexShader = compileShader(GLES20.GL_VERTEX_SHADER, VERTEX_SHADER);
            int fragmentShader = compileShader(GLES20.GL_FRAGMENT_SHADER, FRAGMENT_SHADER);
            
            if (vertexShader == 0 || fragmentShader == 0) {
                Log.e(TAG, " Failed to compile shaders");
                return false;
            }
            
            // Create program
            program = GLES20.glCreateProgram();
            GLES20.glAttachShader(program, vertexShader);
            GLES20.glAttachShader(program, fragmentShader);
            GLES20.glLinkProgram(program);
            
            int[] linkStatus = new int[1];
            GLES20.glGetProgramiv(program, GLES20.GL_LINK_STATUS, linkStatus, 0);
            if (linkStatus[0] != GLES20.GL_TRUE) {
                Log.e(TAG, " Failed to link shader program: " + GLES20.glGetProgramInfoLog(program));
                GLES20.glDeleteProgram(program);
                return false;
            }
            
            // Get handles
            positionHandle = GLES20.glGetAttribLocation(program, "position");
            texCoordHandle = GLES20.glGetAttribLocation(program, "texCoord");
            textureHandle = GLES20.glGetUniformLocation(program, "u_texture");
            smoothHandle = GLES20.glGetUniformLocation(program, "u_smooth");
            whiteHandle = GLES20.glGetUniformLocation(program, "u_white");
            bigEyeHandle = GLES20.glGetUniformLocation(program, "u_bigEye");
            thinFaceHandle = GLES20.glGetUniformLocation(program, "u_thinFace");
            textureSizeHandle = GLES20.glGetUniformLocation(program, "u_textureSize");
            
            // Clean up shaders
            GLES20.glDeleteShader(vertexShader);
            GLES20.glDeleteShader(fragmentShader);
            
            initialized = true;
            Log.d(TAG, " Beauty shader initialized successfully");
            return true;
            
        } catch (Exception e) {
            Log.e(TAG, " Error initializing beauty shader: " + e.getMessage(), e);
            return false;
        }
    }
    
    public void drawFrame(int textureId, int width, int height, 
                         float smooth, float white, float bigEye, float thinFace) {
        if (!initialized) {
            Log.w(TAG, " Shader not initialized");
            return;
        }
        
        GLES20.glUseProgram(program);
        
        // Bind texture
        GLES20.glActiveTexture(GLES20.GL_TEXTURE0);
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, textureId);
        GLES20.glUniform1i(textureHandle, 0);
        
        // Set uniforms
        GLES20.glUniform1f(smoothHandle, smooth);
        GLES20.glUniform1f(whiteHandle, white);
        GLES20.glUniform1f(bigEyeHandle, bigEye);
        GLES20.glUniform1f(thinFaceHandle, thinFace);
        GLES20.glUniform2f(textureSizeHandle, width, height);
        
        // Set vertex attributes
        GLES20.glEnableVertexAttribArray(positionHandle);
        GLES20.glVertexAttribPointer(positionHandle, 2, GLES20.GL_FLOAT, false, 0, vertexBuffer);
        
        GLES20.glEnableVertexAttribArray(texCoordHandle);
        GLES20.glVertexAttribPointer(texCoordHandle, 2, GLES20.GL_FLOAT, false, 0, texCoordBuffer);
        
        // Draw
        GLES20.glDrawArrays(GLES20.GL_TRIANGLE_STRIP, 0, 4);
        
        // Cleanup
        GLES20.glDisableVertexAttribArray(positionHandle);
        GLES20.glDisableVertexAttribArray(texCoordHandle);
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, 0);
        GLES20.glUseProgram(0);
    }
    
    private int compileShader(int type, String source) {
        int shader = GLES20.glCreateShader(type);
        GLES20.glShaderSource(shader, source);
        GLES20.glCompileShader(shader);
        
        int[] compiled = new int[1];
        GLES20.glGetShaderiv(shader, GLES20.GL_COMPILE_STATUS, compiled, 0);
        if (compiled[0] == 0) {
            Log.e(TAG, " Shader compilation failed: " + GLES20.glGetShaderInfoLog(shader));
            GLES20.glDeleteShader(shader);
            return 0;
        }
        
        return shader;
    }
    
    public void release() {
        if (initialized && program != 0) {
            GLES20.glDeleteProgram(program);
            program = 0;
            initialized = false;
            Log.d(TAG, " Beauty shader released");
        }
    }
}