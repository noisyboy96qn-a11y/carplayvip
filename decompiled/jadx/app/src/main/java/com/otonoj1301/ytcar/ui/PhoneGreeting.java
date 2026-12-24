package com.otonoj1301.ytcar.ui;

import com.otonoj1301.ytcar.R;

/* JADX INFO: loaded from: classes.dex */
public final class PhoneGreeting {
    private PhoneGreeting() {
    }

    public static int forHour(int i) {
        if (i >= 5 && i < 11) {
            return R.string.phone_greeting_morning;
        }
        if (i >= 11 && i < 13) {
            return R.string.phone_greeting_noon;
        }
        if (i >= 13 && i < 18) {
            return R.string.phone_greeting_afternoon;
        }
        if (i >= 18 && i < 22) {
            return R.string.phone_greeting_evening;
        }
        return R.string.phone_greeting_night;
    }
}
