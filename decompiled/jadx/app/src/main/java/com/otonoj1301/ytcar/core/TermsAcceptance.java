package com.otonoj1301.ytcar.core;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class TermsAcceptance {
    private static final String ACCEPTED_VERSION = "accepted_version";
    public static final int CURRENT_VERSION = 1;
    private static final String PREFERENCES = "terms_acceptance";

    private TermsAcceptance() {
    }

    public static boolean accepted(Context context) {
        return context.getSharedPreferences(PREFERENCES, 0).getInt(ACCEPTED_VERSION, 0) >= 1;
    }

    public static void accept(Context context) {
        context.getSharedPreferences(PREFERENCES, 0).edit().putInt(ACCEPTED_VERSION, 1).apply();
    }
}
