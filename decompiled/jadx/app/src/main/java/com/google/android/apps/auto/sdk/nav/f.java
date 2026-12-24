package com.google.android.apps.auto.sdk.nav;

/* JADX INFO: loaded from: classes.dex */
final class f implements Runnable {
    private /* synthetic */ ClientMode a;
    private /* synthetic */ d b;

    f(d dVar, ClientMode clientMode) {
        this.b = dVar;
        this.a = clientMode;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.b.a.onAndroidAutoStart(this.a);
    }
}
