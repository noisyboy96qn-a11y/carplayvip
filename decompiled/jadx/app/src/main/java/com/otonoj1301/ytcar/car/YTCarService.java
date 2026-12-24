package com.otonoj1301.ytcar.car;

import android.content.ComponentName;
import android.content.Intent;
import android.content.ServiceConnection;
import android.media.ToneGenerator;
import android.os.IBinder;
import com.google.android.apps.auto.sdk.CarActivity;
import com.google.android.apps.auto.sdk.CarActivityService;
import com.otonoj1301.ytcar.media.PlaybackService;

/* JADX INFO: loaded from: classes.dex */
public final class YTCarService extends CarActivityService {
    private ToneGenerator greetingTone;
    private boolean playbackBound;
    private final ServiceConnection playbackConnection = new ServiceConnection() { // from class: com.otonoj1301.ytcar.car.YTCarService.1
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
        }
    };

    @Override // com.google.android.gms.car.d, android.app.Service
    public void onCreate() {
        super.onCreate();
        this.playbackBound = bindService(new Intent(this, (Class<?>) PlaybackService.class).setAction(PlaybackService.CONNECT), this.playbackConnection, 1);
        try {
            ToneGenerator toneGenerator = new ToneGenerator(5, 80);
            this.greetingTone = toneGenerator;
            toneGenerator.startTone(25, 450);
        } catch (RuntimeException unused) {
            ToneGenerator toneGenerator2 = this.greetingTone;
            if (toneGenerator2 != null) {
                toneGenerator2.release();
            }
            this.greetingTone = null;
        }
    }

    @Override // com.google.android.gms.car.d, android.app.Service
    public void onDestroy() {
        if (this.playbackBound) {
            try {
                unbindService(this.playbackConnection);
            } catch (IllegalArgumentException unused) {
            }
            this.playbackBound = false;
        }
        ToneGenerator toneGenerator = this.greetingTone;
        if (toneGenerator != null) {
            toneGenerator.stopTone();
            this.greetingTone.release();
            this.greetingTone = null;
        }
        super.onDestroy();
    }

    @Override // com.google.android.apps.auto.sdk.CarActivityService, com.google.android.gms.car.d, com.google.android.gms.car.CarActivityServiceProxy.ServiceCallbacks
    public Class<? extends CarActivity> getCarActivity() {
        return YTCarActivity.class;
    }
}
