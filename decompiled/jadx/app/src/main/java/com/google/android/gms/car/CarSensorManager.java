package com.google.android.gms.car;

/* JADX INFO: loaded from: classes.dex */
public interface CarSensorManager {

    public interface CarSensorEventListener {
        void onSensorChanged(int i, long j, float[] fArr, byte[] bArr);
    }

    public static class RawEventData {
        public final byte[] byteValues;
        public final float[] floatValues;
        public final int sensorType;
        public final long timeStamp;

        public RawEventData(int i, long j, float[] fArr, byte[] bArr) {
            this.sensorType = i;
            this.timeStamp = j;
            this.floatValues = fArr;
            this.byteValues = bArr;
        }
    }

    int[] getEvConnectorTypes() throws CarNotConnectedException;

    int[] getFuelTypes() throws CarNotConnectedException;

    RawEventData getLatestSensorEvent(int i) throws CarNotConnectedException;

    int getLocationCharacterization() throws CarNotConnectedException;

    int[] getSupportedSensors() throws CarNotConnectedException;

    boolean isSensorSupported(int i) throws CarNotConnectedException;

    boolean registerListener(CarSensorEventListener carSensorEventListener, int i, int i2) throws CarNotConnectedException;

    void unregisterListener(CarSensorEventListener carSensorEventListener);

    void unregisterListener(CarSensorEventListener carSensorEventListener, int i);
}
