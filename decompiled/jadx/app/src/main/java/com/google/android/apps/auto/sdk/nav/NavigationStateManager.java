package com.google.android.apps.auto.sdk.nav;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.RemoteException;
import android.os.SystemClock;
import android.util.Log;
import com.google.android.apps.auto.sdk.nav.state.CarInstrumentClusterConfig;
import com.google.android.apps.auto.sdk.nav.state.NavigationSummary;
import com.google.android.apps.auto.sdk.nav.state.TurnEvent;

/* JADX INFO: loaded from: classes.dex */
public class NavigationStateManager extends e<com.google.android.apps.auto.sdk.nav.state.c> {
    private com.google.android.apps.auto.sdk.nav.state.a a;
    private CarInstrumentClusterConfig b = new CarInstrumentClusterConfig();
    private final a c = new a();
    private final com.google.android.apps.auto.sdk.nav.state.c d = new h(this);

    public static final class a {
        private long a = 0;

        /* JADX WARN: Code duplicated, block: B:20:0x0049  */
        /* JADX WARN: Code duplicated, block: B:22:0x005a  */
        /* JADX WARN: Code duplicated, block: B:23:0x005d  */
        public final boolean a(TurnEvent turnEvent, CarInstrumentClusterConfig carInstrumentClusterConfig) {
            long jElapsedRealtime;
            String str;
            if (turnEvent == null) {
                return false;
            }
            if (turnEvent.getTurnImage() == null) {
                jElapsedRealtime = SystemClock.elapsedRealtime();
                if (jElapsedRealtime - this.a < carInstrumentClusterConfig.getMinMessageIntervalMs()) {
                    this.a = jElapsedRealtime;
                    return true;
                }
                str = "Rate limiting turn event message";
            } else if (carInstrumentClusterConfig.supportsImages()) {
                new BitmapFactory.Options().inJustDecodeBounds = true;
                Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(turnEvent.getTurnImage(), 0, turnEvent.getTurnImage().length);
                if (bitmapDecodeByteArray == null) {
                    str = "Dropping turn event since image cannot be decoded";
                } else if (bitmapDecodeByteArray.getWidth() == carInstrumentClusterConfig.getImageWidth() && bitmapDecodeByteArray.getHeight() == carInstrumentClusterConfig.getImageHeight()) {
                    jElapsedRealtime = SystemClock.elapsedRealtime();
                    if (jElapsedRealtime - this.a < carInstrumentClusterConfig.getMinMessageIntervalMs()) {
                        this.a = jElapsedRealtime;
                        return true;
                    }
                    str = "Rate limiting turn event message";
                } else {
                    str = "Dropping turn event since it contains an image with dimensions that do not match the head unit's configuration";
                }
            } else {
                str = "Dropping turn event since it contains an image but the HU does not support images.";
            }
            Log.w("NavigationStateManager", str);
            return false;
        }
    }

    @Override // com.google.android.apps.auto.sdk.nav.e
    final /* synthetic */ com.google.android.apps.auto.sdk.nav.state.c a() {
        return this.d;
    }

    public CarInstrumentClusterConfig getInstrumentClusterConfig() {
        CarInstrumentClusterConfig carInstrumentClusterConfig;
        synchronized (this) {
            carInstrumentClusterConfig = this.b;
        }
        return carInstrumentClusterConfig;
    }

    public void sendNavigationSummary(NavigationSummary navigationSummary) throws RemoteException {
        com.google.android.apps.auto.sdk.nav.state.a aVar;
        if (navigationSummary == null) {
            return;
        }
        synchronized (this) {
            if (b() && (aVar = this.a) != null) {
                aVar.a(navigationSummary);
            }
        }
    }

    public void sendTurnEvent(TurnEvent turnEvent) throws RemoteException {
        com.google.android.apps.auto.sdk.nav.state.a aVar;
        if (turnEvent == null) {
            return;
        }
        synchronized (this) {
            if (b() && this.c.a(turnEvent, this.b) && (aVar = this.a) != null) {
                aVar.a(turnEvent);
            }
        }
    }
}
