package com.google.android.apps.auto.sdk.nav;

import android.app.Service;
import android.content.Intent;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;

/* JADX INFO: loaded from: classes.dex */
public abstract class NavigationProviderService extends Service {
    public static final String NAV_PROVIDER_CATEGORY = "com.google.android.car.category.NAVIGATION_PROVIDER";
    private NavigationClientConfig a;
    private final a b = new a(new Handler(Looper.getMainLooper()));
    private final d c = new d(this);

    public NavigationClientConfig getClientConfig() {
        NavigationClientConfig navigationClientConfig;
        synchronized (this) {
            navigationClientConfig = this.a;
        }
        return navigationClientConfig;
    }

    protected abstract int getMaxSupportedVersion();

    protected abstract int getMinSupportedVersion();

    protected NavigationStateManager getNavigationStateManager() {
        return null;
    }

    protected NavigationSuggestionManager getNavigationSuggestionManager() {
        return null;
    }

    protected void onAndroidAutoStart(ClientMode clientMode) {
    }

    protected void onAndroidAutoStop() {
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return this.c;
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        if (getNavigationSuggestionManager() != null) {
            getNavigationSuggestionManager().c();
        }
        this.b.a();
    }
}
