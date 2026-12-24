package com.otonoj1301.ytcar.voice;

import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioTrack;
import android.os.Handler;
import android.os.Looper;

/* JADX INFO: loaded from: classes.dex */
final class VoiceCuePlayer implements VoiceCue {
    static final int SAMPLE_RATE = 24000;
    private final Handler main = new Handler(Looper.getMainLooper());
    private AudioTrack playing;

    @Override // com.otonoj1301.ytcar.voice.VoiceCue
    public void finish() {
    }

    @Override // com.otonoj1301.ytcar.voice.VoiceCue
    public void start() {
    }

    VoiceCuePlayer() {
    }

    private void play(short[] sArr) {
        releaseCurrent();
        try {
            final AudioTrack audioTrackBuild = new AudioTrack.Builder().setAudioAttributes(new AudioAttributes.Builder().setUsage(16).setContentType(4).build()).setAudioFormat(new AudioFormat.Builder().setEncoding(2).setSampleRate(SAMPLE_RATE).setChannelMask(4).build()).setBufferSizeInBytes(sArr.length * 2).setTransferMode(0).build();
            if (audioTrackBuild.write(sArr, 0, sArr.length) != sArr.length) {
                audioTrackBuild.release();
                return;
            }
            audioTrackBuild.setVolume(0.42f);
            this.playing = audioTrackBuild;
            audioTrackBuild.play();
            this.main.postDelayed(new Runnable() { // from class: com.otonoj1301.ytcar.voice.VoiceCuePlayer$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$play$0(audioTrackBuild);
                }
            }, ((((long) sArr.length) * 1000) / 24000) + 80);
        } catch (RuntimeException unused) {
            releaseCurrent();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$play$0(AudioTrack audioTrack) {
        if (this.playing == audioTrack) {
            releaseCurrent();
        }
    }

    static short[] samples(boolean z) {
        double dNote;
        double dNote2;
        int i = (int) ((z ? 0.24d : 0.22d) * 24000.0d);
        short[] sArr = new short[i];
        for (int i2 = 0; i2 < i; i2++) {
            double d = ((double) i2) / 24000.0d;
            if (z) {
                dNote = note(d, 0.0d, 0.145d, 620.0d, 820.0d, 0.72d);
                dNote2 = note(d, 0.075d, 0.165d, 820.0d, 1080.0d, 0.82d);
            } else {
                dNote = note(d, 0.0d, 0.135d, 980.0d, 780.0d, 0.76d);
                dNote2 = note(d, 0.07d, 0.15d, 720.0d, 560.0d, 0.82d);
            }
            sArr[i2] = (short) Math.round(Math.max(-1.0d, Math.min(1.0d, dNote + dNote2)) * 10000.0d);
        }
        return sArr;
    }

    private static double note(double d, double d2, double d3, double d4, double d5, double d6) {
        double d7 = d - d2;
        if (d7 < 0.0d || d7 >= d3) {
            return 0.0d;
        }
        double d8 = ((d4 * d7) + ((((d5 - d4) * d7) * d7) / (d3 * 2.0d))) * 6.283185307179586d;
        return (Math.sin(d8) + (Math.sin((d8 * 2.0d) + 0.35d) * 0.12d)) * Math.pow(Math.sin((d7 / d3) * 3.141592653589793d), 0.72d) * d6;
    }

    private void releaseCurrent() {
        AudioTrack audioTrack = this.playing;
        this.playing = null;
        if (audioTrack == null) {
            return;
        }
        try {
            audioTrack.stop();
        } catch (IllegalStateException unused) {
        }
        audioTrack.release();
    }

    @Override // com.otonoj1301.ytcar.voice.VoiceCue
    public void release() {
        this.main.removeCallbacksAndMessages(null);
        releaseCurrent();
    }
}
