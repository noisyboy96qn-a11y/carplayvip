package com.google.android.apps.auto.sdk.service.a;

import android.graphics.Bitmap;
import com.google.android.gms.car.CarFirstPartyManager;

/* JADX INFO: loaded from: classes.dex */
final class d implements CarFirstPartyManager.ScreenshotResultCallback {
    private /* synthetic */ com.google.android.apps.auto.sdk.service.CarFirstPartyManager.ScreenshotResultCallback a;

    d(com.google.android.apps.auto.sdk.service.CarFirstPartyManager.ScreenshotResultCallback screenshotResultCallback) {
        this.a = screenshotResultCallback;
    }

    @Override // com.google.android.gms.car.CarFirstPartyManager.ScreenshotResultCallback
    public final void onScreeshotResult(Bitmap bitmap) {
        this.a.onScreenshotResult(bitmap);
    }
}
