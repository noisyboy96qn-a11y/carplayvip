package com.google.android.apps.auto.sdk.ui;

import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes.dex */
final class b implements RecyclerView.ItemAnimator.ItemAnimatorFinishedListener {
    private /* synthetic */ a a;

    b(a aVar) {
        this.a = aVar;
    }

    public final void onAnimationsFinished() {
        this.a.a.offsetRows();
    }
}
