package com.google.android.apps.auto.sdk;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.agizmo;
import com.google.android.a.cgizmo;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class s extends agizmo implements q {
    s(IBinder iBinder) {
        super(iBinder, "com.google.android.apps.auto.sdk.ISearchController");
    }

    @Override // com.google.android.apps.auto.sdk.q
    public final void a() throws RemoteException {
        b(1, a_());
    }

    @Override // com.google.android.apps.auto.sdk.q
    public final void a(o oVar) throws RemoteException {
        Parcel parcelA_ = a_();
        cgizmo.a(parcelA_, oVar);
        b(5, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.q
    public final void a(CharSequence charSequence) throws RemoteException {
        Parcel parcelA_ = a_();
        cgizmo.a(parcelA_, charSequence);
        b(4, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.q
    public final void a(String str) throws RemoteException {
        Parcel parcelA_ = a_();
        parcelA_.writeString(str);
        b(7, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.q
    public final void a(List<SearchItem> list) throws RemoteException {
        Parcel parcelA_ = a_();
        parcelA_.writeTypedList(list);
        b(3, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.q
    public final void b() throws RemoteException {
        b(2, a_());
    }

    @Override // com.google.android.apps.auto.sdk.q
    public final void c() throws RemoteException {
        b(6, a_());
    }
}
