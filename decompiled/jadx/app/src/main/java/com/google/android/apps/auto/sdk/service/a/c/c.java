package com.google.android.apps.auto.sdk.service.a.c;

import com.google.android.apps.auto.sdk.service.a.c.a;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class c<L, P extends a<L>> {
    final Set<P> a = Collections.synchronizedSet(new HashSet());

    public c(d<L, P> dVar) {
    }

    public final P a(L l) {
        P p;
        synchronized (this.a) {
            p = (P) b(l);
            if (p != null) {
                this.a.remove(p);
            }
        }
        return p;
    }

    protected final boolean a() {
        return this.a.isEmpty();
    }

    protected final P b(L l) {
        for (P p : this.a) {
            if (p.a() == l) {
                return p;
            }
        }
        return null;
    }
}
