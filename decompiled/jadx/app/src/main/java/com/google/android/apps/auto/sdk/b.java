package com.google.android.apps.auto.sdk;

import android.os.Parcel;
import android.os.Parcelable;
import android.util.Log;
import com.google.android.apps.auto.sdk.a;
import java.lang.reflect.Array;

/* JADX INFO: loaded from: classes.dex */
public final class b<T extends a> implements Parcelable.Creator<T> {
    private Class<T> a;

    public b(Class<T> cls) {
        this.a = cls;
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public T createFromParcel(Parcel parcel) {
        T tNewInstance;
        try {
            tNewInstance = this.a.newInstance();
            try {
                tNewInstance.readFromBundle(parcel.readBundle(this.a.getClassLoader()));
                return tNewInstance;
            } catch (Exception e) {
                e = e;
                String strValueOf = String.valueOf(this.a.getSimpleName());
                Log.e("CSL.AbstractBundleable", strValueOf.length() != 0 ? "Failed to instantiate ".concat(strValueOf) : new String("Failed to instantiate "), e);
                return tNewInstance;
            }
        } catch (Exception e2) {
            e = e2;
            tNewInstance = null;
        }
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i) {
        return (a[]) Array.newInstance((Class<?>) this.a, i);
    }
}
