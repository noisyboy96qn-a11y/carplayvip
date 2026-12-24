package com.otonoj1301.ytcar.core;

/* JADX INFO: loaded from: classes.dex */
public final class PositionRestore {
    private long lastAttempt = -1;
    private long position;
    private String url;

    public void arm(String str, long j) {
        this.url = str;
        this.position = Math.max(0L, j);
        this.lastAttempt = -1L;
    }

    public void cancel() {
        this.url = null;
        this.position = 0L;
        this.lastAttempt = -1L;
    }

    public boolean pending() {
        return this.url != null && this.position > 0;
    }

    public long next(String str, long j, long j2, boolean z, boolean z2, long j3) {
        if (!pending()) {
            return -1L;
        }
        if (!this.url.equals(str)) {
            cancel();
            return -1L;
        }
        if (!z2 && z) {
            long j4 = this.position;
            if (j2 >= j4) {
                if (Math.abs(j - j4) <= 1500) {
                    cancel();
                    return -1L;
                }
                long j5 = this.lastAttempt;
                if (j5 >= 0 && j3 - j5 < 1500) {
                    return -1L;
                }
                this.lastAttempt = j3;
                return this.position;
            }
        }
        return -1L;
    }
}
