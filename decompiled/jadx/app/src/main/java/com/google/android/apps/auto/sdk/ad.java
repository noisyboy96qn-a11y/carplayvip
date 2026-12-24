package com.google.android.apps.auto.sdk;

import android.content.Context;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes.dex */
public final class ad {
    private Context a;
    private Context b;

    public ad(Context context) {
        this.a = context;
        this.b = com.google.android.gms.car.g.b(context);
    }

    public static int a(Context context) throws IllegalAccessException, NoSuchMethodException, ClassNotFoundException, InvocationTargetException {
        return ((Integer) context.getClassLoader().loadClass("com.google.android.apps.auto.sdk.SdkVersion").getDeclaredMethod("getVersion", null).invoke(null, null)).intValue();
    }

    public final Context a() {
        return this.b;
    }

    public final Class<?> a(String str) {
        try {
            return this.b.getClassLoader().loadClass(str);
        } catch (ClassNotFoundException e) {
            String strValueOf = String.valueOf(str);
            throw new IllegalStateException(strValueOf.length() != 0 ? "Unable to load SDK class ".concat(strValueOf) : new String("Unable to load SDK class "), e);
        }
    }

    public final Context b() {
        return this.a;
    }
}
