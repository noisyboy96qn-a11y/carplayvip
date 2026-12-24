package android.support.car;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.support.car.content.pm.CarPackageManager;
import android.support.car.hardware.CarSensorManager;
import android.support.car.media.CarAudioManager;
import android.support.car.navigation.CarNavigationStatusManager;
import android.util.Log;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.reflect.InvocationTargetException;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class Car {
    public static final String APP_FOCUS_SERVICE = "app_focus";
    public static final String AUDIO_SERVICE = "audio";
    public static final String CAR_NAVIGATION_SERVICE = "car_navigation_service";
    private static final Map<Class, String> CLASS_TO_SERVICE_NAME;
    private static final Set<Integer> CONNECTION_TYPES;
    public static final int CONNECTION_TYPE_ADB_EMULATOR = 4;
    public static final int CONNECTION_TYPE_EMBEDDED = 5;
    public static final int CONNECTION_TYPE_EMULATOR = 0;
    public static final int CONNECTION_TYPE_ON_DEVICE_EMULATOR = 3;
    public static final int CONNECTION_TYPE_UNKNOWN = -1;
    public static final int CONNECTION_TYPE_USB = 1;
    public static final int CONNECTION_TYPE_WIFI = 2;
    private static final String FEATURE_AUTOMOTIVE = "android.hardware.type.automotive";
    public static final String INFO_SERVICE = "info";
    public static final String NAVIGATION_STATUS_SERVICE = "car_navigation_service";
    public static final String PACKAGE_SERVICE = "package";
    public static final String PERMISSION_CAR_CONTROL_AUDIO_VOLUME = "android.car.permission.CAR_CONTROL_AUDIO_VOLUME";
    public static final String PERMISSION_CAR_NAVIGATION_MANAGER = "android.car.permission.PERMISSION_CAR_NAVIGATION_MANAGER";
    public static final String PERMISSION_FUEL = "android.car.permission.CAR_FUEL";
    public static final String PERMISSION_MILEAGE = "android.car.permission.CAR_MILEAGE";
    public static final String PERMISSION_SPEED = "android.car.permission.CAR_SPEED";
    public static final String PERMISSION_VEHICLE_DYNAMICS_STATE = "android.car.permission.VEHICLE_DYNAMICS_STATE";
    public static final String PERMISSION_VENDOR_EXTENSION = "android.car.permission.CAR_VENDOR_EXTENSION";
    private static final String PROJECTED_CAR_SERVICE_LOADER = "com.google.android.apps.auto.sdk.service.CarServiceLoaderGms";
    public static final String SENSOR_SERVICE = "sensor";
    private static final int STATE_CONNECTED = 2;
    private static final int STATE_CONNECTING = 1;
    private static final int STATE_DISCONNECTED = 0;
    private static final String TAG = "CAR.SUPPORT.LIB.CAR";
    private final CarConnectionCallback mCarConnectionCallback;
    private final CarServiceLoader.CarConnectionCallbackProxy mCarConnectionCallbackProxy;
    private final Object mCarManagerLock;
    private final CarServiceLoader mCarServiceLoader;
    private int mConnectionState;
    private final Context mContext;
    private final Handler mEventHandler;
    private final HashMap<String, CarManagerBase> mServiceMap;

    @Retention(RetentionPolicy.SOURCE)
    public @interface ConnectionType {
    }

    static {
        HashMap map = new HashMap();
        map.put(CarSensorManager.class, SENSOR_SERVICE);
        map.put(CarInfoManager.class, INFO_SERVICE);
        map.put(CarAppFocusManager.class, APP_FOCUS_SERVICE);
        map.put(CarPackageManager.class, PACKAGE_SERVICE);
        map.put(CarAudioManager.class, AUDIO_SERVICE);
        map.put(CarNavigationStatusManager.class, "car_navigation_service");
        CLASS_TO_SERVICE_NAME = Collections.unmodifiableMap(map);
        HashSet hashSet = new HashSet();
        CONNECTION_TYPES = hashSet;
        hashSet.add(4);
        hashSet.add(1);
        hashSet.add(2);
        hashSet.add(3);
        hashSet.add(4);
        hashSet.add(5);
    }

    private Car(Context context, CarConnectionCallback carConnectionCallback, Handler handler) {
        CarServiceLoader.CarConnectionCallbackProxy carConnectionCallbackProxy = new CarServiceLoader.CarConnectionCallbackProxy() { // from class: android.support.car.Car.1
            @Override // android.support.car.CarServiceLoader.CarConnectionCallbackProxy
            public void onConnected() {
                synchronized (Car.this) {
                    Car.this.mConnectionState = 2;
                }
                Car.this.mCarConnectionCallback.onConnected(Car.this);
            }

            @Override // android.support.car.CarServiceLoader.CarConnectionCallbackProxy
            public void onDisconnected() {
                synchronized (Car.this) {
                    if (Car.this.mConnectionState == 0) {
                        return;
                    }
                    Car.this.tearDownCarManagers();
                    Car.this.mConnectionState = 0;
                    Car.this.mCarConnectionCallback.onDisconnected(Car.this);
                }
            }
        };
        this.mCarConnectionCallbackProxy = carConnectionCallbackProxy;
        this.mCarManagerLock = new Object();
        this.mServiceMap = new HashMap<>();
        this.mContext = context;
        this.mCarConnectionCallback = carConnectionCallback;
        handler = handler == null ? new Handler(Looper.getMainLooper()) : handler;
        this.mEventHandler = handler;
        if (context.getPackageManager().hasSystemFeature(FEATURE_AUTOMOTIVE)) {
            this.mCarServiceLoader = new CarServiceLoaderEmbedded(context, carConnectionCallbackProxy, handler);
        } else {
            this.mCarServiceLoader = loadCarServiceLoader(PROJECTED_CAR_SERVICE_LOADER, context, carConnectionCallbackProxy, handler);
        }
    }

    public Car(CarServiceLoader carServiceLoader) throws CarNotConnectedException {
        this.mCarConnectionCallbackProxy = new CarServiceLoader.CarConnectionCallbackProxy() { // from class: android.support.car.Car.1
            @Override // android.support.car.CarServiceLoader.CarConnectionCallbackProxy
            public void onConnected() {
                synchronized (Car.this) {
                    Car.this.mConnectionState = 2;
                }
                Car.this.mCarConnectionCallback.onConnected(Car.this);
            }

            @Override // android.support.car.CarServiceLoader.CarConnectionCallbackProxy
            public void onDisconnected() {
                synchronized (Car.this) {
                    if (Car.this.mConnectionState == 0) {
                        return;
                    }
                    Car.this.tearDownCarManagers();
                    Car.this.mConnectionState = 0;
                    Car.this.mCarConnectionCallback.onDisconnected(Car.this);
                }
            }
        };
        this.mCarManagerLock = new Object();
        this.mServiceMap = new HashMap<>();
        if (!carServiceLoader.isConnected()) {
            throw new CarNotConnectedException();
        }
        this.mCarServiceLoader = carServiceLoader;
        this.mEventHandler = carServiceLoader.getEventHandler();
        this.mContext = carServiceLoader.getContext();
        this.mConnectionState = 2;
        this.mCarConnectionCallback = null;
    }

    public static Car createCar(Context context, CarConnectionCallback carConnectionCallback) {
        return createCar(context, carConnectionCallback, null);
    }

    public static Car createCar(Context context, CarConnectionCallback carConnectionCallback, Handler handler) {
        try {
            return new Car(context, carConnectionCallback, handler);
        } catch (IllegalArgumentException e) {
            Log.w(TAG, "Car failed to be created", e);
            return null;
        }
    }

    private CarServiceLoader loadCarServiceLoader(String str, Context context, CarServiceLoader.CarConnectionCallbackProxy carConnectionCallbackProxy, Handler handler) throws IllegalArgumentException {
        try {
            Class<? extends U> clsAsSubclass = Class.forName(str).asSubclass(CarServiceLoader.class);
            try {
                try {
                    return (CarServiceLoader) clsAsSubclass.getDeclaredConstructor(Context.class, CarServiceLoader.CarConnectionCallbackProxy.class, Handler.class).newInstance(context, carConnectionCallbackProxy, handler);
                } catch (IllegalAccessException | IllegalArgumentException | InstantiationException | InvocationTargetException e) {
                    throw new IllegalArgumentException("Cannot construct CarServiceLoader, constructor failed for " + clsAsSubclass.getName(), e);
                }
            } catch (NoSuchMethodException e2) {
                throw new IllegalArgumentException("Cannot construct CarServiceLoader, no constructor: " + str, e2);
            }
        } catch (ClassNotFoundException e3) {
            throw new IllegalArgumentException("Cannot find CarServiceLoader implementation:" + str, e3);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tearDownCarManagers() {
        synchronized (this.mCarManagerLock) {
            Iterator<CarManagerBase> it = this.mServiceMap.values().iterator();
            while (it.hasNext()) {
                it.next().onCarDisconnected();
            }
            this.mServiceMap.clear();
        }
    }

    public void connect() throws IllegalStateException {
        synchronized (this) {
            if (this.mConnectionState != 0) {
                throw new IllegalStateException("already connected or connecting");
            }
            this.mConnectionState = 1;
            this.mCarServiceLoader.connect();
        }
    }

    public void disconnect() {
        synchronized (this) {
            tearDownCarManagers();
            this.mConnectionState = 0;
            this.mCarServiceLoader.disconnect();
        }
    }

    public int getCarConnectionType() throws CarNotConnectedException {
        int carConnectionType = this.mCarServiceLoader.getCarConnectionType();
        if (CONNECTION_TYPES.contains(Integer.valueOf(carConnectionType))) {
            return carConnectionType;
        }
        return -1;
    }

    public <T> T getCarManager(Class<T> cls) throws CarNotConnectedException {
        String str = CLASS_TO_SERVICE_NAME.get(cls);
        if (str == null) {
            return null;
        }
        return (T) getCarManager(str);
    }

    public Object getCarManager(String str) throws CarNotConnectedException {
        Object carManager;
        synchronized (this.mCarManagerLock) {
            carManager = this.mServiceMap.get(str);
            if (carManager == null) {
                carManager = this.mCarServiceLoader.getCarManager(str);
            }
            if (carManager != null && (carManager instanceof CarManagerBase)) {
                this.mServiceMap.put(str, (CarManagerBase) carManager);
            }
        }
        return carManager;
    }

    public boolean isConnected() {
        boolean z;
        synchronized (this) {
            z = this.mConnectionState == 2;
        }
        return z;
    }

    public boolean isConnecting() {
        boolean z;
        synchronized (this) {
            z = true;
            if (this.mConnectionState != 1) {
                z = false;
            }
        }
        return z;
    }
}
