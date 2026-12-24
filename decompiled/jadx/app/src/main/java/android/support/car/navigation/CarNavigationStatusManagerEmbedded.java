package android.support.car.navigation;

import android.graphics.Bitmap;
import android.os.Bundle;
import android.support.car.CarNotConnectedException;

/* JADX INFO: loaded from: classes.dex */
public class CarNavigationStatusManagerEmbedded extends CarNavigationStatusManager {
    private final android.car.navigation.CarNavigationStatusManager mManager;

    public CarNavigationStatusManagerEmbedded(Object obj) {
        this.mManager = (android.car.navigation.CarNavigationStatusManager) obj;
    }

    private static CarNavigationInstrumentCluster convert(android.car.navigation.CarNavigationInstrumentCluster carNavigationInstrumentCluster) {
        if (carNavigationInstrumentCluster == null) {
            return null;
        }
        return new CarNavigationInstrumentCluster(carNavigationInstrumentCluster.getMinIntervalMillis(), carNavigationInstrumentCluster.getType(), carNavigationInstrumentCluster.getImageWidth(), carNavigationInstrumentCluster.getImageHeight(), carNavigationInstrumentCluster.getImageColorDepthBits(), carNavigationInstrumentCluster.getExtra());
    }

    @Override // android.support.car.navigation.CarNavigationStatusManager
    public void addListener(CarNavigationStatusManager.CarNavigationCallback carNavigationCallback) throws CarNotConnectedException {
        try {
            carNavigationCallback.onInstrumentClusterStarted(this, convert(this.mManager.getInstrumentClusterInfo()));
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.CarManagerBase
    public void onCarDisconnected() {
    }

    @Override // android.support.car.navigation.CarNavigationStatusManager
    public void removeListener() {
    }

    @Override // android.support.car.navigation.CarNavigationStatusManager
    public void sendEvent(int i, Bundle bundle) throws CarNotConnectedException {
        try {
            this.mManager.sendEvent(i, bundle);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.navigation.CarNavigationStatusManager
    public void sendNavigationStatus(int i) throws CarNotConnectedException {
        try {
            this.mManager.sendNavigationStatus(i);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.navigation.CarNavigationStatusManager
    public void sendNavigationTurnDistanceEvent(int i, int i2, int i3, int i4) throws CarNotConnectedException {
        try {
            this.mManager.sendNavigationTurnDistanceEvent(i, i2, i3, i4);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.navigation.CarNavigationStatusManager
    public void sendNavigationTurnEvent(int i, CharSequence charSequence, int i2, int i3, int i4) throws CarNotConnectedException {
        sendNavigationTurnEvent(i, charSequence, i2, i3, null, i4);
    }

    @Override // android.support.car.navigation.CarNavigationStatusManager
    public void sendNavigationTurnEvent(int i, CharSequence charSequence, int i2, int i3, Bitmap bitmap, int i4) throws CarNotConnectedException {
        try {
            this.mManager.sendNavigationTurnEvent(i, charSequence, i2, i3, bitmap, i4);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }
}
