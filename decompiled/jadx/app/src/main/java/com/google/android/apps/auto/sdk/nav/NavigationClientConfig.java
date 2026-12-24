package com.google.android.apps.auto.sdk.nav;

import android.os.Bundle;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class NavigationClientConfig extends com.google.android.apps.auto.sdk.a {
    public static final Parcelable.Creator<NavigationClientConfig> CREATOR = new com.google.android.apps.auto.sdk.b(NavigationClientConfig.class);
    private int a;

    public NavigationClientConfig() {
    }

    public NavigationClientConfig(int i) throws IllegalArgumentException {
        if (i > 0) {
            this.a = i;
            return;
        }
        StringBuilder sb = new StringBuilder(51);
        sb.append("Invalid version. Must be > 0. Version = ");
        sb.append(i);
        throw new IllegalArgumentException(sb.toString());
    }

    public int getClientVersion() {
        return this.a;
    }

    @Override // com.google.android.apps.auto.sdk.a
    protected void readFromBundle(Bundle bundle) {
        this.a = bundle.getInt("version");
    }

    @Override // com.google.android.apps.auto.sdk.a
    protected void writeToBundle(Bundle bundle) {
        bundle.putInt("version", this.a);
    }
}
