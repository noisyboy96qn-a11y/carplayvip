package com.google.android.apps.auto.sdk;

import android.content.Context;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.widget.Toast;

/* JADX INFO: loaded from: classes.dex */
public class CarToast {
    private CarToast() {
    }

    public static Toast makeText(Context context, int i, int i2) throws Resources.NotFoundException {
        return makeText(context, context.getResources().getText(i), i2);
    }

    public static Toast makeText(Context context, CharSequence charSequence, int i) {
        Context contextCreatePackageContext;
        if (Log.isLoggable("CSL.CarToast", 3)) {
            String strValueOf = String.valueOf(charSequence);
            StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 31);
            sb.append("makeText ");
            sb.append(strValueOf);
            sb.append(", duration ");
            sb.append(i);
            Log.d("CSL.CarToast", sb.toString());
        }
        if (context == null) {
            throw new IllegalArgumentException("Context cannot be null");
        }
        Context contextA = new ad(context).a();
        String packageName = contextA.getPackageName();
        if (contextA.getPackageName().equals(context.getPackageName())) {
            try {
                contextCreatePackageContext = context.createPackageContext("com.google.android.gms", 2);
            } catch (PackageManager.NameNotFoundException e) {
                throw new IllegalStateException("Bad package: com.google.android.gms", e);
            }
        } else {
            contextCreatePackageContext = contextA;
        }
        FrameLayout frameLayout = new FrameLayout(contextCreatePackageContext);
        frameLayout.setClipChildren(false);
        Resources resources = contextA.getResources();
        int dimensionPixelOffset = resources.getDimensionPixelOffset(resources.getIdentifier("car_toast_padding", "dimen", packageName));
        frameLayout.setPadding(dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset);
        ((TextView) ((ViewGroup) LayoutInflater.from(contextA).inflate(resources.getIdentifier("adu_toast", "layout", packageName), frameLayout)).findViewById(android.R.id.message)).setText(charSequence);
        Toast toast = new Toast(contextA);
        toast.setView(frameLayout);
        toast.setDuration(i);
        toast.setGravity(87, 0, resources.getDimensionPixelOffset(resources.getIdentifier("toast_y_offset", "dimen", packageName)));
        return toast;
    }
}
