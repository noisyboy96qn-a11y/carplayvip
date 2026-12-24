package com.google.android.apps.auto.sdk;

import android.os.RemoteException;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class DrawerController {
    private final e a;
    private MenuController b;
    private DrawerCallback c;

    final class a extends d {
        private a() {
        }

        /* synthetic */ a(DrawerController drawerController, byte b) {
            this();
        }

        @Override // com.google.android.apps.auto.sdk.c
        public final void a() {
            if (DrawerController.this.c != null) {
                DrawerController.this.c.onDrawerOpened();
            }
        }

        @Override // com.google.android.apps.auto.sdk.c
        public final void b() {
            DrawerController.this.b.a();
            if (DrawerController.this.c != null) {
                DrawerController.this.c.onDrawerOpening();
            }
        }

        @Override // com.google.android.apps.auto.sdk.c
        public final void c() {
            MenuController menuController = DrawerController.this.b;
            Log.d("CSL.MenuController", "onDrawerClosed");
            menuController.d.clear();
            if (menuController.a != null) {
                menuController.a.a(menuController.b);
            }
            if (DrawerController.this.c != null) {
                DrawerController.this.c.onDrawerClosed();
            }
        }

        @Override // com.google.android.apps.auto.sdk.c
        public final void d() {
            if (DrawerController.this.c != null) {
                DrawerController.this.c.onDrawerClosing();
            }
        }
    }

    DrawerController(e eVar, MenuController menuController) {
        this.a = eVar;
        this.b = menuController;
        try {
            eVar.a(new a(this, (byte) 0));
        } catch (RemoteException e) {
            Log.e("CSL.DrawerController", "Error setting DrawerCallbacks", e);
        }
    }

    public void closeDrawer() {
        Log.d("CSL.DrawerController", "closeDrawer");
        try {
            this.a.d();
        } catch (RemoteException e) {
            Log.e("CSL.DrawerController", "Error closing title", e);
        }
    }

    public boolean isDrawerOpen() {
        Log.d("CSL.DrawerController", "isDrawerOpen");
        try {
            return this.a.a();
        } catch (RemoteException e) {
            Log.e("CSL.DrawerController", "Error querying drawer visibility", e);
            return false;
        }
    }

    public boolean isDrawerVisible() {
        Log.d("CSL.DrawerController", "isDrawerVisible");
        try {
            return this.a.b();
        } catch (RemoteException e) {
            Log.e("CSL.DrawerController", "Error querying drawer visibility state", e);
            return false;
        }
    }

    public void openDrawer() {
        Log.d("CSL.DrawerController", "openDrawer");
        try {
            this.a.c();
        } catch (RemoteException e) {
            Log.e("CSL.DrawerController", "Error opening drawer", e);
        }
    }

    public void setDrawerCallback(DrawerCallback drawerCallback) {
        this.c = drawerCallback;
    }

    public void setScrimColor(int i) {
        StringBuilder sb = new StringBuilder(25);
        sb.append("setScrimColor ");
        sb.append(i);
        Log.d("CSL.DrawerController", sb.toString());
        try {
            this.a.a(i);
        } catch (RemoteException e) {
            Log.e("CSL.DrawerController", "Error setting scrim color", e);
        }
    }
}
