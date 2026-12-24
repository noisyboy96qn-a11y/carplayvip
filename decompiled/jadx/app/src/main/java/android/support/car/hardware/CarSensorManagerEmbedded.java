package android.support.car.hardware;

import android.content.Context;
import android.support.car.CarNotConnectedException;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class CarSensorManagerEmbedded extends CarSensorManager {
    private static final String TAG = "CarSensorsProxy";
    private final CarSensorsProxy mCarSensorsProxy;
    private final LinkedList<OnSensorChangedListenerProxy> mListeners = new LinkedList<>();
    private final android.car.hardware.CarSensorManager mManager;

    private static class OnSensorChangedListenerProxy implements android.car.hardware.CarSensorManager.OnSensorChangedListener {
        public final CarSensorManager.OnSensorChangedListener listener;
        public final CarSensorManager manager;
        public final Set<Integer> sensors;

        OnSensorChangedListenerProxy(CarSensorManager.OnSensorChangedListener onSensorChangedListener, int i, CarSensorManager carSensorManager) {
            HashSet hashSet = new HashSet();
            this.sensors = hashSet;
            this.listener = onSensorChangedListener;
            hashSet.add(Integer.valueOf(i));
            this.manager = carSensorManager;
        }

        @Override // android.car.hardware.CarSensorManager.OnSensorChangedListener
        public void onSensorChanged(android.car.hardware.CarSensorEvent carSensorEvent) {
            this.listener.onSensorChanged(this.manager, CarSensorManagerEmbedded.convert(carSensorEvent));
        }
    }

    public CarSensorManagerEmbedded(Object obj, Context context) {
        this.mManager = (android.car.hardware.CarSensorManager) obj;
        this.mCarSensorsProxy = new CarSensorsProxy(this, context);
    }

    private static CarSensorConfig convert(android.car.hardware.CarSensorConfig carSensorConfig) {
        if (carSensorConfig == null) {
            return null;
        }
        return new CarSensorConfig(carSensorConfig.getType(), carSensorConfig.getBundle());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static CarSensorEvent convert(android.car.hardware.CarSensorEvent carSensorEvent) {
        if (carSensorEvent == null) {
            return null;
        }
        return new CarSensorEvent(carSensorEvent.sensorType, carSensorEvent.timestamp, carSensorEvent.floatValues, carSensorEvent.intValues, carSensorEvent.longValues);
    }

    private OnSensorChangedListenerProxy findListenerLocked(CarSensorManager.OnSensorChangedListener onSensorChangedListener) {
        for (OnSensorChangedListenerProxy onSensorChangedListenerProxy : this.mListeners) {
            if (onSensorChangedListenerProxy.listener == onSensorChangedListener) {
                return onSensorChangedListenerProxy;
            }
        }
        return null;
    }

    private boolean isSensorProxied(int i) throws CarNotConnectedException {
        try {
            return !this.mManager.isSensorSupported(i) && this.mCarSensorsProxy.isSensorSupported(i);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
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

    @Override // android.support.car.hardware.CarSensorManager
    public boolean addListener(CarSensorManager.OnSensorChangedListener onSensorChangedListener, int i, int i2) throws CarNotConnectedException, IllegalArgumentException {
        OnSensorChangedListenerProxy onSensorChangedListenerProxyFindListenerLocked;
        if (isSensorProxied(i)) {
            return this.mCarSensorsProxy.registerSensorListener(onSensorChangedListener, i, i2);
        }
        synchronized (this) {
            try {
                onSensorChangedListenerProxyFindListenerLocked = findListenerLocked(onSensorChangedListener);
                if (onSensorChangedListenerProxyFindListenerLocked == null) {
                    onSensorChangedListenerProxyFindListenerLocked = new OnSensorChangedListenerProxy(onSensorChangedListener, i, this);
                    this.mListeners.add(onSensorChangedListenerProxyFindListenerLocked);
                } else {
                    onSensorChangedListenerProxyFindListenerLocked.sensors.add(Integer.valueOf(i));
                }
            } catch (Throwable th) {
                throw th;
            }
        }
        try {
            return this.mManager.registerListener(onSensorChangedListenerProxyFindListenerLocked, i, i2);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.hardware.CarSensorManager
    public CarSensorEvent getLatestSensorEvent(int i) throws CarNotConnectedException {
        if (isSensorProxied(i)) {
            return this.mCarSensorsProxy.getLatestSensorEvent(i);
        }
        try {
            return convert(this.mManager.getLatestSensorEvent(i));
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.hardware.CarSensorManager
    public CarSensorConfig getSensorConfig(int i) throws CarNotConnectedException {
        try {
            return convert(this.mManager.getSensorConfig(i));
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.hardware.CarSensorManager
    public int[] getSupportedSensors() throws CarNotConnectedException {
        try {
            HashSet hashSet = new HashSet();
            for (int i : this.mManager.getSupportedSensors()) {
                hashSet.add(Integer.valueOf(i));
            }
            for (int i2 : this.mCarSensorsProxy.getSupportedSensors()) {
                hashSet.add(Integer.valueOf(i2));
            }
            return toIntArray(hashSet);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.hardware.CarSensorManager
    public boolean isSensorSupported(int i) throws CarNotConnectedException {
        try {
            return this.mManager.isSensorSupported(i) || this.mCarSensorsProxy.isSensorSupported(i);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.CarManagerBase
    public void onCarDisconnected() {
    }

    @Override // android.support.car.hardware.CarSensorManager
    public void removeListener(CarSensorManager.OnSensorChangedListener onSensorChangedListener) {
        this.mCarSensorsProxy.unregisterSensorListener(onSensorChangedListener);
        synchronized (this) {
            OnSensorChangedListenerProxy onSensorChangedListenerProxyFindListenerLocked = findListenerLocked(onSensorChangedListener);
            if (onSensorChangedListenerProxyFindListenerLocked == null) {
                return;
            }
            this.mListeners.remove(onSensorChangedListenerProxyFindListenerLocked);
            this.mManager.unregisterListener(onSensorChangedListenerProxyFindListenerLocked);
        }
    }

    @Override // android.support.car.hardware.CarSensorManager
    public void removeListener(CarSensorManager.OnSensorChangedListener onSensorChangedListener, int i) {
        this.mCarSensorsProxy.unregisterSensorListener(onSensorChangedListener, i);
        synchronized (this) {
            OnSensorChangedListenerProxy onSensorChangedListenerProxyFindListenerLocked = findListenerLocked(onSensorChangedListener);
            if (onSensorChangedListenerProxyFindListenerLocked == null) {
                return;
            }
            onSensorChangedListenerProxyFindListenerLocked.sensors.remove(Integer.valueOf(i));
            if (onSensorChangedListenerProxyFindListenerLocked.sensors.isEmpty()) {
                this.mListeners.remove(onSensorChangedListenerProxyFindListenerLocked);
            }
            this.mManager.unregisterListener(onSensorChangedListenerProxyFindListenerLocked, i);
        }
    }
}
