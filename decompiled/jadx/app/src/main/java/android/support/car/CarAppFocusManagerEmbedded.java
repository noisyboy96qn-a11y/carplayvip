package android.support.car;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CarAppFocusManagerEmbedded extends CarAppFocusManager {
    private final android.car.CarAppFocusManager mManager;
    private final Map<CarAppFocusManager.OnAppFocusChangedListener, OnAppFocusChangedListenerProxy> mChangeListeners = new HashMap();
    private final Map<CarAppFocusManager.OnAppFocusOwnershipCallback, OnAppFocusOwnershipCallbackProxy> mOwnershipCallbacks = new HashMap();

    private static class OnAppFocusChangedListenerProxy implements android.car.CarAppFocusManager.OnAppFocusChangedListener {
        private final CarAppFocusManager.OnAppFocusChangedListener mListener;
        private final CarAppFocusManager mManager;

        OnAppFocusChangedListenerProxy(CarAppFocusManager carAppFocusManager, CarAppFocusManager.OnAppFocusChangedListener onAppFocusChangedListener) {
            this.mManager = carAppFocusManager;
            this.mListener = onAppFocusChangedListener;
        }

        @Override // android.car.CarAppFocusManager.OnAppFocusChangedListener
        public void onAppFocusChanged(int i, boolean z) {
            this.mListener.onAppFocusChanged(this.mManager, i, z);
        }
    }

    private static class OnAppFocusOwnershipCallbackProxy implements android.car.CarAppFocusManager.OnAppFocusOwnershipCallback {
        private final CarAppFocusManager.OnAppFocusOwnershipCallback mListener;
        private final CarAppFocusManager mManager;

        OnAppFocusOwnershipCallbackProxy(CarAppFocusManager carAppFocusManager, CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback) {
            this.mListener = onAppFocusOwnershipCallback;
            this.mManager = carAppFocusManager;
        }

        @Override // android.car.CarAppFocusManager.OnAppFocusOwnershipCallback
        public void onAppFocusOwnershipGranted(int i) {
            this.mListener.onAppFocusOwnershipGranted(this.mManager, i);
        }

        @Override // android.car.CarAppFocusManager.OnAppFocusOwnershipCallback
        public void onAppFocusOwnershipLost(int i) {
            this.mListener.onAppFocusOwnershipLost(this.mManager, i);
        }
    }

    CarAppFocusManagerEmbedded(Object obj) {
        this.mManager = (android.car.CarAppFocusManager) obj;
    }

    @Override // android.support.car.CarAppFocusManager
    public void abandonAppFocus(CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback) {
        if (onAppFocusOwnershipCallback == null) {
            throw new IllegalArgumentException("null listener");
        }
        synchronized (this) {
            OnAppFocusOwnershipCallbackProxy onAppFocusOwnershipCallbackProxy = this.mOwnershipCallbacks.get(onAppFocusOwnershipCallback);
            if (onAppFocusOwnershipCallbackProxy == null) {
                return;
            }
            this.mManager.abandonAppFocus(onAppFocusOwnershipCallbackProxy);
        }
    }

    @Override // android.support.car.CarAppFocusManager
    public void abandonAppFocus(CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback, int i) {
        if (onAppFocusOwnershipCallback == null) {
            throw new IllegalArgumentException("null listener");
        }
        synchronized (this) {
            OnAppFocusOwnershipCallbackProxy onAppFocusOwnershipCallbackProxy = this.mOwnershipCallbacks.get(onAppFocusOwnershipCallback);
            if (onAppFocusOwnershipCallbackProxy == null) {
                return;
            }
            this.mManager.abandonAppFocus(onAppFocusOwnershipCallbackProxy, i);
        }
    }

    @Override // android.support.car.CarAppFocusManager
    public void addFocusListener(CarAppFocusManager.OnAppFocusChangedListener onAppFocusChangedListener, int i) throws CarNotConnectedException {
        OnAppFocusChangedListenerProxy onAppFocusChangedListenerProxy;
        if (onAppFocusChangedListener == null) {
            throw new IllegalArgumentException("null listener");
        }
        synchronized (this) {
            onAppFocusChangedListenerProxy = this.mChangeListeners.get(onAppFocusChangedListener);
            if (onAppFocusChangedListenerProxy == null) {
                onAppFocusChangedListenerProxy = new OnAppFocusChangedListenerProxy(this, onAppFocusChangedListener);
                this.mChangeListeners.put(onAppFocusChangedListener, onAppFocusChangedListenerProxy);
            }
        }
        try {
            this.mManager.addFocusListener(onAppFocusChangedListenerProxy, i);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.CarAppFocusManager
    public boolean isOwningFocus(int i, CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback) throws CarNotConnectedException {
        synchronized (this) {
            OnAppFocusOwnershipCallbackProxy onAppFocusOwnershipCallbackProxy = this.mOwnershipCallbacks.get(onAppFocusOwnershipCallback);
            if (onAppFocusOwnershipCallbackProxy == null) {
                return false;
            }
            try {
                return this.mManager.isOwningFocus(onAppFocusOwnershipCallbackProxy, i);
            } catch (android.car.CarNotConnectedException e) {
                throw new CarNotConnectedException(e);
            }
        }
    }

    @Override // android.support.car.CarManagerBase
    public void onCarDisconnected() {
    }

    @Override // android.support.car.CarAppFocusManager
    public void removeFocusListener(CarAppFocusManager.OnAppFocusChangedListener onAppFocusChangedListener) {
        synchronized (this) {
            OnAppFocusChangedListenerProxy onAppFocusChangedListenerProxyRemove = this.mChangeListeners.remove(onAppFocusChangedListener);
            if (onAppFocusChangedListenerProxyRemove == null) {
                return;
            }
            this.mManager.removeFocusListener(onAppFocusChangedListenerProxyRemove);
        }
    }

    @Override // android.support.car.CarAppFocusManager
    public void removeFocusListener(CarAppFocusManager.OnAppFocusChangedListener onAppFocusChangedListener, int i) {
        synchronized (this) {
            OnAppFocusChangedListenerProxy onAppFocusChangedListenerProxy = this.mChangeListeners.get(onAppFocusChangedListener);
            if (onAppFocusChangedListenerProxy == null) {
                return;
            }
            this.mManager.removeFocusListener(onAppFocusChangedListenerProxy, i);
        }
    }

    @Override // android.support.car.CarAppFocusManager
    public int requestAppFocus(int i, CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback) throws IllegalStateException, SecurityException, CarNotConnectedException {
        OnAppFocusOwnershipCallbackProxy onAppFocusOwnershipCallbackProxy;
        if (onAppFocusOwnershipCallback == null) {
            throw new IllegalArgumentException("null listener");
        }
        synchronized (this) {
            onAppFocusOwnershipCallbackProxy = this.mOwnershipCallbacks.get(onAppFocusOwnershipCallback);
            if (onAppFocusOwnershipCallbackProxy == null) {
                onAppFocusOwnershipCallbackProxy = new OnAppFocusOwnershipCallbackProxy(this, onAppFocusOwnershipCallback);
                this.mOwnershipCallbacks.put(onAppFocusOwnershipCallback, onAppFocusOwnershipCallbackProxy);
            }
        }
        try {
            return this.mManager.requestAppFocus(i, onAppFocusOwnershipCallbackProxy);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }
}
