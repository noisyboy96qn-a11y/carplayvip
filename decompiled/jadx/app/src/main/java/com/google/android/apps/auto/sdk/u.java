package com.google.android.apps.auto.sdk;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.agizmo;
import com.google.android.a.cgizmo;

/* JADX INFO: loaded from: classes.dex */
public final class u extends agizmo implements t {
    u(IBinder iBinder) {
        super(iBinder, "com.google.android.apps.auto.sdk.IStatusBarController");
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void a(float f) throws RemoteException {
        Parcel parcelA_ = a_();
        parcelA_.writeFloat(f);
        b(17, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void a(int i) throws RemoteException {
        Parcel parcelA_ = a_();
        parcelA_.writeInt(i);
        b(13, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void a(CharSequence charSequence) throws RemoteException {
        Parcel parcelA_ = a_();
        cgizmo.a(parcelA_, charSequence);
        b(1, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final boolean a() throws RemoteException {
        Parcel parcelA = a(2, a_());
        boolean zA = cgizmo.a(parcelA);
        parcelA.recycle();
        return zA;
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void b() throws RemoteException {
        b(3, a_());
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void b(int i) throws RemoteException {
        Parcel parcelA_ = a_();
        parcelA_.writeInt(i);
        b(16, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void c() throws RemoteException {
        b(4, a_());
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void d() throws RemoteException {
        b(5, a_());
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void e() throws RemoteException {
        b(6, a_());
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void f() throws RemoteException {
        b(7, a_());
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void g() throws RemoteException {
        b(8, a_());
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void h() throws RemoteException {
        b(9, a_());
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void i() throws RemoteException {
        b(10, a_());
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void j() throws RemoteException {
        b(11, a_());
    }

    @Override // com.google.android.apps.auto.sdk.t
    public final void k() throws RemoteException {
        b(12, a_());
    }
}
