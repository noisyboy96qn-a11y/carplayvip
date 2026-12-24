package com.otonoj1301.ytcar;

import android.content.pm.ServiceInfo;
import java.util.function.Predicate;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class MainActivity$$ExternalSyntheticLambda44 implements Predicate {
    public final /* synthetic */ String f$0;

    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        return this.f$0.equals(((ServiceInfo) obj).packageName);
    }
}
