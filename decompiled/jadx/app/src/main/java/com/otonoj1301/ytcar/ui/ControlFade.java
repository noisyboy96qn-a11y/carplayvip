package com.otonoj1301.ytcar.ui;

import android.os.Handler;
import android.os.Looper;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class ControlFade {
    private boolean active;
    private final View controls;
    private final Runnable fade;
    private final Handler main = new Handler(Looper.getMainLooper());

    public ControlFade(final View view) {
        this.controls = view;
        this.fade = new Runnable() { // from class: com.otonoj1301.ytcar.ui.ControlFade$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$new$0(view);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$0(View view) {
        if (this.active) {
            view.setAlpha(0.25f);
        }
    }

    public void resume() {
        this.active = true;
        touch(false);
    }

    public void pause() {
        this.active = false;
        this.main.removeCallbacks(this.fade);
    }

    public void touch(boolean z) {
        this.main.removeCallbacks(this.fade);
        this.controls.setAlpha(1.0f);
        if (!this.active || z) {
            return;
        }
        this.main.postDelayed(this.fade, 5000L);
    }
}
