package com.google.android.apps.auto.sdk.nav.state;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.agizmo;
import com.google.android.a.cgizmo;

/* JADX INFO: loaded from: classes.dex */
public final class b extends agizmo implements a {
    b(IBinder iBinder) {
        super(iBinder, "com.google.android.apps.auto.sdk.nav.state.INavigationStateCallback");
    }

    @Override // com.google.android.apps.auto.sdk.nav.state.a
    public final CarInstrumentClusterConfig a() throws RemoteException {
        Parcel parcelA = a(3, a_());
        CarInstrumentClusterConfig carInstrumentClusterConfig = (CarInstrumentClusterConfig) cgizmo.a(parcelA, CarInstrumentClusterConfig.CREATOR);
        parcelA.recycle();
        return carInstrumentClusterConfig;
    }

    @Override // com.google.android.apps.auto.sdk.nav.state.a
    public final void a(NavigationSummary navigationSummary) throws RemoteException {
        Parcel parcelA_ = a_();
        cgizmo.a(parcelA_, navigationSummary);
        c(1, parcelA_);
    }

    @Override // com.google.android.apps.auto.sdk.nav.state.a
    public final void a(TurnEvent turnEvent) throws RemoteException {
        Parcel parcelA_ = a_();
        cgizmo.a(parcelA_, turnEvent);
        c(2, parcelA_);
    }
}
