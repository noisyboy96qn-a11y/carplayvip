package com.google.android.gms.car;

import android.os.Handler;
import android.os.Message;

/* JADX INFO: loaded from: classes.dex */
final class h extends Handler {
    private /* synthetic */ e a;

    h(e eVar) {
        this.a = eVar;
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        int i = message.what;
        if (i == 1) {
            if (this.a.c) {
                this.a.a(false);
            }
        } else if (i != 2) {
            super.handleMessage(message);
        } else {
            this.a.b.dispatchResume();
            this.a.b.execPendingActions();
        }
    }
}
