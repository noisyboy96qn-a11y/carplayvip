package com.google.android.apps.auto.sdk;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.agizmo;
import com.google.android.a.cgizmo;

/* JADX INFO: loaded from: classes.dex */
public final class f extends agizmo implements e {
    f(IBinder iBinder) {
        super(iBinder, "com.google.android.apps.auto.sdk.IDrawerController");
    }

    @Override // com.google.android.apps.auto.sdk.e
    public final void a(int i) throws RemoteException {
        Parcel parcelA_ = a_();
        parcelA_.writeInt(i);
        b(6, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.e
    public final void a(c cVar) throws RemoteException {
        Parcel parcelA_ = a_();
        cgizmo.a(parcelA_, cVar);
        b(5, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.e
    public final boolean a() throws RemoteException {
        Parcel parcelA = a(1, a_());
        boolean zA = cgizmo.a(parcelA);
        parcelA.recycle();
        return zA;
    }

    @Override // com.google.android.apps.auto.sdk.e
    public final boolean b() throws RemoteException {
        Parcel parcelA = a(2, a_());
        boolean zA = cgizmo.a(parcelA);
        parcelA.recycle();
        return zA;
    }

    @Override // com.google.android.apps.auto.sdk.e
    public final void c() throws RemoteException {
        b(3, a_());
    }

    @Override // com.google.android.apps.auto.sdk.e
    public final void d() throws RemoteException {
        b(4, a_());
    }
}
