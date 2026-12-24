package com.google.android.apps.auto.sdk.nav.suggestion;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.a.agizmo;

/* JADX INFO: loaded from: classes.dex */
public final class b extends agizmo implements a {
    b(IBinder iBinder) {
        super(iBinder, "com.google.android.apps.auto.sdk.nav.suggestion.INavigationSuggestionCallback");
    }

    @Override // com.google.android.apps.auto.sdk.nav.suggestion.a
    public final void a(NavigationSuggestion[] navigationSuggestionArr) throws RemoteException {
        Parcel parcelA_ = a_();
        parcelA_.writeTypedArray(navigationSuggestionArr, 0);
        c(1, parcelA_);
    }
}
