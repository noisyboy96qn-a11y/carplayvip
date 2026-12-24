package com.google.android.apps.auto.sdk.ui;

/* JADX INFO: loaded from: classes.dex */
final class h implements Runnable {
    private /* synthetic */ PagedListView a;

    h(PagedListView pagedListView) {
        this.a = pagedListView;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.a.updatePaginationButtons(true);
    }
}
