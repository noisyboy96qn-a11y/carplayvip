package com.google.android.apps.auto.sdk;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.bgizmo;
import com.google.android.a.cgizmo;

/* JADX INFO: loaded from: classes.dex */
public abstract class p extends bgizmo implements o {
    public p() {
        attachInterface(this, "com.google.android.apps.auto.sdk.ISearchCallback");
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
        } else {
            if (i != 3) {
                if (i == 4) {
                    boolean zB = b(parcel.readString());
                    parcel2.writeNoException();
                    cgizmo.a(parcel2, zB);
                } else {
                    if (i != 5) {
                        return false;
                    }
                    a((SearchItem) cgizmo.a(parcel, SearchItem.CREATOR));
                }
                return true;
            }
            a(parcel.readString());
        }
        parcel2.writeNoException();
        return true;
    }
}
