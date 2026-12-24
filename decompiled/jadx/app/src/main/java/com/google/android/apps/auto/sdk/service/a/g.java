package com.google.android.apps.auto.sdk.service.a;

import android.support.car.hardware.CarSensorManager;

/* JADX INFO: loaded from: classes.dex */
final class g implements com.google.android.apps.auto.sdk.service.a.c.d<CarSensorManager.OnSensorChangedListener, h> {
    private /* synthetic */ f a;

    g(f fVar) {
        this.a = fVar;
    }

    @Override // com.google.android.apps.auto.sdk.service.a.c.d
    public final /* synthetic */ com.google.android.apps.auto.sdk.service.a.c.a a(CarSensorManager.OnSensorChangedListener onSensorChangedListener) {
        return new h(this.a, onSensorChangedListener);
    }
}
