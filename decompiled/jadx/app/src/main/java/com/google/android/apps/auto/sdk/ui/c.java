package com.google.android.apps.auto.sdk.ui;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
final class c implements ValueAnimator.AnimatorUpdateListener {
    private /* synthetic */ FabDrawable a;

    c(FabDrawable fabDrawable) {
        this.a = fabDrawable;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        this.a.a();
    }
}
