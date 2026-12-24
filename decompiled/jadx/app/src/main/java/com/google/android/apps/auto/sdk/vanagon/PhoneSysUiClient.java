package com.google.android.apps.auto.sdk.vanagon;

import android.R;
import android.app.Activity;
import android.app.UiModeManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.gms.car.g;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/* JADX INFO: loaded from: classes.dex */
public class PhoneSysUiClient {
    public static final int FACET_HOME = 1;
    public static final int FACET_MAPS = 4;
    public static final int FACET_MEDIA = 2;
    public static final int FACET_OTHER = 5;
    public static final int FACET_PHONE = 3;
    public static final int FACET_UNKNOWN = 0;
    public static String sTestOnlyPackageNameOverride;
    public static String sTestOnlySystemUIClassName;
    public static boolean sTestOnlyUseThreadClassLoader;
    private Activity a;
    private Object b;
    private Class<?> c;
    private Class<?> d;
    private Method e;
    private Method f;
    private Method g;
    private Method h;
    private Method i;
    private Method j;
    private Method k;
    private Method l;
    private Method m;
    private Method n;
    private Method o;
    private Method p;
    private Method q;
    private Method r;
    private Method s;
    private Method t;
    private Method u;
    private Method v;
    private Method w;
    private AndroidAutoStateCallback x;
    private final BroadcastReceiver y = new c(this);

    public interface AndroidAutoStateCallback {
        void onEnterPhoneMode();

        void onExitPhoneMode();
    }

    public interface ScreenshotProvider {

        public interface OnCompleteListener {
            void onScreenshotComplete(Bitmap bitmap);
        }

        void getScreenshot(OnCompleteListener onCompleteListener);
    }

    public PhoneSysUiClient(Activity activity) {
        this.a = activity;
    }

    private final ViewGroup a() {
        ViewGroup activityRootView = getActivityRootView();
        if (this.b != null) {
            throw new IllegalStateException("Install can only be called once.");
        }
        Object objB = b();
        this.b = objB;
        if (objB == null) {
            a("CarModeSysUI could not be created. fallback to regular Android system UI");
            return activityRootView;
        }
        a(this.e, true);
        return (ViewGroup) a(this.o, new Object[0]);
    }

    private final Object a(Method method, Object... objArr) {
        if (method == null) {
            Log.d("GH.PhoneSysUiClient", "Method is not loaded. no op and return null.");
            return null;
        }
        if (c()) {
            try {
                return method.invoke(this.b, objArr);
            } catch (IllegalAccessException | IllegalArgumentException | InvocationTargetException e) {
                a(e);
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static RuntimeException a(Exception exc) {
        String strValueOf = String.valueOf(exc.toString());
        Log.e("GH.PhoneSysUiClient", strValueOf.length() != 0 ? "PhoneSysUiClient failure: ".concat(strValueOf) : new String("PhoneSysUiClient failure: "));
        if (exc instanceof InvocationTargetException) {
            String strValueOf2 = String.valueOf(((InvocationTargetException) exc).getCause());
            StringBuilder sb = new StringBuilder(String.valueOf(strValueOf2).length() + 32);
            sb.append("Invocation exception caused by: ");
            sb.append(strValueOf2);
            Log.e("GH.PhoneSysUiClient", sb.toString());
        }
        String strValueOf3 = String.valueOf(exc.toString());
        throw new IllegalStateException(strValueOf3.length() != 0 ? "Fatal failure interacting with VnClient: ".concat(strValueOf3) : new String("Fatal failure interacting with VnClient: "));
    }

    private static String a(Context context) {
        String str = sTestOnlyPackageNameOverride;
        return str != null ? str : g.a(context);
    }

    private static void a(String str) {
        if (Log.isLoggable("GH.PhoneSysUiClient", 2)) {
            Log.v("GH.PhoneSysUiClient", str);
        }
    }

    private final Object b() {
        try {
            Context contextCreatePackageContext = this.a.createPackageContext(a(this.a), 3);
            ClassLoader classLoader = contextCreatePackageContext.getClassLoader();
            if (sTestOnlyUseThreadClassLoader) {
                classLoader = Thread.currentThread().getContextClassLoader();
            }
            try {
                String str = sTestOnlySystemUIClassName;
                if (str == null) {
                    str = "com.google.android.gearhead.vanagon.thirdparty.CarModeSysUI";
                }
                Class<?> clsLoadClass = classLoader.loadClass(str);
                try {
                    this.e = clsLoadClass.getMethod("onCreate", Boolean.TYPE);
                    this.f = clsLoadClass.getMethod("onDestroy", null);
                    this.g = clsLoadClass.getMethod("onStart", null);
                    this.h = clsLoadClass.getMethod("onStop", null);
                    this.i = clsLoadClass.getMethod("onResume", null);
                    this.l = clsLoadClass.getMethod("onWindowFocusChanged", Boolean.TYPE);
                    this.k = clsLoadClass.getMethod("onConfigurationChanged", Configuration.class);
                    this.j = clsLoadClass.getMethod("onPause", null);
                    this.n = clsLoadClass.getMethod("getSystemUIView", null);
                    this.o = clsLoadClass.getMethod("getAppRootViewGroup", null);
                    this.m = clsLoadClass.getMethod("setEnabled", Boolean.TYPE);
                    this.p = clsLoadClass.getMethod("setSystemUiVisibility", Integer.TYPE);
                    this.q = clsLoadClass.getMethod("showDownButton", Boolean.TYPE);
                    this.s = clsLoadClass.getMethod("showFacetNavigation", Boolean.TYPE);
                    this.t = clsLoadClass.getMethod("showFacetNavigation", Boolean.TYPE, Integer.TYPE, Integer.TYPE);
                    this.r = clsLoadClass.getMethod("setSystemUiFlagLightStatusBar", Boolean.TYPE);
                    this.u = clsLoadClass.getMethod("setPrettyImmersiveStickyTransitions", Boolean.TYPE);
                    try {
                        this.v = clsLoadClass.getMethod("suppressHomeButtonExit", Boolean.TYPE);
                        this.c = classLoader.loadClass("com.google.android.apps.auto.sdk.vanagon.PhoneSysUiClient$ScreenshotProvider");
                        this.d = classLoader.loadClass("com.google.android.apps.auto.sdk.vanagon.PhoneSysUiClient$ScreenshotProvider$OnCompleteListener");
                        this.w = clsLoadClass.getMethod("setScreenshotProvider", this.c);
                    } catch (ClassNotFoundException | NoSuchMethodException e) {
                        Log.w("GH.PhoneSysUiClient", "Optional method is not loaded.", e);
                    }
                    try {
                        return clsLoadClass.getDeclaredConstructor(Context.class, Context.class).newInstance(this.a, contextCreatePackageContext);
                    } catch (IllegalAccessException | IllegalArgumentException | InstantiationException | NoSuchMethodException | InvocationTargetException e2) {
                        Log.e("GH.PhoneSysUiClient", "Could not construct control.");
                        throw a(e2);
                    }
                } catch (Exception e3) {
                    Log.e("GH.PhoneSysUiClient", "Could not retrieve all required methods.");
                    throw a(e3);
                }
            } catch (ClassNotFoundException unused) {
                Log.e("GH.PhoneSysUiClient", "Could not find CarModeSysUI. Extremely old Android Auto?");
                return null;
            }
        } catch (PackageManager.NameNotFoundException | IllegalStateException unused2) {
            a("Android Auto package not found.");
            return null;
        }
    }

    private static void b(String str) {
        if (Log.isLoggable("GH.PhoneSysUiClient", 3)) {
            Log.d("GH.PhoneSysUiClient", str);
        }
    }

    private final boolean c() {
        if (this.b == null) {
            a("SystemUI not installed");
        }
        return this.b != null;
    }

    public static boolean isAndroidAutoRunning(Context context) {
        String str;
        if (((UiModeManager) context.getSystemService("uimode")).getCurrentModeType() == 3) {
            ResolveInfo resolveInfoResolveActivity = context.getPackageManager().resolveActivity(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.CAR_DOCK"), 0);
            if (resolveInfoResolveActivity == null || resolveInfoResolveActivity.activityInfo == null) {
                str = "No car dock app installed.";
            } else {
                String strValueOf = String.valueOf(resolveInfoResolveActivity.activityInfo.toString());
                b(strValueOf.length() != 0 ? "activityInfo: ".concat(strValueOf) : new String("activityInfo: "));
                String strValueOf2 = String.valueOf(resolveInfoResolveActivity.activityInfo.packageName);
                b(strValueOf2.length() != 0 ? "packageName: ".concat(strValueOf2) : new String("packageName: "));
                if (a(context).equals(resolveInfoResolveActivity.activityInfo.packageName)) {
                    return true;
                }
                str = "Non-vanagon car dock app installed.";
            }
            b(str);
        }
        return false;
    }

    public ViewGroup getActivityRootView() {
        return (ViewGroup) this.a.findViewById(R.id.content);
    }

    public View getSystemRoot() {
        a("getSystemRoot()");
        return (View) a(this.n, new Object[0]);
    }

    public void onConfigurationChanged(Configuration configuration) {
        a("onConfigurationChanged");
        a(this.k, configuration);
    }

    public ViewGroup onCreate(boolean z) {
        a("onCreate");
        return !z ? getActivityRootView() : a();
    }

    public void onDestroy() {
        a("onDestroy");
        a(this.f, new Object[0]);
    }

    public void onPause() {
        a("onPause");
        a(this.j, new Object[0]);
    }

    public void onResume() {
        a("onResume");
        a(this.i, new Object[0]);
    }

    public void onStart() {
        a("onStart");
        a(this.g, new Object[0]);
    }

    public void onStop() {
        a("onStop");
        a(this.h, new Object[0]);
    }

    public void onWindowFocusChanged(boolean z) {
        StringBuilder sb = new StringBuilder(27);
        sb.append("onWindowFocusChanged: ");
        sb.append(z);
        a(sb.toString());
        a(this.l, Boolean.valueOf(z));
    }

    public void setAndroidAutoStateListener(AndroidAutoStateCallback androidAutoStateCallback) {
        if (this.x == null && androidAutoStateCallback != null) {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(UiModeManager.ACTION_ENTER_CAR_MODE);
            intentFilter.addAction(UiModeManager.ACTION_EXIT_CAR_MODE);
            this.a.registerReceiver(this.y, intentFilter);
        }
        if (this.x != null && androidAutoStateCallback == null) {
            this.a.unregisterReceiver(this.y);
        }
        this.x = androidAutoStateCallback;
    }

    public void setEnabled(boolean z) {
        StringBuilder sb = new StringBuilder(17);
        sb.append("setEnabled: ");
        sb.append(z);
        a(sb.toString());
        if (!c() && z) {
            a();
        }
        if (c()) {
            a(this.m, Boolean.valueOf(z));
        }
    }

    public void setPrettyImmersiveStickyTransitions(boolean z) {
        StringBuilder sb = new StringBuilder(42);
        sb.append("setPrettyImmersiveStickyTransitions: ");
        sb.append(z);
        a(sb.toString());
        a(this.u, Boolean.valueOf(z));
    }

    public void setScreenshotProvider(ScreenshotProvider screenshotProvider) {
        String strValueOf = String.valueOf(screenshotProvider);
        StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 23);
        sb.append("setScreenshotProvider: ");
        sb.append(strValueOf);
        a(sb.toString());
        Class<?> cls = this.c;
        if (cls == null || this.d == null) {
            Log.d("GH.PhoneSysUiClient", "Method is not loaded. no op and return.");
            return;
        }
        Method method = this.w;
        ClassLoader classLoader = cls.getClassLoader();
        Class<?> cls2 = this.c;
        a(method, Proxy.newProxyInstance(classLoader, new Class[]{cls2}, new a(this, screenshotProvider)));
    }

    public void setSystemUiVisibility(int i) {
        StringBuilder sb = new StringBuilder(34);
        sb.append("setSystemUiVisibility: ");
        sb.append(i);
        a(sb.toString());
        a(this.p, Integer.valueOf(i));
    }

    public void setTintStatusBarIcons(boolean z) {
        StringBuilder sb = new StringBuilder(28);
        sb.append("setTintStatusBarIcons: ");
        sb.append(z);
        a(sb.toString());
        a(this.r, Boolean.valueOf(z));
    }

    @Deprecated
    public void showDownButton(boolean z) {
        a("showDownButton()");
        a(this.q, Boolean.valueOf(z));
    }

    @Deprecated
    public void showFacetNavigation(boolean z) {
        a("showFacetNavigation()");
        a(this.s, Boolean.valueOf(z));
    }

    @Deprecated
    public void showFacetNavigation(boolean z, int i, int i2) {
        a("showFacetNavigation()");
        a(this.t, Boolean.valueOf(z), Integer.valueOf(i), Integer.valueOf(i2));
    }

    public void suppressHomeButtonExit(boolean z) {
        StringBuilder sb = new StringBuilder(29);
        sb.append("suppressHomeButtonExit: ");
        sb.append(z);
        a(sb.toString());
        a(this.v, Boolean.valueOf(z));
    }
}
