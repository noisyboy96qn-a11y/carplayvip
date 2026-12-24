package com.otonoj1301.ytcar.ui;

import android.content.Context;
import android.webkit.WebView;

/* JADX INFO: loaded from: classes.dex */
public final class PlaybackWebView extends WebView {
    private boolean keepPlayback;
    private WidthChangedListener widthChangedListener;

    interface WidthChangedListener {
        void onWidthChanged(int i);
    }

    public PlaybackWebView(Context context) {
        super(context);
        this.keepPlayback = true;
    }

    public void keepPlayback(boolean z) {
        this.keepPlayback = z;
    }

    public boolean keepsPlayback() {
        return this.keepPlayback;
    }

    public void releasePlayback() {
        keepPlayback(false);
    }

    void setWidthChangedListener(WidthChangedListener widthChangedListener) {
        this.widthChangedListener = widthChangedListener;
    }

    @Override // android.webkit.WebView, android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        WidthChangedListener widthChangedListener = this.widthChangedListener;
        if (widthChangedListener == null || i <= 0 || i == i3) {
            return;
        }
        widthChangedListener.onWidthChanged(i);
    }

    @Override // android.webkit.WebView, android.view.View
    protected void onWindowVisibilityChanged(int i) {
        if (!this.keepPlayback) {
            super.onWindowVisibilityChanged(i);
        } else if (i != 8) {
            super.onWindowVisibilityChanged(0);
        }
    }
}
