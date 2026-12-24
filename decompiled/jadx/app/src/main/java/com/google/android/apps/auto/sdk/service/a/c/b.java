package com.google.android.apps.auto.sdk.service.a.c;

import com.google.android.apps.auto.sdk.service.a.c.a;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class b<L, P extends a<L>> {
    public final Map<L, P> a = new HashMap();
    public final Map<Object, c<L, P>> b = Collections.synchronizedMap(new HashMap());
    private final d<L, P> c;

    public b(d<L, P> dVar) {
        this.c = dVar;
    }

    public final P a(L l) {
        P p;
        synchronized (this.b) {
            Iterator<c<L, P>> it = this.b.values().iterator();
            p = null;
            while (it.hasNext()) {
                c<L, P> next = it.next();
                a aVarA = next.a(l);
                if (next.a()) {
                    it.remove();
                }
                p = (P) aVarA;
            }
            this.a.remove(l);
        }
        return p;
    }

    public final P a(Object obj, L l) {
        P p;
        synchronized (this.b) {
            c<L, P> cVar = this.b.get(obj);
            if (cVar == null) {
                cVar = new c<>(this.c);
                this.b.put(obj, cVar);
            }
            p = this.a.get(l);
            if (p == null) {
                p = (P) this.c.a(l);
                this.a.put(l, p);
            }
            cVar.a.add(p);
        }
        return p;
    }

    public final P b(Object obj, L l) {
        P p;
        synchronized (this.b) {
            c<L, P> cVar = this.b.get(obj);
            a aVar = null;
            if (cVar != null) {
                p = (P) cVar.a(l);
                if (cVar.a()) {
                    this.b.remove(obj);
                }
            } else {
                p = null;
            }
            synchronized (this.b) {
                Iterator<c<L, P>> it = this.b.values().iterator();
                while (it.hasNext()) {
                    a aVarB = it.next().b(l);
                    if (aVarB != null) {
                        aVar = aVarB;
                        break;
                    }
                }
                if (aVar == null) {
                    this.a.remove(l);
                }
            }
        }
        return p;
    }
}
