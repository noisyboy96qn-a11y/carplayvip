package com.google.android.apps.auto.sdk.nav;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
abstract class e<T> {
    private NavigationClientConfig a;

    e() {
    }

    abstract T a();

    final void a(NavigationClientConfig navigationClientConfig) {
        this.a = navigationClientConfig;
    }

    protected final boolean b() {
        if (this.a != null) {
            return true;
        }
        if (!Log.isLoggable("GH.NavManager", 5)) {
            return false;
        }
        Log.w("GH.NavManager", "Navigation client is not yet registered. Call registerClient() first");
        return false;
    }
}
