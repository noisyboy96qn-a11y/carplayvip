package com.google.android.apps.auto.sdk.ui;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
final class e implements PagedScrollBarView.PaginationListener {
    private /* synthetic */ PagedListView a;

    e(PagedListView pagedListView) {
        this.a = pagedListView;
    }

    @Override // com.google.android.apps.auto.sdk.ui.PagedScrollBarView.PaginationListener
    public final void onPaginate(int i) {
        if (i == 0) {
            this.a.mRecyclerView.pageUp();
            if (this.a.mOnScrollListener != null) {
                this.a.mOnScrollListener.onScrollUpButtonClicked();
                return;
            }
            return;
        }
        if (i == 1) {
            this.a.mRecyclerView.pageDown();
            if (this.a.mOnScrollListener != null) {
                this.a.mOnScrollListener.onScrollDownButtonClicked();
                return;
            }
            return;
        }
        StringBuilder sb = new StringBuilder(42);
        sb.append("Unknown pagination direction (");
        sb.append(i);
        sb.append(")");
        Log.e("PagedListView", sb.toString());
    }
}
