package com.google.a.a.a.a.a;

/* JADX INFO: loaded from: classes.dex */
final class e extends b {
    private final c a = new c();

    e() {
    }

    @Override // com.google.a.a.a.a.a.b
    public final void a(Throwable th, Throwable th2) {
        if (th2 == th) {
            throw new IllegalArgumentException("Self suppression is not allowed.", th2);
        }
        if (th2 == null) {
            throw new NullPointerException("The suppressed exception cannot be null.");
        }
        this.a.a(th, true).add(th2);
    }
}
