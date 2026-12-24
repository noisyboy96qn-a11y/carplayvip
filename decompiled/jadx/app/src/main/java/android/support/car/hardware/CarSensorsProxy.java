package android.support.car.hardware;

import android.content.Context;
import android.content.pm.PackageManager;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.location.GpsSatellite;
import android.location.GpsStatus;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.support.car.Car;
import android.util.Log;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
class CarSensorsProxy {
    private static final int MSG_SENSORT_EVENT = 1;
    private static final String TAG = "CarSensorsProxy";
    private final Sensor mAccelerometerSensor;
    private final CarSensorManager mCarSensorManager;
    private final Sensor mGyroscopeSensor;
    private long mLastAccelerometerDataTime;
    private GpsStatus mLastGpsStatus;
    private long mLastGpsStatusTime;
    private long mLastGyroscopeDataTime;
    private Location mLastLocation;
    private long mLastLocationTime;
    private long mLastMagneticFieldDataTime;
    private final Map<Integer, Set<CarSensorManager.OnSensorChangedListener>> mListenersMultiMap;
    private final LocationManager mLocationManager;
    private final Sensor mMagneticFieldSensor;
    private final SensorManager mSensorManager;
    private final int[] mSupportedSensors;
    private float[] mLastAccelerometerData = new float[3];
    private float[] mLastMagneticFieldData = new float[3];
    private float[] mLastGyroscopeData = new float[3];
    private float[] mR = new float[16];
    private float[] mI = new float[16];
    private float[] mOrientation = new float[3];
    private final GpsStatus.Listener mGpsStatusListener = new GpsStatus.Listener() { // from class: android.support.car.hardware.CarSensorsProxy.1
        @Override // android.location.GpsStatus.Listener
        public void onGpsStatusChanged(int i) {
            if (i == 4) {
                synchronized (CarSensorsProxy.this) {
                    CarSensorsProxy carSensorsProxy = CarSensorsProxy.this;
                    carSensorsProxy.mLastGpsStatus = carSensorsProxy.mLocationManager.getGpsStatus(CarSensorsProxy.this.mLastGpsStatus);
                    CarSensorsProxy.this.mLastGpsStatusTime = System.nanoTime();
                }
                CarSensorsProxy.this.pushSensorChanges(17);
            }
        }
    };
    private final LocationListener mLocationListener = new LocationListener() { // from class: android.support.car.hardware.CarSensorsProxy.2
        @Override // android.location.LocationListener
        public void onLocationChanged(Location location) {
            synchronized (CarSensorsProxy.this) {
                CarSensorsProxy.this.mLastLocation = location;
                CarSensorsProxy.this.mLastLocationTime = System.nanoTime();
            }
            CarSensorsProxy.this.pushSensorChanges(10);
        }

        @Override // android.location.LocationListener
        public void onProviderDisabled(String str) {
        }

        @Override // android.location.LocationListener
        public void onProviderEnabled(String str) {
        }

        @Override // android.location.LocationListener
        public void onStatusChanged(String str, int i, Bundle bundle) {
        }
    };
    private final SensorEventListener mSensorListener = new SensorEventListener() { // from class: android.support.car.hardware.CarSensorsProxy.3
        @Override // android.hardware.SensorEventListener
        public void onAccuracyChanged(Sensor sensor, int i) {
        }

        @Override // android.hardware.SensorEventListener
        public void onSensorChanged(SensorEvent sensorEvent) {
            int type = sensorEvent.sensor.getType();
            synchronized (CarSensorsProxy.this) {
                try {
                    if (type == 1) {
                        System.arraycopy(sensorEvent.values, 0, CarSensorsProxy.this.mLastAccelerometerData, 0, 3);
                        CarSensorsProxy.this.mLastAccelerometerDataTime = System.nanoTime();
                        CarSensorsProxy.this.pushSensorChanges(14);
                    } else if (type == 2) {
                        System.arraycopy(sensorEvent.values, 0, CarSensorsProxy.this.mLastMagneticFieldData, 0, 3);
                        CarSensorsProxy.this.mLastMagneticFieldDataTime = System.nanoTime();
                    } else if (type != 4) {
                        Log.w(CarSensorsProxy.TAG, "Unexpected sensor event type: " + type);
                    } else {
                        System.arraycopy(sensorEvent.values, 0, CarSensorsProxy.this.mLastGyroscopeData, 0, 3);
                        CarSensorsProxy.this.mLastGyroscopeDataTime = System.nanoTime();
                        CarSensorsProxy.this.pushSensorChanges(18);
                    }
                    CarSensorsProxy.this.pushSensorChanges(1);
                } catch (Throwable th) {
                    throw th;
                }
            }
        }
    };
    private final Handler mHandler = new Handler() { // from class: android.support.car.hardware.CarSensorsProxy.4
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            Collection collection;
            if (message.what != 1) {
                Log.w(CarSensorsProxy.TAG, "Unexpected msg dispatched. msg: " + message);
                super.handleMessage(message);
                return;
            }
            int i = message.arg1;
            synchronized (CarSensorsProxy.this) {
                collection = (Collection) CarSensorsProxy.this.mListenersMultiMap.get(Integer.valueOf(i));
            }
            CarSensorEvent carSensorEvent = (CarSensorEvent) message.obj;
            if (carSensorEvent != null) {
                Iterator it = collection.iterator();
                while (it.hasNext()) {
                    ((CarSensorManager.OnSensorChangedListener) it.next()).onSensorChanged(CarSensorsProxy.this.mCarSensorManager, carSensorEvent);
                }
            }
        }
    };

    CarSensorsProxy(CarSensorManager carSensorManager, Context context) {
        this.mLocationManager = (LocationManager) context.getSystemService("location");
        SensorManager sensorManager = (SensorManager) context.getSystemService(Car.SENSOR_SERVICE);
        this.mSensorManager = sensorManager;
        this.mAccelerometerSensor = sensorManager.getDefaultSensor(1);
        this.mMagneticFieldSensor = sensorManager.getDefaultSensor(2);
        this.mGyroscopeSensor = sensorManager.getDefaultSensor(4);
        this.mListenersMultiMap = new HashMap();
        this.mSupportedSensors = initSupportedSensors(context);
        this.mCarSensorManager = carSensorManager;
    }

    private CarSensorEvent createGpsStatusCarSensorEvent(GpsStatus gpsStatus) {
        if (gpsStatus == null) {
            return null;
        }
        Iterator<GpsSatellite> it = gpsStatus.getSatellites().iterator();
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        while (it.hasNext()) {
            i2++;
            if (it.next().usedInFix()) {
                i3++;
            }
        }
        CarSensorEvent carSensorEvent = new CarSensorEvent(17, this.mLastGpsStatusTime, i2 * 4, i2 + 2, 0);
        carSensorEvent.intValues[0] = i3;
        carSensorEvent.intValues[1] = i2;
        for (GpsSatellite gpsSatellite : gpsStatus.getSatellites()) {
            int i4 = i * 4;
            carSensorEvent.floatValues[i4] = gpsSatellite.getPrn();
            carSensorEvent.floatValues[i4 + 1] = gpsSatellite.getSnr();
            carSensorEvent.floatValues[i4 + 2] = gpsSatellite.getAzimuth();
            carSensorEvent.floatValues[i4 + 3] = gpsSatellite.getElevation();
            carSensorEvent.intValues[i + 2] = gpsSatellite.usedInFix() ? 1 : 0;
            i++;
        }
        return carSensorEvent;
    }

    private CarSensorEvent getSensorEvent(int i) {
        CarSensorEvent carSensorEvent;
        synchronized (this) {
            CarSensorEvent carSensorEventCreateGpsStatusCarSensorEvent = null;
            try {
                if (i != 1) {
                    if (i != 10) {
                        if (i != 14) {
                            if (i != 17) {
                                if (i != 18) {
                                    Log.w(TAG, "[getSensorEvent]: Unsupported sensor type:" + i);
                                    return null;
                                }
                                if (this.mLastGyroscopeDataTime != 0) {
                                    carSensorEvent = new CarSensorEvent(i, this.mLastGyroscopeDataTime, 3, 0, 0);
                                    carSensorEvent.floatValues[0] = this.mLastGyroscopeData[0];
                                    carSensorEvent.floatValues[1] = this.mLastGyroscopeData[1];
                                    carSensorEvent.floatValues[2] = this.mLastGyroscopeData[2];
                                    carSensorEventCreateGpsStatusCarSensorEvent = carSensorEvent;
                                }
                            } else if (this.mLastGpsStatusTime != 0) {
                                carSensorEventCreateGpsStatusCarSensorEvent = createGpsStatusCarSensorEvent(this.mLastGpsStatus);
                            }
                        } else if (this.mLastAccelerometerDataTime != 0) {
                            carSensorEvent = new CarSensorEvent(i, this.mLastAccelerometerDataTime, 3, 0, 0);
                            carSensorEvent.floatValues[0] = this.mLastAccelerometerData[0];
                            carSensorEvent.floatValues[1] = this.mLastAccelerometerData[1];
                            carSensorEvent.floatValues[2] = this.mLastAccelerometerData[2];
                            carSensorEventCreateGpsStatusCarSensorEvent = carSensorEvent;
                        }
                    } else if (this.mLastLocationTime != 0) {
                        CarSensorEvent carSensorEvent2 = new CarSensorEvent(i, this.mLastLocationTime, 6, 3, 0);
                        populateLocationCarSensorEvent(carSensorEvent2, this.mLastLocation);
                        carSensorEventCreateGpsStatusCarSensorEvent = carSensorEvent2;
                    }
                } else if (this.mLastMagneticFieldDataTime != 0 && this.mLastAccelerometerDataTime != 0) {
                    carSensorEvent = new CarSensorEvent(i, Math.max(this.mLastMagneticFieldDataTime, this.mLastAccelerometerDataTime), 3, 0, 0);
                    SensorManager.getRotationMatrix(this.mR, this.mI, this.mLastAccelerometerData, this.mLastMagneticFieldData);
                    SensorManager.getOrientation(this.mR, this.mOrientation);
                    carSensorEvent.floatValues[0] = (float) Math.toDegrees(this.mOrientation[0]);
                    carSensorEvent.floatValues[1] = (float) Math.toDegrees(this.mOrientation[1]);
                    carSensorEvent.floatValues[2] = (float) Math.toDegrees(this.mOrientation[2]);
                    carSensorEventCreateGpsStatusCarSensorEvent = carSensorEvent;
                }
                return carSensorEventCreateGpsStatusCarSensorEvent;
            } catch (Throwable th) {
                throw th;
            }
        }
    }

    private int[] initSupportedSensors(Context context) {
        HashSet hashSet = new HashSet();
        PackageManager packageManager = context.getPackageManager();
        if (packageManager.hasSystemFeature("android.hardware.sensor.compass") && packageManager.hasSystemFeature("android.hardware.sensor.accelerometer")) {
            hashSet.add(1);
        }
        if (packageManager.hasSystemFeature("android.hardware.sensor.accelerometer")) {
            hashSet.add(14);
        }
        if (packageManager.hasSystemFeature("android.hardware.sensor.gyroscope")) {
            hashSet.add(18);
        }
        if (packageManager.hasSystemFeature("android.hardware.location")) {
            hashSet.add(10);
            hashSet.add(17);
        }
        return toIntArray(hashSet);
    }

    private void populateLocationCarSensorEvent(CarSensorEvent carSensorEvent, Location location) {
        int i;
        if (location == null) {
            return;
        }
        carSensorEvent.intValues[1] = (int) (location.getLongitude() * 1.0E7d);
        carSensorEvent.intValues[1] = (int) (location.getLatitude() * 1.0E7d);
        if (location.hasAccuracy()) {
            carSensorEvent.floatValues[2] = location.getAccuracy();
            i = 7;
        } else {
            i = 3;
        }
        if (location.hasAltitude()) {
            i |= 8;
            carSensorEvent.floatValues[3] = (float) location.getAltitude();
        }
        if (location.hasSpeed()) {
            i |= 16;
            carSensorEvent.floatValues[4] = location.getSpeed();
        }
        if (location.hasBearing()) {
            i |= 32;
            carSensorEvent.floatValues[5] = location.getBearing();
        }
        carSensorEvent.intValues[0] = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pushSensorChanges(int i) {
        CarSensorEvent sensorEvent = getSensorEvent(i);
        if (sensorEvent == null) {
            return;
        }
        this.mHandler.sendMessage(this.mHandler.obtainMessage(1, i, 0, sensorEvent));
    }

    private static int[] toIntArray(Collection<Integer> collection) {
        int[] iArr = new int[collection.size()];
        Iterator<Integer> it = collection.iterator();
        int i = 0;
        while (it.hasNext()) {
            iArr[i] = it.next().intValue();
            i++;
        }
        return iArr;
    }

    private void updateSensorListeners() {
        Set<Integer> setKeySet;
        synchronized (this) {
            setKeySet = this.mListenersMultiMap.keySet();
        }
        if (setKeySet.contains(10) && this.mLocationManager.isProviderEnabled("gps")) {
            this.mLocationManager.requestLocationUpdates("gps", 0L, 0.0f, this.mLocationListener);
        } else {
            this.mLocationManager.removeUpdates(this.mLocationListener);
        }
        boolean zContains = setKeySet.contains(17);
        LocationManager locationManager = this.mLocationManager;
        if (zContains) {
            locationManager.addGpsStatusListener(this.mGpsStatusListener);
        } else {
            locationManager.removeGpsStatusListener(this.mGpsStatusListener);
        }
        if (setKeySet.contains(14) || setKeySet.contains(1)) {
            this.mSensorManager.registerListener(this.mSensorListener, this.mAccelerometerSensor, 0);
        } else {
            this.mSensorManager.unregisterListener(this.mSensorListener, this.mAccelerometerSensor);
        }
        boolean zContains2 = setKeySet.contains(1);
        SensorManager sensorManager = this.mSensorManager;
        if (zContains2) {
            sensorManager.registerListener(this.mSensorListener, this.mMagneticFieldSensor, 0);
        } else {
            sensorManager.unregisterListener(this.mSensorListener, this.mMagneticFieldSensor);
        }
        boolean zContains3 = setKeySet.contains(18);
        SensorManager sensorManager2 = this.mSensorManager;
        if (zContains3) {
            sensorManager2.registerListener(this.mSensorListener, this.mGyroscopeSensor, 0);
        } else {
            sensorManager2.unregisterListener(this.mSensorListener, this.mGyroscopeSensor);
        }
    }

    public CarSensorEvent getLatestSensorEvent(int i) {
        return getSensorEvent(i);
    }

    public int[] getSupportedSensors() {
        return this.mSupportedSensors;
    }

    public boolean isSensorSupported(int i) {
        for (int i2 : this.mSupportedSensors) {
            if (i2 == i) {
                return true;
            }
        }
        return false;
    }

    public boolean registerSensorListener(CarSensorManager.OnSensorChangedListener onSensorChangedListener, int i, int i2) {
        boolean z;
        synchronized (this) {
            if (this.mListenersMultiMap.get(Integer.valueOf(i)) == null) {
                this.mListenersMultiMap.put(Integer.valueOf(i), new HashSet());
                z = true;
            } else {
                z = false;
            }
            this.mListenersMultiMap.get(Integer.valueOf(i)).add(onSensorChangedListener);
        }
        pushSensorChanges(i);
        if (z) {
            updateSensorListeners();
        }
        return true;
    }

    public void unregisterSensorListener(CarSensorManager.OnSensorChangedListener onSensorChangedListener) {
        if (onSensorChangedListener == null) {
            return;
        }
        HashSet hashSet = new HashSet();
        synchronized (this) {
            for (Map.Entry<Integer, Set<CarSensorManager.OnSensorChangedListener>> entry : this.mListenersMultiMap.entrySet()) {
                if (entry.getValue().contains(onSensorChangedListener)) {
                    entry.getValue().remove(onSensorChangedListener);
                }
                if (entry.getValue().isEmpty()) {
                    hashSet.add(entry.getKey());
                }
            }
        }
        if (hashSet.isEmpty()) {
            return;
        }
        Iterator it = hashSet.iterator();
        while (it.hasNext()) {
            this.mListenersMultiMap.remove((Integer) it.next());
        }
        updateSensorListeners();
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0026  */
    public void unregisterSensorListener(CarSensorManager.OnSensorChangedListener onSensorChangedListener, int i) {
        boolean z;
        if (onSensorChangedListener == null) {
            return;
        }
        synchronized (this) {
            Set<CarSensorManager.OnSensorChangedListener> set = this.mListenersMultiMap.get(Integer.valueOf(i));
            if (set != null) {
                set.remove(onSensorChangedListener);
                if (set.isEmpty()) {
                    this.mListenersMultiMap.remove(Integer.valueOf(i));
                    z = true;
                } else {
                    z = false;
                }
            } else {
                z = false;
            }
        }
        if (z) {
            updateSensorListeners();
        }
    }
}
