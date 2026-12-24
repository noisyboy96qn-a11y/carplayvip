package com.google.android.apps.auto.sdk;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.bgizmo;

/* JADX INFO: loaded from: classes.dex */
public abstract class d extends bgizmo implements c {
    public d() {
        attachInterface(this, "com.google.android.apps.auto.sdk.IDrawerCallback");
    }

    @Override // android.os.Binder
    public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (a(i, parcel, parcel2, i2)) {
            return true;
        }
        if (i == 1) {
            a();
        } else if (i == 2) {
            b();
        } else if (i == 3) {
            c();
        } else {
            if (i != 4) {
                return false;
            }
            d();
        }
        parcel2.writeNoException();
        return true;
    }
}
