package hu.andris.silicool;

import android.content.Context;
import android.opengl.EGL14;
import android.opengl.GLES20;
import android.opengl.GLSurfaceView;
import java.nio.*;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

/** GPU-terhelés: nehéz árnyaló, amelynek mennyiségét a képkockaidőhöz igazítja, hogy a felület ne fagyjon le. */
final class GpuLoad extends GLSurfaceView implements GLSurfaceView.Renderer {
    private static final String VS = "attribute vec2 p; varying vec2 v; void main(){ v=p; gl_Position=vec4(p,0.0,1.0); }";
    private static final String FS = "precision highp float; varying vec2 v; uniform float t; void main(){ vec2 z=v*1.6; float s=0.0;"
        + " for(int i=0;i<48;i++){ z=vec2(sin(z.y*1.7+t)+cos(z.x*1.3), sin(z.x*1.5-t)-cos(z.y*1.9)); s+=exp(-3.0*abs(dot(z,v))); }"
        + " s=s/20.0; gl_FragColor=vec4(s, s*s*0.35, s*0.12, 0.5); }";
    volatile long work;
    volatile boolean failed;
    private int prog, time, passes = 1;
    private long begin, last;
    private final FloatBuffer quad = ByteBuffer.allocateDirect(32).order(ByteOrder.nativeOrder()).asFloatBuffer();

    GpuLoad(Context c) {
        super(c);
        quad.put(new float[]{-1, -1, 1, -1, -1, 1, 1, 1}).position(0);
        setEGLContextClientVersion(2);
        getHolder().setFixedSize(960, 540);
        setRenderer(this);
    }
    private static int shader(int type, String src) {
        int s = GLES20.glCreateShader(type);
        GLES20.glShaderSource(s, src);
        GLES20.glCompileShader(s);
        return s;
    }
    @Override public void onSurfaceCreated(GL10 g, EGLConfig c) {
        prog = GLES20.glCreateProgram();
        GLES20.glAttachShader(prog, shader(GLES20.GL_VERTEX_SHADER, VS));
        GLES20.glAttachShader(prog, shader(GLES20.GL_FRAGMENT_SHADER, FS));
        GLES20.glBindAttribLocation(prog, 0, "p");
        GLES20.glLinkProgram(prog);
        int[] ok = new int[1];
        GLES20.glGetProgramiv(prog, GLES20.GL_LINK_STATUS, ok, 0);
        failed = ok[0] == 0;
        time = GLES20.glGetUniformLocation(prog, "t");
        begin = System.nanoTime();
        // Ne a kijelző frissítése fogja vissza a terhelést.
        EGL14.eglSwapInterval(EGL14.eglGetCurrentDisplay(), 0);
    }
    @Override public void onSurfaceChanged(GL10 g, int w, int h) { GLES20.glViewport(0, 0, w, h); }
    @Override public void onDrawFrame(GL10 g) {
        if (failed) return;
        long t0 = System.nanoTime();
        GLES20.glClearColor(0, 0, 0, 1);
        GLES20.glClear(GLES20.GL_COLOR_BUFFER_BIT);
        GLES20.glUseProgram(prog);
        GLES20.glEnable(GLES20.GL_BLEND); // átlátszóság nélkül a GPU eldobná a takart rétegeket
        GLES20.glBlendFunc(GLES20.GL_SRC_ALPHA, GLES20.GL_ONE_MINUS_SRC_ALPHA);
        GLES20.glEnableVertexAttribArray(0);
        GLES20.glVertexAttribPointer(0, 2, GLES20.GL_FLOAT, false, 0, quad);
        for (int i = 0; i < passes; i++) {
            GLES20.glUniform1f(time, (t0 - begin) / 3e9f + i * 0.01f);
            GLES20.glDrawArrays(GLES20.GL_TRIANGLE_STRIP, 0, 4);
        }
        // Nincs glFinish: így mindig van sorban álló munka, a GPU nem pihen két kép között.
        long ms = last == 0 ? 40 : (t0 - last) / 1000000;
        last = t0;
        work += passes;
        if (ms < 35 && passes < 600) passes += Math.max(1, passes / 8);
        else if (ms > 55 && passes > 1) passes -= Math.max(1, passes / 5);
    }
}
