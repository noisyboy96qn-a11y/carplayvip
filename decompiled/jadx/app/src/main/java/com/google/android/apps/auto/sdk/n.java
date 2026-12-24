package com.google.android.apps.auto.sdk;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.agizmo;
import com.google.android.a.cgizmo;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class n extends agizmo implements m {
    n(IBinder iBinder) {
        super(iBinder, "com.google.android.apps.auto.sdk.IMenuController");
    }

    @Override // com.google.android.apps.auto.sdk.m
    public final void a() throws RemoteException {
        b(2, a_());
    }

    @Override // com.google.android.apps.auto.sdk.m
    public final void a(int i) throws RemoteException {
        Parcel parcelA_ = a_();
        parcelA_.writeInt(i);
        b(3, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.m
    public final void a(k kVar) throws RemoteException {
        Parcel parcelA_ = a_();
        cgizmo.a(parcelA_, kVar);
        b(1, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.m
    public final void a(List<AlphaJumpKeyItem> list) throws RemoteException {
        Parcel parcelA_ = a_();
        parcelA_.writeTypedList(list);
        b(10, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.m
    public final void b() throws RemoteException {
        b(4, a_());
    }

    @Override // com.google.android.apps.auto.sdk.m
    public final void c() throws RemoteException {
        b(5, a_());
    }

    @Override // com.google.android.apps.auto.sdk.m
    public final void d() throws RemoteException {
        b(6, a_());
    }

    @Override // com.google.android.apps.auto.sdk.m
    public final void e() throws RemoteException {
        b(7, a_());
    }

    @Override // com.google.android.apps.auto.sdk.m
    public final void f() throws RemoteException {
        b(8, a_());
    }

    @Override // com.google.android.apps.auto.sdk.m
    public final void g() throws RemoteException {
        b(9, a_());
    }
}
