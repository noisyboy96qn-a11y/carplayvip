package com.google.android.apps.auto.sdk.vanagon;

import android.util.Log;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
final class a implements InvocationHandler {
    final /* synthetic */ PhoneSysUiClient a;
    private /* synthetic */ PhoneSysUiClient.ScreenshotProvider b;

    a(PhoneSysUiClient phoneSysUiClient, PhoneSysUiClient.ScreenshotProvider screenshotProvider) {
        this.a = phoneSysUiClient;
        this.b = screenshotProvider;
    }

    @Override // java.lang.reflect.InvocationHandler
    public final Object invoke(Object obj, Method method, Object[] objArr) throws Throwable {
        Class<?>[] parameterTypes = method.getParameterTypes();
        if (method.getName().equals("getScreenshot") && parameterTypes.length == 1 && parameterTypes[0] == this.a.d) {
            this.b.getScreenshot(new b(this, objArr));
            return null;
        }
        String strValueOf = String.valueOf(method.getName());
        Log.e("GH.PhoneSysUiClient", strValueOf.length() != 0 ? "Could not invoke this method in screenshotProvider: ".concat(strValueOf) : new String("Could not invoke this method in screenshotProvider: "));
        return null;
    }
}
