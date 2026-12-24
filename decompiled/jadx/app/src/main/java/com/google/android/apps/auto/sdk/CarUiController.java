package com.google.android.apps.auto.sdk;

import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import com.google.android.gms.car.CarInfoManager;
import com.google.android.gms.car.input.InputManager;
import java.lang.annotation.Annotation;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;

/* JADX INFO: loaded from: classes.dex */
public class CarUiController extends ac {
    private StatusBarController b;
    private DrawerController c;
    private MenuController d;
    private SearchController e;
    private int f;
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

    public CarUiController(ad adVar, InputManager inputManager, LayoutInflater.Factory factory, CarInfoManager.CarInfo carInfo) {
        t uVar;
        m nVar;
        e fVar;
        i jVar;
        super(adVar, "com.google.android.gearhead.appdecor.CarUiEntry", adVar.b(), adVar.a(), factory);
        this.f = ((Integer) a(this.m, new Object[0])).intValue();
        IBinder iBinder = (IBinder) a(this.p, new Object[0]);
        q sVar = null;
        if (iBinder == null) {
            uVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.apps.auto.sdk.IStatusBarController");
            uVar = iInterfaceQueryLocalInterface instanceof t ? (t) iInterfaceQueryLocalInterface : new u(iBinder);
        }
        this.b = new StatusBarController(uVar, carInfo);
        IBinder iBinder2 = (IBinder) a(this.r, new Object[0]);
        if (iBinder2 == null) {
            nVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface2 = iBinder2.queryLocalInterface("com.google.android.apps.auto.sdk.IMenuController");
            nVar = iInterfaceQueryLocalInterface2 instanceof m ? (m) iInterfaceQueryLocalInterface2 : new n(iBinder2);
        }
        this.d = new MenuController(adVar.b(), nVar);
        IBinder iBinder3 = (IBinder) a(this.q, new Object[0]);
        if (iBinder3 == null) {
            fVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface3 = iBinder3.queryLocalInterface("com.google.android.apps.auto.sdk.IDrawerController");
            fVar = iInterfaceQueryLocalInterface3 instanceof e ? (e) iInterfaceQueryLocalInterface3 : new f(iBinder3);
        }
        this.c = new DrawerController(fVar, this.d);
        IBinder iBinder4 = (IBinder) a(this.s, new Object[0]);
        if (iBinder4 == null) {
            jVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface4 = iBinder4.queryLocalInterface("com.google.android.apps.auto.sdk.IImeController");
            jVar = iInterfaceQueryLocalInterface4 instanceof i ? (i) iInterfaceQueryLocalInterface4 : new j(iBinder4);
        }
        new v(jVar, inputManager, this);
        IBinder iBinder5 = (IBinder) a(this.t, new Object[0]);
        if (iBinder5 != null) {
            IInterface iInterfaceQueryLocalInterface5 = iBinder5.queryLocalInterface("com.google.android.apps.auto.sdk.ISearchController");
            sVar = iInterfaceQueryLocalInterface5 instanceof q ? (q) iInterfaceQueryLocalInterface5 : new s(iBinder5);
        }
        this.e = new SearchController(sVar);
    }

    final InputConnection a(EditorInfo editorInfo) {
        return (InputConnection) a(this.u, editorInfo);
    }

    public final void a() {
        a(this.g, new Object[0]);
    }

    public final void a(Intent intent) {
        a(this.o, intent);
    }

    public final void a(Configuration configuration) {
        a(this.l, configuration);
    }

    public final void a(Bundle bundle) {
        a(this.j, bundle);
        this.d.a(bundle);
    }

    final void a(IBinder iBinder) {
        a(this.i, iBinder);
    }

    @Override // com.google.android.apps.auto.sdk.ac
    protected final void a(Method[] methodArr) {
        Log.d("CSL.CarUiController", String.format("Initializing %s", this.a));
        for (Method method : methodArr) {
            if (Modifier.isPublic(method.getModifiers())) {
                String name = method.getName();
                name.hashCode();
                switch (name) {
                    case "startCarActivity":
                        this.o = method;
                        break;
                    case "onSaveInstanceState":
                        this.k = method;
                        break;
                    case "onStart":
                        this.g = method;
                        break;
                    case "onRestoreInstanceState":
                        this.j = method;
                        break;
                    case "onStop":
                        this.h = method;
                        break;
                    case "requestXRayScan":
                        this.i = method;
                        break;
                    case "getMenuController":
                        this.r = method;
                        break;
                    case "getDrawerController":
                        this.q = method;
                        break;
                    case "getImeController":
                        this.s = method;
                        break;
                    case "getContentContainerId":
                        this.m = method;
                        break;
                    case "getAppLayout":
                        this.n = method;
                        break;
                    case "getSearchController":
                        this.t = method;
                        break;
                    case "onConfigurationChanged":
                        this.l = method;
                        break;
                    case "getStatusBarController":
                        this.p = method;
                        break;
                    case "createInputConnection":
                        this.u = method;
                        break;
                    default:
                        Log.w("CSL.CarUiController", String.format("Unmapped public method %s", method.getName()));
                        Log.d("CSL.CarUiController", String.format("Annotations for %s", method.getName()));
                        for (Annotation annotation : method.getAnnotations()) {
                            Log.d("CSL.CarUiController", annotation.toString());
                        }
                        break;
                }
            }
        }
    }

    public final void b() {
        a(this.h, new Object[0]);
    }

    public final void b(Bundle bundle) {
        a(this.k, bundle);
        MenuController menuController = this.d;
        int[] iArr = new int[menuController.d.size()];
        for (int i = 0; i < menuController.d.size(); i++) {
            iArr[i] = menuController.d.get(i).intValue();
        }
        bundle.putIntArray("com.google.android.apps.auto.sdk.MenuController.KEY_SUBMENU_PATH", iArr);
    }

    public final int c() {
        return this.f;
    }

    public final View d() {
        return (View) a(this.n, new Object[0]);
    }

    public DrawerController getDrawerController() {
        return this.c;
    }

    public MenuController getMenuController() {
        return this.d;
    }

    public SearchController getSearchController() {
        return this.e;
    }

    public StatusBarController getStatusBarController() {
        return this.b;
    }
}
