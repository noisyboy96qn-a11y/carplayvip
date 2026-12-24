package com.google.android.apps.auto.sdk;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.agizmo;
import com.google.android.a.cgizmo;

/* JADX INFO: loaded from: classes.dex */
public final class j extends agizmo implements i {
    j(IBinder iBinder) {
        super(iBinder, "com.google.android.apps.auto.sdk.IImeController");
    }

    @Override // com.google.android.apps.auto.sdk.i
    public final void a(g gVar) throws RemoteException {
        Parcel parcelA_ = a_();
        cgizmo.a(parcelA_, gVar);
        b(1, parcelA_);
    }
}
