package com.otonoj1301.ytcar.car;

import android.content.ComponentName;
import android.content.Intent;
import android.util.Log;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class CarViewRouter {
    private static WeakReference<YTCarActivity> current = new WeakReference<>(null);

    private CarViewRouter() {
    }

    public static void register(YTCarActivity yTCarActivity) {
        current = new WeakReference<>(yTCarActivity);
    }

    public static void unregister(YTCarActivity yTCarActivity) {
        if (yTCarActivity == null || current.get() != yTCarActivity) {
            return;
        }
        current.clear();
    }

    public static boolean showCurrent() {
        YTCarActivity yTCarActivity = current.get();
        if (yTCarActivity == null) {
            return false;
        }
        try {
            yTCarActivity.startCarActivity(new Intent("android.intent.action.MAIN").setComponent(new ComponentName(yTCarActivity, (Class<?>) YTCarService.class)).addCategory("com.google.android.gms.car.category.CATEGORY_PROJECTION").addFlags(537001984));
            Log.i("YTCarRoute", "Requested existing projection view");
            return true;
        } catch (RuntimeException e) {
            Log.w("YTCarRoute", "Could not open projection view", e);
            return false;
        }
    }
}
