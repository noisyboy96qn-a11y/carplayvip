package com.google.android.gms.car;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Build;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g {
    private static final List<String> a = Collections.unmodifiableList(Arrays.asList("com.google.android.projection.bumblebee", "com.google.android.projection.gearhead"));

    public static String a(Context context) {
        return a(context, !"user".equals(Build.TYPE));
    }

    private static String a(Context context, boolean z) {
        String packageName = context.getPackageName();
        List<String> list = a;
        if (list.contains(packageName)) {
            return context.getPackageName();
        }
        ComponentName componentNameResolveActivity = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.CAR_DOCK").resolveActivity(context.getPackageManager());
        if (componentNameResolveActivity != null && list.contains(componentNameResolveActivity.getPackageName())) {
            try {
                String packageName2 = componentNameResolveActivity.getPackageName();
                i.a(context, packageName2, z);
                return packageName2;
            } catch (PackageManager.NameNotFoundException | SecurityException unused) {
            }
        }
        ArrayList arrayList = null;
        for (String str : a) {
            try {
                i.a(context, str, z);
                return str;
            } catch (PackageManager.NameNotFoundException e) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add(e);
            }
        }
        IllegalStateException illegalStateException = new IllegalStateException("Android Auto is not installed!");
        if (arrayList == null || arrayList.isEmpty()) {
            throw illegalStateException;
        }
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            com.google.a.a.a.a.a.a.a(illegalStateException, (Exception) obj);
        }
        throw illegalStateException;
    }

    public static Context b(Context context) {
        return b(context, !"user".equals(Build.TYPE));
    }

    private static Context b(Context context, boolean z) {
        String strA = a(context, z);
        if (context.getPackageName().equals(strA)) {
            return context;
        }
        try {
            return context.createPackageContext(strA, 3);
        } catch (PackageManager.NameNotFoundException e) {
            String strValueOf = String.valueOf(strA);
            throw new IllegalStateException(strValueOf.length() != 0 ? "NameNotFoundException looking up ".concat(strValueOf) : new String("NameNotFoundException looking up "), e);
        }
    }
}
