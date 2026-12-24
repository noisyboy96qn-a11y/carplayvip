package com.google.android.apps.auto.sdk.service.a;

import android.support.car.CarNotConnectedException;
import android.support.car.hardware.CarSensorConfig;
import android.support.car.hardware.CarSensorEvent;
import android.support.car.hardware.CarSensorManager;
import android.util.Log;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class f extends CarSensorManager {
    private final com.google.android.gms.car.CarSensorManager a;
    private ArrayList<Integer> b;
    private int[] c;
    private com.google.android.apps.auto.sdk.service.a.c.b<CarSensorManager.OnSensorChangedListener, h> d = new com.google.android.apps.auto.sdk.service.a.c.b<>(new g(this));

    public f(com.google.android.gms.car.CarSensorManager carSensorManager) {
        this.a = carSensorManager;
    }

    private final List<Integer> a() throws CarNotConnectedException {
        ArrayList<Integer> arrayList = this.b;
        if (arrayList != null) {
            return arrayList;
        }
        this.b = new ArrayList<>();
        try {
            int[] supportedSensors = this.a.getSupportedSensors();
            if (supportedSensors != null) {
                for (int i : supportedSensors) {
                    this.b.add(Integer.valueOf(i));
                }
            }
            return this.b;
        } catch (com.google.android.gms.car.CarNotConnectedException e) {
            Log.e("CSL.CarSensorManagerGms", "Car Not Connected", e);
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.hardware.CarSensorManager
    public final boolean addListener(CarSensorManager.OnSensorChangedListener onSensorChangedListener, int i, int i2) throws CarNotConnectedException, IllegalArgumentException {
        if (!isSensorSupported(i)) {
            return false;
        }
        try {
            return this.a.registerListener((h) this.d.a(Integer.valueOf(i), onSensorChangedListener), i, i2);
        } catch (com.google.android.gms.car.CarNotConnectedException e) {
            this.d.b(Integer.valueOf(i), onSensorChangedListener);
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.hardware.CarSensorManager
    public final CarSensorEvent getLatestSensorEvent(int i) throws CarNotConnectedException {
        try {
            com.google.android.gms.car.CarSensorManager.RawEventData latestSensorEvent = this.a.getLatestSensorEvent(i);
            return new CarSensorEvent(latestSensorEvent.sensorType, latestSensorEvent.timeStamp, latestSensorEvent.floatValues, latestSensorEvent.byteValues, (long[]) null);
        } catch (com.google.android.gms.car.CarNotConnectedException e) {
            Log.e("CSL.CarSensorManagerGms", "Car Not Connected", e);
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.hardware.CarSensorManager
    public final CarSensorConfig getSensorConfig(int i) throws CarNotConnectedException {
        throw new UnsupportedOperationException("getSensorConfig not supported in projection");
    }

    @Override // android.support.car.hardware.CarSensorManager
    public final int[] getSupportedSensors() throws CarNotConnectedException {
        if (this.c == null) {
            List<Integer> listA = a();
            this.c = new int[listA.size()];
            for (int i = 0; i < listA.size(); i++) {
                this.c[i] = listA.get(i).intValue();
            }
        }
        return this.c;
    }

    @Override // android.support.car.hardware.CarSensorManager
    public final boolean isSensorSupported(int i) throws CarNotConnectedException {
        return a().contains(Integer.valueOf(i));
    }

    @Override // android.support.car.CarManagerBase
    public final void onCarDisconnected() {
        com.google.android.apps.auto.sdk.service.a.c.b<CarSensorManager.OnSensorChangedListener, h> bVar = this.d;
        synchronized (bVar.b) {
            bVar.b.clear();
            bVar.a.clear();
        }
    }

    @Override // android.support.car.hardware.CarSensorManager
    public final void removeListener(CarSensorManager.OnSensorChangedListener onSensorChangedListener) {
        this.a.unregisterListener((h) this.d.a(onSensorChangedListener));
    }

    @Override // android.support.car.hardware.CarSensorManager
    public final void removeListener(CarSensorManager.OnSensorChangedListener onSensorChangedListener, int i) {
        this.a.unregisterListener((h) this.d.b(Integer.valueOf(i), onSensorChangedListener), i);
    }
}
