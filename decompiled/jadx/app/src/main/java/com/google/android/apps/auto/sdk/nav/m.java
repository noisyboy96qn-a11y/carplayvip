package com.google.android.apps.auto.sdk.nav;

/* JADX INFO: loaded from: classes.dex */
final class m implements Runnable {
    private /* synthetic */ i a;

    m(i iVar) {
        this.a = iVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.a.a.onStopSuggestionUpdates();
    }
}
