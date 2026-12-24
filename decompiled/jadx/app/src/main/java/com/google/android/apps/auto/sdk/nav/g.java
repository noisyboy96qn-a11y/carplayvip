package com.google.android.apps.auto.sdk.nav;

/* JADX INFO: loaded from: classes.dex */
final class g implements Runnable {
    private /* synthetic */ d a;

    g(d dVar) {
        this.a = dVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.a.a.onAndroidAutoStop();
    }
}
