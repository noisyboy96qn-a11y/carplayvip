package android.support.car;

import android.content.ComponentName;
import android.content.Context;
import android.content.ServiceConnection;
import android.os.Handler;
import android.os.IBinder;
import android.support.car.content.pm.CarPackageManagerEmbedded;
import android.support.car.hardware.CarSensorManagerEmbedded;
import android.support.car.media.CarAudioManagerEmbedded;
import android.support.car.navigation.CarNavigationStatusManagerEmbedded;

/* JADX INFO: loaded from: classes.dex */
public class CarServiceLoaderEmbedded extends CarServiceLoader {
    private final android.car.Car mEmbeddedCar;
    private final ServiceConnection mServiceConnection;

    CarServiceLoaderEmbedded(Context context, CarServiceLoader.CarConnectionCallbackProxy carConnectionCallbackProxy, Handler handler) {
        super(context, carConnectionCallbackProxy, handler);
        ServiceConnection serviceConnection = new ServiceConnection() { // from class: android.support.car.CarServiceLoaderEmbedded.1
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                CarServiceLoaderEmbedded.this.getConnectionCallback().onConnected();
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                CarServiceLoaderEmbedded.this.getConnectionCallback().onDisconnected();
            }
        };
        this.mServiceConnection = serviceConnection;
        this.mEmbeddedCar = android.car.Car.createCar(context, serviceConnection, handler);
    }

    @Override // android.support.car.CarServiceLoader
    public void connect() throws IllegalStateException {
        this.mEmbeddedCar.connect();
    }

    @Override // android.support.car.CarServiceLoader
    public void disconnect() {
        this.mEmbeddedCar.disconnect();
    }

    @Override // android.support.car.CarServiceLoader
    public int getCarConnectionType() throws CarNotConnectedException {
        return this.mEmbeddedCar.getCarConnectionType();
    }

    @Override // android.support.car.CarServiceLoader
    public Object getCarManager(String str) throws CarNotConnectedException {
        try {
            Object carManager = this.mEmbeddedCar.getCarManager(str);
            if (carManager == null) {
                return null;
            }
            str.hashCode();
            switch (str) {
                case "car_navigation_service":
                    return new CarNavigationStatusManagerEmbedded(carManager);
                case "sensor":
                    return new CarSensorManagerEmbedded(carManager, getContext());
                case "package":
                    return new CarPackageManagerEmbedded(carManager);
                case "info":
                    return new CarInfoManagerEmbedded(carManager);
                case "audio":
                    return new CarAudioManagerEmbedded(carManager);
                case "app_focus":
                    return new CarAppFocusManagerEmbedded(carManager);
                default:
                    return carManager;
            }
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.CarServiceLoader
    public boolean isConnected() {
        return this.mEmbeddedCar.isConnected();
    }
}
