package com.google.android.apps.auto.sdk;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.bgizmo;
import com.google.android.a.cgizmo;

/* JADX INFO: loaded from: classes.dex */
public abstract class h extends bgizmo implements g {
    public h() {
        attachInterface(this, "com.google.android.apps.auto.sdk.IImeCallback");
    }

    @Override // android.os.Binder
    public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (a(i, parcel, parcel2, i2)) {
            return true;
        }
        if (i == 1) {
            boolean zA = a();
            parcel2.writeNoException();
            cgizmo.a(parcel2, zA);
            return true;
        }
        if (i == 2) {
            b();
            parcel2.writeNoException();
            return true;
        }
        if (i != 3) {
            return false;
        }
        c();
        parcel2.writeNoException();
        return true;
    }
}
