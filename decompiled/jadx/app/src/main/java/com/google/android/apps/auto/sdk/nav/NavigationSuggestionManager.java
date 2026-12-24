package com.google.android.apps.auto.sdk.nav;

import android.os.Handler;
import android.os.Looper;
import android.os.RemoteException;
import com.google.android.apps.auto.sdk.nav.suggestion.NavigationSuggestion;

/* JADX INFO: loaded from: classes.dex */
public class NavigationSuggestionManager extends e<com.google.android.apps.auto.sdk.nav.suggestion.c> {
    private com.google.android.apps.auto.sdk.nav.suggestion.a b;
    private final com.google.android.apps.auto.sdk.nav.suggestion.c c = new i(this);
    private final a a = new a(new Handler(Looper.getMainLooper()));

    @Override // com.google.android.apps.auto.sdk.nav.e
    final /* synthetic */ com.google.android.apps.auto.sdk.nav.suggestion.c a() {
        return this.c;
    }

    final void c() {
        this.a.a();
    }

    public void onRequestSuggestionUpdates() {
    }

    public void onStopSuggestionUpdates() {
    }

    public void onSuggestionDismissed(NavigationSuggestion navigationSuggestion) {
    }

    public void onSuggestionShown(NavigationSuggestion navigationSuggestion) {
    }

    public void sendNavigationSuggestions(NavigationSuggestion[] navigationSuggestionArr) throws RemoteException {
        com.google.android.apps.auto.sdk.nav.suggestion.a aVar;
        synchronized (this) {
            if (b() && (aVar = this.b) != null) {
                aVar.a(navigationSuggestionArr);
            }
        }
    }
}
