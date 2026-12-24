package com.google.android.apps.auto.sdk.service.a;

import android.support.car.CarAppFocusManager;
import android.util.ArrayMap;
import android.util.SparseArray;
import com.google.android.gms.car.CarMessageManager;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class b implements CarMessageManager.CarMessageListener {
    private SparseArray<List<CarAppFocusManager.OnAppFocusChangedListener>> a = new SparseArray<>();
    private Map<Integer, CarAppFocusManager.OnAppFocusOwnershipCallback> b = new ArrayMap();
    private a c;

    b(a aVar) {
        this.c = aVar;
    }

    public final CarAppFocusManager.OnAppFocusOwnershipCallback a(int i) {
        CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback;
        synchronized (this) {
            onAppFocusOwnershipCallback = this.b.get(Integer.valueOf(i));
        }
        return onAppFocusOwnershipCallback;
    }

    public final Set<Integer> a(CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback) {
        HashSet hashSet;
        synchronized (this) {
            hashSet = new HashSet();
            for (Integer num : new HashSet(this.b.keySet())) {
                if (b(num.intValue(), onAppFocusOwnershipCallback)) {
                    hashSet.add(num);
                }
            }
        }
        return hashSet;
    }

    public final void a(int i, CarAppFocusManager.OnAppFocusChangedListener onAppFocusChangedListener) {
        synchronized (this) {
            List<CarAppFocusManager.OnAppFocusChangedListener> list = this.a.get(i);
            if (list != null) {
                list.remove(onAppFocusChangedListener);
            }
        }
    }

    public final void a(int i, CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback) {
        synchronized (this) {
            this.b.put(Integer.valueOf(i), onAppFocusOwnershipCallback);
        }
    }

    public final void a(CarAppFocusManager.OnAppFocusChangedListener onAppFocusChangedListener) {
        synchronized (this) {
            a(1, onAppFocusChangedListener);
            a(0, onAppFocusChangedListener);
        }
    }

    public final boolean a(CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback, int i) {
        boolean z;
        synchronized (this) {
            z = onAppFocusOwnershipCallback == a(i);
        }
        return z;
    }

    public final void b(int i, CarAppFocusManager.OnAppFocusChangedListener onAppFocusChangedListener) {
        synchronized (this) {
            List<CarAppFocusManager.OnAppFocusChangedListener> list = this.a.get(i);
            if (list == null) {
                ArrayList arrayList = new ArrayList();
                arrayList.add(onAppFocusChangedListener);
                this.a.put(i, arrayList);
            } else if (!list.contains(onAppFocusChangedListener)) {
                list.add(onAppFocusChangedListener);
            }
        }
    }

    public final boolean b(int i, CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallback) {
        boolean z;
        synchronized (this) {
            if (this.b.get(Integer.valueOf(i)) == onAppFocusOwnershipCallback) {
                this.b.remove(Integer.valueOf(i));
                z = true;
            } else {
                z = false;
            }
        }
        return z;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x001e  */
    @Override // com.google.android.gms.car.CarMessageManager.CarMessageListener
    public final void onIntegerMessage(int i, int i2, int i3) {
        synchronized (this) {
            List<CarAppFocusManager.OnAppFocusChangedListener> list = this.a.get(i);
            if (list != null && !list.isEmpty()) {
                boolean z = false;
                if (i != 0) {
                    if (i == 1 && i3 == 1) {
                        z = true;
                    }
                } else if (i3 == 1) {
                    z = true;
                }
                int iA = a.a(i);
                Iterator<CarAppFocusManager.OnAppFocusChangedListener> it = list.iterator();
                while (it.hasNext()) {
                    it.next().onAppFocusChanged(this.c, iA, z);
                }
            }
        }
    }

    @Override // com.google.android.gms.car.CarMessageManager.CarMessageListener
    public final void onOwnershipLost(int i) {
        synchronized (this) {
            CarAppFocusManager.OnAppFocusOwnershipCallback onAppFocusOwnershipCallbackA = a(i);
            if (onAppFocusOwnershipCallbackA != null) {
                onAppFocusOwnershipCallbackA.onAppFocusOwnershipLost(this.c, a.a(i));
                this.b.remove(Integer.valueOf(i));
            }
        }
    }
}
