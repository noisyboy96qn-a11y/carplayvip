package com.google.android.apps.auto.sdk.service.a;

import android.support.car.hardware.CarSensorEvent;
import android.support.car.hardware.CarSensorManager;

/* JADX INFO: loaded from: classes.dex */
final class h implements com.google.android.apps.auto.sdk.service.a.c.a<CarSensorManager.OnSensorChangedListener>, com.google.android.gms.car.CarSensorManager.CarSensorEventListener {
    private CarSensorManager.OnSensorChangedListener a;
    private f b;

    public h(f fVar, CarSensorManager.OnSensorChangedListener onSensorChangedListener) {
        this.a = onSensorChangedListener;
        this.b = fVar;
    }

    @Override // com.google.android.apps.auto.sdk.service.a.c.a
    public final /* synthetic */ CarSensorManager.OnSensorChangedListener a() {
        return this.a;
    }

    @Override // com.google.android.gms.car.CarSensorManager.CarSensorEventListener
    public final void onSensorChanged(int i, long j, float[] fArr, byte[] bArr) {
        this.a.onSensorChanged(this.b, new CarSensorEvent(i, j, fArr, bArr, (long[]) null));
    }
}
