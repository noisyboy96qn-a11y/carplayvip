package com.google.android.gms.car;

import android.content.Context;
import android.os.Looper;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    private static Class<?> a;

    public a() {
        Log.i("ApiFactory", "Initialized ApiFactory to load from remote APK");
    }

    private static Class<?> b(Context context) throws Exception {
        if (a == null) {
            Context contextB = g.b(context.getApplicationContext());
            Class<?> clsLoadClass = contextB.getClassLoader().loadClass("com.google.android.gms.car.DynamicApiFactory");
            a = clsLoadClass;
            clsLoadClass.getMethod("initialize", Context.class).invoke(null, contextB);
        }
        return a;
    }

    public final CarActivityServiceProxy a(Context context) throws b {
        try {
            return (CarActivityServiceProxy) b(context).getMethod("newCarActivityServiceProxy", Context.class).invoke(null, context);
        } catch (Exception e) {
            throw new b(e);
        }
    }

    public final CarApiConnection a(Context context, CarApiConnection.ApiConnectionCallback apiConnectionCallback, Looper looper) throws b {
        try {
            return (CarApiConnection) b(context).getMethod("newCarApiConnection", Context.class, Object.class, Looper.class).invoke(null, context, apiConnectionCallback, looper);
        } catch (Exception e) {
            throw new b(e);
        }
    }
}
