package com.google.android.apps.auto.sdk;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements Parcelable {
    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    protected abstract void readFromBundle(Bundle bundle);

    public String toString() {
        Bundle bundle = new Bundle();
        writeToBundle(bundle);
        return bundle.toString();
    }

    protected abstract void writeToBundle(Bundle bundle);

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        Bundle bundle = new Bundle();
        writeToBundle(bundle);
        parcel.writeBundle(bundle);
    }
}
