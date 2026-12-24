package com.google.android.apps.auto.sdk;

import android.util.Log;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
abstract class ac {
    protected String a;
    private Object b;

    public ac(ad adVar, String str, Object... objArr) {
        Constructor<?>[] constructors;
        int length;
        Constructor<?> constructor;
        int i = 0;
        try {
            int iA = ad.a(adVar.b());
            int iA2 = ad.a(adVar.a());
            if (iA > iA2) {
                String packageName = adVar.a().getPackageName();
                String packageName2 = adVar.b().getPackageName();
                String str2 = adVar.a().getPackageManager().getPackageInfo(packageName, 0).versionName;
                StringBuilder sb = new StringBuilder(String.valueOf(packageName).length() + 78 + String.valueOf(str2).length() + String.valueOf(packageName2).length());
                sb.append("Older version of Android Auto detected.");
                sb.append(packageName);
                sb.append("(");
                sb.append(str2);
                sb.append(", api=");
                sb.append(iA2);
                sb.append(")\n");
                sb.append(packageName2);
                sb.append("(api=  ");
                sb.append(iA);
                sb.append(")");
                Log.w("CSL.RemoteClass", sb.toString());
            }
            while (true) {
                if (i >= length) {
                    constructor = null;
                    break;
                }
                constructor = constructors[i];
                if (objArr.length == constructor.getParameterTypes().length) {
                    break;
                } else {
                    i++;
                }
            }
        } catch (Exception e) {
            Log.e("CSL.RemoteClass", "Error extracting SDK version, you may face runtime errors", e);
        }
        this.a = str;
        Class<?> clsA = adVar.a(str);
        constructors = clsA.getConstructors();
        length = constructors.length;
        if (constructor == null) {
            throw new IllegalStateException("Cannot find SDK entry constructor.");
        }
        try {
            this.b = constructor.newInstance(objArr);
            a(clsA.getDeclaredMethods());
        } catch (IllegalAccessException | InstantiationException | InvocationTargetException e2) {
            Log.wtf("CSL.RemoteClass", "Unable to load SDK entry class.", e2);
            throw new IllegalStateException("Unable to load SDK entry class.", e2);
        }
    }

    protected final Object a(Method method, Object... objArr) {
        if (method == null) {
            Log.e("CSL.RemoteClass", "Error invoking a null method.  Ignored.", new Exception());
            return null;
        }
        try {
            return method.invoke(this.b, objArr);
        } catch (IllegalAccessException | IllegalArgumentException | InvocationTargetException e) {
            String strValueOf = String.valueOf(method.getName());
            Log.e("CSL.RemoteClass", strValueOf.length() != 0 ? "Error invoking: ".concat(strValueOf) : new String("Error invoking: "), e);
            return null;
        }
    }

    protected abstract void a(Method[] methodArr);
}
