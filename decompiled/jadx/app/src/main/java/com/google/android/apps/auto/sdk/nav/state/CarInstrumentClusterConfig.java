package com.google.android.apps.auto.sdk.nav.state;

import android.os.Bundle;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class CarInstrumentClusterConfig extends com.google.android.apps.auto.sdk.a {
    public static final Parcelable.Creator<CarInstrumentClusterConfig> CREATOR = new com.google.android.apps.auto.sdk.b(CarInstrumentClusterConfig.class);
    private int a;
    private int b;
    private int c;
    private int d;
    private boolean e;

    public int getImageDepthBits() {
        return this.d;
    }

    public int getImageHeight() {
        return this.c;
    }

    public int getImageWidth() {
        return this.b;
    }

    public int getMinMessageIntervalMs() {
        return this.a;
    }

    @Override // com.google.android.apps.auto.sdk.a
    protected void readFromBundle(Bundle bundle) {
        this.a = bundle.getInt("min_interval");
        this.b = bundle.getInt("img_width");
        this.c = bundle.getInt("img_height");
        this.d = bundle.getInt("img_depth");
        this.e = bundle.getBoolean("supports_images");
    }

    public boolean supportsImages() {
        return this.e;
    }

    @Override // com.google.android.apps.auto.sdk.a
    protected void writeToBundle(Bundle bundle) {
        bundle.putInt("min_interval", this.a);
        bundle.putInt("img_width", this.b);
        bundle.putInt("img_height", this.c);
        bundle.putInt("img_depth", this.d);
        bundle.putBoolean("supports_images", this.e);
    }
}
