package com.google.android.apps.auto.sdk.nav;

import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.a.bgizmo;
import com.google.android.a.cgizmo;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class d extends bgizmo implements c {
    final /* synthetic */ NavigationProviderService a;

    public d() {
        attachInterface(this, "com.google.android.apps.auto.sdk.nav.INavigationProvider");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    d(NavigationProviderService navigationProviderService) {
        this();
        this.a = navigationProviderService;
    }

    private <T> T a(e<T> eVar) {
        if (eVar != null && e()) {
            return eVar.a();
        }
        return null;
    }

    private boolean e() {
        synchronized (this.a) {
            if (this.a.a != null) {
                return true;
            }
            if (Log.isLoggable("GH.NavProviderService", 5)) {
                Log.w("GH.NavProviderService", "Navigation client is not yet registered. Call registerClient() first");
            }
            return false;
        }
    }

    @Override // com.google.android.apps.auto.sdk.nav.c
    public NavigationProviderConfig a() throws RemoteException {
        return new NavigationProviderConfig(this.a.getMinSupportedVersion(), this.a.getMaxSupportedVersion());
    }

    @Override // com.google.android.apps.auto.sdk.nav.c
    public void a(ClientMode clientMode) throws RemoteException {
        if (e()) {
            this.a.b.a(new f(this, clientMode));
        }
    }

    @Override // com.google.android.apps.auto.sdk.nav.c
    public void a(NavigationClientConfig navigationClientConfig) throws RemoteException {
        synchronized (this.a) {
            this.a.a = navigationClientConfig;
            ArrayList arrayList = new ArrayList();
            arrayList.add(this.a.getNavigationStateManager());
            arrayList.add(this.a.getNavigationSuggestionManager());
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                Object obj = arrayList.get(i);
                i++;
                e eVar = (e) obj;
                if (eVar != null) {
                    eVar.a(navigationClientConfig);
                }
            }
        }
    }

    @Override // com.google.android.apps.auto.sdk.nav.c
    public void b() throws RemoteException {
        if (e()) {
            this.a.b.a(new g(this));
        }
    }

    @Override // com.google.android.apps.auto.sdk.nav.c
    public com.google.android.apps.auto.sdk.nav.state.c c() throws RemoteException {
        return (com.google.android.apps.auto.sdk.nav.state.c) a(this.a.getNavigationStateManager());
    }

    @Override // com.google.android.apps.auto.sdk.nav.c
    public com.google.android.apps.auto.sdk.nav.suggestion.c d() throws RemoteException {
        return (com.google.android.apps.auto.sdk.nav.suggestion.c) a(this.a.getNavigationSuggestionManager());
    }

    @Override // android.os.Binder
    public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        IInterface iInterfaceC;
        if (a(i, parcel, parcel2, i2)) {
            return true;
        }
        switch (i) {
            case 1:
                NavigationProviderConfig navigationProviderConfigA = a();
                parcel2.writeNoException();
                cgizmo.b(parcel2, navigationProviderConfigA);
                return true;
            case 2:
                a((NavigationClientConfig) cgizmo.a(parcel, NavigationClientConfig.CREATOR));
                parcel2.writeNoException();
                return true;
            case 3:
                a((ClientMode) cgizmo.a(parcel, ClientMode.CREATOR));
                return true;
            case 4:
                b();
                parcel2.writeNoException();
                return true;
            case 5:
                iInterfaceC = c();
                parcel2.writeNoException();
                cgizmo.a(parcel2, iInterfaceC);
                return true;
            case 6:
                iInterfaceC = d();
                parcel2.writeNoException();
                cgizmo.a(parcel2, iInterfaceC);
                return true;
            default:
                return false;
        }
    }
}
