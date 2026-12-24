package com.google.android.apps.auto.sdk.nav.suggestion;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.bgizmo;
import com.google.android.a.cgizmo;

/* JADX INFO: loaded from: classes.dex */
public abstract class d extends bgizmo implements c {
    public d() {
        attachInterface(this, "com.google.android.apps.auto.sdk.nav.suggestion.INavigationSuggestionManager");
    }

    @Override // android.os.Binder
    public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        a bVar;
        if (a(i, parcel, parcel2, i2)) {
            return true;
        }
        if (i == 1) {
            IBinder strongBinder = parcel.readStrongBinder();
            if (strongBinder == null) {
                bVar = null;
            } else {
                IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.apps.auto.sdk.nav.suggestion.INavigationSuggestionCallback");
                bVar = iInterfaceQueryLocalInterface instanceof a ? (a) iInterfaceQueryLocalInterface : new b(strongBinder);
            }
            a(bVar);
        } else if (i == 2) {
            a((NavigationSuggestion) cgizmo.a(parcel, NavigationSuggestion.CREATOR));
        } else if (i == 3) {
            a();
        } else if (i == 4) {
            b();
        } else {
            if (i != 5) {
                return false;
            }
            b((NavigationSuggestion) cgizmo.a(parcel, NavigationSuggestion.CREATOR));
        }
        return true;
    }
}
