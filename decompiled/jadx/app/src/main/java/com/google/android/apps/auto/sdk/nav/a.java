package com.google.android.apps.auto.sdk.nav;

import android.os.Handler;
import java.util.ArrayDeque;
import java.util.Queue;

/* JADX INFO: loaded from: classes.dex */
final class a {
    private final Queue<Runnable> a = new ArrayDeque();
    private final Handler b;

    a(Handler handler) {
        this.b = handler;
    }

    final void a() {
        synchronized (this) {
            while (this.a.size() > 0) {
                Runnable runnableRemove = this.a.remove();
                runnableRemove.run();
                this.b.removeCallbacks(runnableRemove);
            }
        }
    }

    final void a(Runnable runnable) {
        synchronized (this) {
            this.a.add(runnable);
            this.b.post(new Runnable(this) { // from class: com.google.android.apps.auto.sdk.nav.b
                private final a a;

                {
                    this.a = this;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    this.a.b();
                }
            });
        }
    }

    final /* synthetic */ void b() {
        synchronized (this) {
            Runnable runnablePoll = this.a.poll();
            if (runnablePoll != null) {
                runnablePoll.run();
            }
        }
    }
}
