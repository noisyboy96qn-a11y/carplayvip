package com.otonoj1301.ytcar.core;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Objects;
import java.util.Set;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class VoiceCommand$$ExternalSyntheticRecord0 {
    public static /* synthetic */ int m(int i, int i2, int i3, Object obj, Object obj2) {
        return (((((((i * 31) + i2) * 31) + i3) * 31) + Objects.hashCode(obj)) * 31) + Objects.hashCode(obj2);
    }

    public static /* synthetic */ int m(int i, Object obj) {
        return (i * 31) + Objects.hashCode(obj);
    }

    public static /* synthetic */ int m(int i, Object obj, Object obj2) {
        return (((i * 31) + Objects.hashCode(obj)) * 31) + Objects.hashCode(obj2);
    }

    public static /* synthetic */ int m(long j, Object obj, Object obj2) {
        return (((Long.hashCode(j) * 31) + Objects.hashCode(obj)) * 31) + Objects.hashCode(obj2);
    }

    public static /* synthetic */ int m(Object obj, Object obj2) {
        return (Objects.hashCode(obj) * 31) + Objects.hashCode(obj2);
    }

    public static /* synthetic */ int m(boolean z, int i, Object obj) {
        return (((Boolean.hashCode(z) * 31) + i) * 31) + Objects.hashCode(obj);
    }

    public static /* synthetic */ int m(boolean z, boolean z2, long j, Object obj) {
        return (((((Boolean.hashCode(z) * 31) + Boolean.hashCode(z2)) * 31) + Long.hashCode(j)) * 31) + Objects.hashCode(obj);
    }

    public static /* synthetic */ int m(boolean z, boolean z2, boolean z3, boolean z4, long j, long j2, float f, Object obj) {
        return (((((((((((((Boolean.hashCode(z) * 31) + Boolean.hashCode(z2)) * 31) + Boolean.hashCode(z3)) * 31) + Boolean.hashCode(z4)) * 31) + Long.hashCode(j)) * 31) + Long.hashCode(j2)) * 31) + Float.hashCode(f)) * 31) + Objects.hashCode(obj);
    }

    public static /* synthetic */ String m(Object[] objArr, Class cls, String str) {
        String[] strArrSplit = str.length() == 0 ? new String[0] : str.split(";");
        StringBuilder sb = new StringBuilder();
        sb.append(cls.getSimpleName());
        sb.append("[");
        for (int i = 0; i < strArrSplit.length; i++) {
            sb.append(strArrSplit[i]);
            sb.append("=");
            sb.append(objArr[i]);
            if (i != strArrSplit.length - 1) {
                sb.append(", ");
            }
        }
        sb.append("]");
        return sb.toString();
    }

    public static /* synthetic */ List m(Object[] objArr) {
        ArrayList arrayList = new ArrayList(objArr.length);
        for (Object obj : objArr) {
            arrayList.add(Objects.requireNonNull(obj));
        }
        return Collections.unmodifiableList(arrayList);
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* synthetic */ Set m131m(Object[] objArr) {
        HashSet hashSet = new HashSet(objArr.length);
        for (Object obj : objArr) {
            if (!hashSet.add(Objects.requireNonNull(obj))) {
                throw new IllegalArgumentException("duplicate element: " + obj);
            }
        }
        return Collections.unmodifiableSet(hashSet);
    }

    public static /* synthetic */ boolean m(String str) {
        int length = str.length();
        int iCharCount = 0;
        while (iCharCount < length) {
            int iCodePointAt = str.codePointAt(iCharCount);
            if (!Character.isWhitespace(iCodePointAt)) {
                return false;
            }
            iCharCount += Character.charCount(iCodePointAt);
        }
        return true;
    }
}
