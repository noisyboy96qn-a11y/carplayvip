package com.google.android.apps.auto.sdk.vanagon;

import android.graphics.Bitmap;
import android.util.Log;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes.dex */
final class b implements PhoneSysUiClient.ScreenshotProvider.OnCompleteListener {
    private /* synthetic */ Object[] a;
    private /* synthetic */ a b;

    b(a aVar, Object[] objArr) {
        this.b = aVar;
        this.a = objArr;
    }

    @Override // com.google.android.apps.auto.sdk.vanagon.PhoneSysUiClient.ScreenshotProvider.OnCompleteListener
    public final void onScreenshotComplete(Bitmap bitmap) {
        try {
            this.a[0].getClass().getMethod("onScreenshotComplete", Bitmap.class).invoke(this.a[0], bitmap);
        } catch (IllegalAccessException e) {
            e = e;
            PhoneSysUiClient phoneSysUiClient = this.b.a;
            PhoneSysUiClient.a(e);
        } catch (IllegalArgumentException e2) {
            e = e2;
            PhoneSysUiClient phoneSysUiClient2 = this.b.a;
            PhoneSysUiClient.a(e);
        } catch (NoSuchMethodException unused) {
            Log.d("GH.PhoneSysUiClient", "Method is not loaded.");
        } catch (InvocationTargetException e3) {
            e = e3;
            PhoneSysUiClient phoneSysUiClient3 = this.b.a;
            PhoneSysUiClient.a(e);
        }
    }
}
