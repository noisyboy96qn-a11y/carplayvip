package com.google.android.apps.auto.sdk.vanagon;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/* JADX INFO: loaded from: classes.dex */
final class c extends BroadcastReceiver {
    private /* synthetic */ PhoneSysUiClient a;

    c(PhoneSysUiClient phoneSysUiClient) {
        this.a = phoneSysUiClient;
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        if (this.a.x != null) {
            boolean zIsAndroidAutoRunning = PhoneSysUiClient.isAndroidAutoRunning(context);
            PhoneSysUiClient.AndroidAutoStateCallback androidAutoStateCallback = this.a.x;
            if (zIsAndroidAutoRunning) {
                androidAutoStateCallback.onEnterPhoneMode();
            } else {
                androidAutoStateCallback.onExitPhoneMode();
            }
        }
    }
}
