package com.google.android.apps.auto.sdk.service.a;

import android.support.car.CarAppFocusManager;
import android.util.Log;
import com.google.android.gms.car.CarMessageManager;
import com.google.android.gms.car.CarNotConnectedException;

/* JADX INFO: loaded from: classes.dex */
public final class a extends CarAppFocusManager {
    private CarMessageManager a;
    private b b;

    public a(CarMessageManager carMessageManager) {
        this.a = carMessageManager;
        b bVar = new b(this);
        this.b = bVar;
        this.a.registerMessageListener(bVar);
    }

    protected static int a(int i) {
        if (i == 0) {
            return 2;
        }
        if (i == 1) {
            return 1;
        }
        StringBuilder sb = new StringBuilder(28);
        sb.append("Unknown category ");
        sb.append(i);
        Log.d("CarAppFocusManagerGms", sb.toString());
        throw new IllegalArgumentException("invalid category type");
    }

    private final void a(int i, boolean z) throws CarNotConnectedException {
        CarMessageManager carMessageManager = this.a;
        int i2 = 1;
        if (i != 0 && i != 1) {
            StringBuilder sb = new StringBuilder(27);
            sb.append("Unknown appType ");
            sb.append(i);
            Log.d("CarAppFocusManagerGms", sb.toString());
            throw new IllegalArgumentException("invalid category");
        }
        if (i != 0) {
            if (i != 1) {
                StringBuilder sb2 = new StringBuilder(28);
                sb2.append("Unknown category ");
                sb2.append(i);
                Log.d("CarAppFocusManagerGms", sb2.toString());
                throw new IllegalArgumentException("invalid category");
            }
            if (!z) {
                i2 = 0;
            }
        } else if (!z) {
            i2 = 2;
        }
        carMessageManager.sendIntegerMessage(i, 0, i2);
    }

    private static int b(int i) {
        if (i == 1) {
            return 1;
        }
        if (i == 2) {
            return 0;
        }
        StringBuilder sb = new StringBuilder(27);
        sb.append("Unknown appType ");
        sb.append(i);
        Log.d("CarAppFocusManagerGms", sb.toString());
        throw new IllegalArgumentException("invalid app type");
    }

    @Override // android.support.car.CarAppFocusManager
    public final void abandonAppFocus(CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback) {
        String str;
        String str2;
        synchronized (this.b) {
            for (Integer num : this.b.a(onAppFocusOwnershipCallback)) {
                try {
                    a(num.intValue(), false);
                    this.a.releaseCategory(num.intValue());
                } catch (CarNotConnectedException e) {
                    e = e;
                    str = "CarAppFocusManagerGms";
                    str2 = "Abandoned app focus but car is not connected";
                    Log.d(str, str2, e);
                } catch (IllegalStateException e2) {
                    e = e2;
                    str = "CarAppFocusManagerGms";
                    str2 = "Abandoned app focus but caller isn't the owner.  Ignoring.";
                    Log.d(str, str2, e);
                }
            }
        }
    }

    @Override // android.support.car.CarAppFocusManager
    public final void abandonAppFocus(CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback, int i) {
        String str;
        String str2;
        int iB = b(i);
        synchronized (this.b) {
            if (this.b.a(iB) == onAppFocusOwnershipCallback) {
                this.b.b(iB, onAppFocusOwnershipCallback);
                try {
                    a(iB, false);
                    this.a.releaseCategory(iB);
                } catch (CarNotConnectedException e) {
                    e = e;
                    str = "CarAppFocusManagerGms";
                    str2 = "Abandoned app focus but car is not connected";
                    Log.d(str, str2, e);
                } catch (IllegalStateException e2) {
                    e = e2;
                    str = "CarAppFocusManagerGms";
                    str2 = "Abandoned app focus but caller isn't the owner.  Ignoring.";
                    Log.d(str, str2, e);
                }
            }
        }
    }

    @Override // android.support.car.CarAppFocusManager
    public final void addFocusListener(CarAppFocusManager.OnAppFocusChangedListener onAppFocusChangedListener, int i) throws android.support.car.CarNotConnectedException {
        this.b.b(b(i), onAppFocusChangedListener);
    }

    @Override // android.support.car.CarAppFocusManager
    public final boolean isOwningFocus(int i, CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback) throws android.support.car.CarNotConnectedException {
        return this.b.a(onAppFocusOwnershipCallback, b(i));
    }

    @Override // android.support.car.CarManagerBase
    public final void onCarDisconnected() {
    }

    @Override // android.support.car.CarAppFocusManager
    public final void removeFocusListener(CarAppFocusManager.OnAppFocusChangedListener onAppFocusChangedListener) {
        this.b.a(onAppFocusChangedListener);
    }

    @Override // android.support.car.CarAppFocusManager
    public final void removeFocusListener(CarAppFocusManager.OnAppFocusChangedListener onAppFocusChangedListener, int i) {
        this.b.a(b(i), onAppFocusChangedListener);
    }

    @Override // android.support.car.CarAppFocusManager
    public final int requestAppFocus(int i, CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback) throws IllegalStateException, SecurityException, android.support.car.CarNotConnectedException {
        if (onAppFocusOwnershipCallback == null) {
            throw new IllegalArgumentException("null listener");
        }
        synchronized (this.b) {
            int iB = b(i);
            CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallbackA = this.b.a(iB);
            if (onAppFocusOwnershipCallbackA == onAppFocusOwnershipCallback) {
                return 1;
            }
            if (onAppFocusOwnershipCallbackA != null) {
                onAppFocusOwnershipCallbackA.onAppFocusOwnershipLost(this, i);
                this.b.a(iB, onAppFocusOwnershipCallback);
                return 1;
            }
            try {
                boolean zAcquireCategory = this.a.acquireCategory(iB);
                if (zAcquireCategory) {
                    this.b.a(iB, onAppFocusOwnershipCallback);
                    a(iB, true);
                    onAppFocusOwnershipCallback.onAppFocusOwnershipGranted(this, i);
                }
                return zAcquireCategory ? 1 : 0;
            } catch (CarNotConnectedException e) {
                throw new android.support.car.CarNotConnectedException(e);
            }
        }
    }
}
