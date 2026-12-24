package com.google.android.apps.auto.sdk.nav;

/* JADX INFO: loaded from: classes.dex */
final class l implements Runnable {
    private /* synthetic */ i a;

    l(i iVar) {
        this.a = iVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.a.a.onRequestSuggestionUpdates();
    }
}
