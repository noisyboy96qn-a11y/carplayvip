package com.google.android.apps.auto.sdk;

import android.os.Bundle;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.bgizmo;
import com.google.android.a.cgizmo;

/* JADX INFO: loaded from: classes.dex */
public abstract class l extends bgizmo implements k {
    public l() {
        attachInterface(this, "com.google.android.apps.auto.sdk.IMenuAdapter");
    }

    @Override // android.os.Binder
    public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (a(i, parcel, parcel2, i2)) {
            return true;
        }
        switch (i) {
            case 1:
                int iA = a();
                parcel2.writeNoException();
                parcel2.writeInt(iA);
                return true;
            case 2:
                MenuItem menuItemA = a(parcel.readInt());
                parcel2.writeNoException();
                cgizmo.b(parcel2, menuItemA);
                return true;
            case 3:
                a((MenuItem) cgizmo.a(parcel, MenuItem.CREATOR));
                parcel2.writeNoException();
                return true;
            case 4:
                boolean zB = b();
                parcel2.writeNoException();
                cgizmo.a(parcel2, zB);
                return true;
            case 5:
                c();
                parcel2.writeNoException();
                return true;
            case 6:
                d();
                parcel2.writeNoException();
                return true;
            case 7:
                e();
                parcel2.writeNoException();
                return true;
            case 8:
                String strF = f();
                parcel2.writeNoException();
                parcel2.writeString(strF);
                return true;
            case 9:
                a((Bundle) cgizmo.a(parcel, Bundle.CREATOR));
                parcel2.writeNoException();
                return true;
            default:
                return false;
        }
    }
}
