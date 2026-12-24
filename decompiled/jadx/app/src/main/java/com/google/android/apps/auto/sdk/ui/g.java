package com.google.android.apps.auto.sdk.ui;

/* JADX INFO: loaded from: classes.dex */
final class g implements Runnable {
    private /* synthetic */ PagedListView a;

    g(PagedListView pagedListView) {
        this.a = pagedListView;
    }

    @Override // java.lang.Runnable
    public final void run() {
        boolean zIsUpPressed = this.a.c.isUpPressed();
        boolean zIsDownPressed = this.a.c.isDownPressed();
        if (zIsUpPressed && zIsDownPressed) {
            return;
        }
        if (zIsUpPressed) {
            this.a.mRecyclerView.pageUp();
        } else if (zIsDownPressed) {
            this.a.mRecyclerView.pageDown();
        }
    }
}
