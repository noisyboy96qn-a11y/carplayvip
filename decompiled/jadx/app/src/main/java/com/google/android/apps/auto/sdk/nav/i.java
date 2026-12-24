package com.google.android.apps.auto.sdk.nav;

import android.os.RemoteException;
import com.google.android.apps.auto.sdk.nav.suggestion.NavigationSuggestion;

/* JADX INFO: loaded from: classes.dex */
final class i extends com.google.android.apps.auto.sdk.nav.suggestion.d {
    final /* synthetic */ NavigationSuggestionManager a;

    i(NavigationSuggestionManager navigationSuggestionManager) {
        this.a = navigationSuggestionManager;
    }

    @Override // com.google.android.apps.auto.sdk.nav.suggestion.c
    public final void a() {
        this.a.a.a(new l(this));
    }

    @Override // com.google.android.apps.auto.sdk.nav.suggestion.c
    public final void a(NavigationSuggestion navigationSuggestion) throws RemoteException {
        this.a.a.a(new j(this, navigationSuggestion));
    }

    @Override // com.google.android.apps.auto.sdk.nav.suggestion.c
    public final void a(com.google.android.apps.auto.sdk.nav.suggestion.a aVar) throws RemoteException {
        synchronized (this.a) {
            this.a.b = aVar;
        }
    }

    @Override // com.google.android.apps.auto.sdk.nav.suggestion.c
    public final void b() {
        this.a.a.a(new m(this));
    }

    @Override // com.google.android.apps.auto.sdk.nav.suggestion.c
    public final void b(NavigationSuggestion navigationSuggestion) throws RemoteException {
        this.a.a.a(new k(this, navigationSuggestion));
    }
}
