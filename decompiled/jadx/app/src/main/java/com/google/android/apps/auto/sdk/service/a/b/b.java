package com.google.android.apps.auto.sdk.service.a.b;

import android.support.car.navigation.CarNavigationInstrumentCluster;
import com.google.android.gms.car.CarNavigationStatusManager;

/* JADX INFO: loaded from: classes.dex */
final class b implements CarNavigationStatusManager.CarNavigationStatusListener {
    android.support.car.navigation.CarNavigationStatusManager.CarNavigationCallback a;
    CarNavigationInstrumentCluster b;
    a c;

    b(a aVar) {
        this.c = aVar;
    }

    @Override // com.google.android.gms.car.CarNavigationStatusManager.CarNavigationStatusListener
    public final void onStart(int i, int i2, int i3, int i4, int i5) {
        CarNavigationInstrumentCluster carNavigationInstrumentClusterCreateCustomImageCluster = i2 == 1 ? CarNavigationInstrumentCluster.createCustomImageCluster(i, i3, i4, i5) : CarNavigationInstrumentCluster.createCluster(i);
        this.b = carNavigationInstrumentClusterCreateCustomImageCluster;
        android.support.car.navigation.CarNavigationStatusManager.CarNavigationCallback carNavigationCallback = this.a;
        if (carNavigationCallback != null) {
            carNavigationCallback.onInstrumentClusterStarted(this.c, carNavigationInstrumentClusterCreateCustomImageCluster);
        }
    }

    @Override // com.google.android.gms.car.CarNavigationStatusManager.CarNavigationStatusListener
    public final void onStop() {
        android.support.car.navigation.CarNavigationStatusManager.CarNavigationCallback carNavigationCallback = this.a;
        if (carNavigationCallback != null) {
            carNavigationCallback.onInstrumentClusterStopped(this.c);
        }
    }
}
