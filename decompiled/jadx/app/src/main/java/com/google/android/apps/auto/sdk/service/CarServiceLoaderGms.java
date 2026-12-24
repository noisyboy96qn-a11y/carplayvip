package com.google.android.apps.auto.sdk.service;

import android.content.Context;
import android.media.AudioManager;
import android.os.Handler;
import android.support.car.Car;
import android.support.car.CarNotConnectedException;
import android.support.car.CarServiceLoader;
import android.util.Log;
import com.google.android.apps.auto.sdk.service.a.e;
import com.google.android.apps.auto.sdk.service.a.f;
import com.google.android.gms.car.CarApi;
import com.google.android.gms.car.CarApiConnection;
import com.google.android.gms.car.CarAudioManager;
import com.google.android.gms.car.CarInfoManager;
import com.google.android.gms.car.CarMessageManager;
import com.google.android.gms.car.CarNavigationStatusManager;
import com.google.android.gms.car.CarNotSupportedException;
import com.google.android.gms.car.CarSensorManager;
import com.google.android.gms.car.g;

/* JADX INFO: loaded from: classes.dex */
public class CarServiceLoaderGms extends CarServiceLoader {
    private static final String TAG = "CAR.SVC.LOADER.GMS";
    final a mApiConnectionCallback;
    private final com.google.android.gms.car.a mApiFactory;
    private CarApi mCarApi;
    final b mCarApiCallback;
    private CarApiConnection mCarApiConnection;
    private final com.google.android.apps.auto.sdk.service.a mUtil;

    final class a implements CarApiConnection.ApiConnectionCallback {
        private a() {
        }

        /* synthetic */ a(CarServiceLoaderGms carServiceLoaderGms, byte b) {
            this();
        }

        private final void a() {
            synchronized (CarServiceLoaderGms.this) {
                CarServiceLoaderGms.this.tearDownCarApi();
            }
            CarServiceLoaderGms.this.getConnectionCallback().onDisconnected();
        }

        @Override // com.google.android.gms.car.CarApiConnection.ApiConnectionCallback
        public final void onConnected() {
            synchronized (CarServiceLoaderGms.this) {
                if (CarServiceLoaderGms.this.mCarApiConnection != null) {
                    CarServiceLoaderGms.this.tearDownCarApi();
                    CarServiceLoaderGms carServiceLoaderGms = CarServiceLoaderGms.this;
                    carServiceLoaderGms.mCarApi = carServiceLoaderGms.mCarApiConnection.getCarApi();
                    if (!CarServiceLoaderGms.this.mCarApi.isConnectedToCar()) {
                        CarServiceLoaderGms.this.getConnectionCallback().onDisconnected();
                    }
                    CarServiceLoaderGms.this.mCarApi.registerCarConnectionListener(CarServiceLoaderGms.this.mCarApiCallback);
                }
            }
        }

        @Override // com.google.android.gms.car.CarApiConnection.ApiConnectionCallback
        public final void onConnectionFailed() {
            a();
        }

        @Override // com.google.android.gms.car.CarApiConnection.ApiConnectionCallback
        public final void onConnectionSuspended() {
            a();
        }
    }

    final class b implements CarApi.CarConnectionCallback {
        private b() {
        }

        /* synthetic */ b(CarServiceLoaderGms carServiceLoaderGms, byte b) {
            this();
        }

        @Override // com.google.android.gms.car.CarApi.CarConnectionCallback
        public final void onConnected(int i) {
            CarServiceLoaderGms.this.getConnectionCallback().onConnected();
        }

        @Override // com.google.android.gms.car.CarApi.CarConnectionCallback
        public final void onDisconnected() {
            CarServiceLoaderGms.this.getConnectionCallback().onDisconnected();
        }
    }

    public CarServiceLoaderGms(Context context, CarServiceLoader.CarConnectionCallbackProxy carConnectionCallbackProxy, Handler handler) {
        super(context, carConnectionCallbackProxy, handler);
        byte b2 = 0;
        this.mApiConnectionCallback = new a(this, b2);
        this.mApiFactory = new com.google.android.gms.car.a();
        this.mCarApiCallback = new b(this, b2);
        this.mUtil = new com.google.android.apps.auto.sdk.service.a();
        try {
            g.a(context);
        } catch (Exception e) {
            throw new IllegalArgumentException("A valid Android Auto package must be installed", e);
        }
    }

    private void createApiConnectionInstance() {
        synchronized (this) {
            tearDownCarApiConnection();
            try {
                this.mCarApiConnection = this.mApiFactory.a(getContext(), this.mApiConnectionCallback, getEventHandler().getLooper());
            } catch (Exception e) {
                throw new RuntimeException(e);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0095 A[Catch: all -> 0x009e, CarNotConnectedException -> 0x00a0, CarNotSupportedException -> 0x00a9, TRY_LEAVE, TryCatch #3 {CarNotConnectedException -> 0x00a0, CarNotSupportedException -> 0x00a9, blocks: (B:3:0x0001, B:4:0x0005, B:24:0x0095, B:6:0x000a, B:8:0x0012, B:9:0x0021, B:11:0x0029, B:12:0x0043, B:14:0x004b, B:15:0x0059, B:17:0x0061, B:18:0x006f, B:20:0x0077, B:21:0x007f, B:23:0x0087), top: B:36:0x0001, outer: #2 }] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private Object getCarManagerInternal(String str) throws CarNotConnectedException {
        Object aVar;
        synchronized (this) {
            try {
                switch (str.hashCode()) {
                    case -1853877803:
                        if (!str.equals("car_navigation_service")) {
                            aVar = this.mUtil.a(this.mCarApi, str);
                        } else {
                            aVar = new com.google.android.apps.auto.sdk.service.a.b.a((CarNavigationStatusManager) this.mCarApi.getCarManager(str));
                        }
                        break;
                    case -1527548130:
                        if (!str.equals(CarVendorExtensionManagerLoader.VENDOR_EXTENSION_LOADER_SERVICE)) {
                            aVar = this.mUtil.a(this.mCarApi, str);
                        } else {
                            aVar = new CarVendorExtensionManagerLoader(this.mCarApi);
                        }
                        break;
                    case -905948230:
                        if (!str.equals(Car.SENSOR_SERVICE)) {
                            aVar = this.mUtil.a(this.mCarApi, str);
                        } else {
                            aVar = new f((CarSensorManager) this.mCarApi.getCarManager(str));
                        }
                        break;
                    case 3237038:
                        if (!str.equals(Car.INFO_SERVICE)) {
                            aVar = this.mUtil.a(this.mCarApi, str);
                        } else {
                            aVar = new e((CarInfoManager) this.mCarApi.getCarManager(str));
                        }
                        break;
                    case 93166550:
                        if (!str.equals(Car.AUDIO_SERVICE)) {
                            aVar = this.mUtil.a(this.mCarApi, str);
                        } else {
                            aVar = new com.google.android.apps.auto.sdk.service.a.a.a((AudioManager) getContext().getSystemService(Car.AUDIO_SERVICE), (CarAudioManager) this.mCarApi.getCarManager(str));
                        }
                        break;
                    case 1830376762:
                        if (!str.equals(Car.APP_FOCUS_SERVICE)) {
                            aVar = this.mUtil.a(this.mCarApi, str);
                        } else {
                            aVar = new com.google.android.apps.auto.sdk.service.a.a((CarMessageManager) this.mCarApi.getCarManager(str));
                        }
                        break;
                    default:
                        aVar = this.mUtil.a(this.mCarApi, str);
                        break;
                }
            } catch (com.google.android.gms.car.CarNotConnectedException e) {
                throw new CarNotConnectedException(e);
            } catch (CarNotSupportedException unused) {
                aVar = null;
            }
        }
        return aVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tearDownCarApi() {
        b bVar;
        synchronized (this) {
            CarApi carApi = this.mCarApi;
            if (carApi != null && (bVar = this.mCarApiCallback) != null) {
                try {
                    carApi.unregisterCarConnectionListener(bVar);
                } catch (IllegalArgumentException | IllegalStateException e) {
                    Log.e(TAG, "Error unregistering a listener", e);
                }
            }
            this.mCarApi = null;
        }
    }

    private void tearDownCarApiConnection() {
        synchronized (this) {
            CarApiConnection carApiConnection = this.mCarApiConnection;
            if (carApiConnection != null) {
                carApiConnection.disconnect();
            }
            this.mCarApiConnection = null;
        }
    }

    @Override // android.support.car.CarServiceLoader
    public void connect() {
        synchronized (this) {
            if (!isConnected()) {
                createApiConnectionInstance();
                this.mCarApiConnection.connect();
            }
        }
    }

    @Override // android.support.car.CarServiceLoader
    public void disconnect() {
        synchronized (this) {
            tearDownCarApi();
            tearDownCarApiConnection();
        }
    }

    @Override // android.support.car.CarServiceLoader
    public int getCarConnectionType() throws CarNotConnectedException {
        int i;
        synchronized (this) {
            if (!isConnected()) {
                throw new CarNotConnectedException();
            }
            try {
                int carConnectionType = this.mCarApi.getCarConnectionType();
                if (carConnectionType != 0) {
                    i = 1;
                    if (carConnectionType != 1) {
                        i = 2;
                        if (carConnectionType != 2) {
                            i = 3;
                            if (carConnectionType != 3) {
                                i = 4;
                                if (carConnectionType != 4) {
                                    i = -1;
                                }
                            }
                        }
                    }
                } else {
                    i = 0;
                }
            } catch (com.google.android.gms.car.CarNotConnectedException e) {
                throw new CarNotConnectedException(e);
            }
        }
        return i;
    }

    @Override // android.support.car.CarServiceLoader
    public Object getCarManager(String str) throws CarNotConnectedException {
        Object carManagerInternal;
        synchronized (this) {
            if (!isConnected()) {
                throw new CarNotConnectedException();
            }
            try {
                carManagerInternal = getCarManagerInternal(str);
            } catch (CarNotConnectedException e) {
                throw new CarNotConnectedException(e);
            }
        }
        return carManagerInternal;
    }

    boolean isApiNull() {
        boolean z;
        synchronized (this) {
            z = this.mCarApi == null;
        }
        return z;
    }

    @Override // android.support.car.CarServiceLoader
    public boolean isConnected() {
        boolean z;
        synchronized (this) {
            CarApi carApi = this.mCarApi;
            z = carApi != null && carApi.isConnectedToCar();
        }
        return z;
    }
}
