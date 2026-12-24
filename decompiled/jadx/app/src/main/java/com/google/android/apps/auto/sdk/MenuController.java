package com.google.android.apps.auto.sdk;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.RemoteException;
import android.util.Log;
import java.util.List;
import java.util.Stack;

/* JADX INFO: loaded from: classes.dex */
public class MenuController {
    d a;
    MenuAdapter b;
    Bundle c;
    Stack<Integer> d;
    private final Context e;
    private final m f;
    private final MenuAdapterCallback g;
    private MenuAdapter h;

    abstract class a implements MenuAdapterCallback {
        private a() {
        }

        /* synthetic */ a(MenuController menuController, byte b) {
            this();
        }

        final void a() {
            try {
                MenuController.this.f.d();
            } catch (RemoteException e) {
                Log.e("CSL.MenuController", "Error showing loading indication", e);
            }
        }

        final void a(MenuAdapter menuAdapter) {
            String strValueOf = String.valueOf(menuAdapter);
            StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 21);
            sb.append("notifyDataSetChanged ");
            sb.append(strValueOf);
            Log.d("CSL.MenuController", sb.toString());
            if (menuAdapter != MenuController.this.a.a) {
                return;
            }
            try {
                MenuController.this.f.a();
            } catch (RemoteException e) {
                Log.e("CSL.MenuController", "Error notifying data set changed", e);
            }
        }

        @Override // com.google.android.apps.auto.sdk.MenuAdapterCallback
        public void activateAlphaJumpKeyboard(List<AlphaJumpKeyItem> list) {
            try {
                MenuController.this.f.a(list);
            } catch (RemoteException e) {
                Log.e("CSL.MenuController", "Error activating AlphaJumpKeyboard.", e);
            }
        }

        final void b() {
            try {
                MenuController.this.f.e();
            } catch (RemoteException e) {
                Log.e("CSL.MenuController", "Error hiding loading indicator", e);
            }
        }

        @Override // com.google.android.apps.auto.sdk.MenuAdapterCallback
        public void disableAlphaJump() {
            try {
                MenuController.this.f.g();
            } catch (RemoteException e) {
                Log.e("CSL.MenuController", "Error disabling AlphaJump.", e);
            }
        }

        @Override // com.google.android.apps.auto.sdk.MenuAdapterCallback
        public void enableAlphaJump() {
            try {
                MenuController.this.f.f();
            } catch (RemoteException e) {
                Log.e("CSL.MenuController", "Error enabling AlphaJump.", e);
            }
        }
    }

    static final class b extends MenuAdapter {
        private b() {
        }

        /* synthetic */ b(byte b) {
            this();
        }

        @Override // com.google.android.apps.auto.sdk.MenuAdapter
        public final MenuItem getMenuItem(int i) {
            return null;
        }

        @Override // com.google.android.apps.auto.sdk.MenuAdapter
        public final int getMenuItemCount() {
            return 0;
        }
    }

    final class c extends a {
        private final Handler b;

        private c(MenuController menuController) {
            super(menuController, (byte) 0);
            this.b = new Handler();
        }

        /* synthetic */ c(MenuController menuController, byte b) {
            this(menuController);
        }

        @Override // com.google.android.apps.auto.sdk.MenuAdapterCallback
        public final void hideLoadingIndicator() {
            this.b.post(new Runnable(this) { // from class: com.google.android.apps.auto.sdk.ab
                private final MenuController.c a;

                {
                    this.a = this;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    this.a.b();
                }
            });
        }

        @Override // com.google.android.apps.auto.sdk.MenuAdapterCallback
        public final void notifyDataSetChanged(final MenuAdapter menuAdapter) {
            this.b.post(new Runnable(this, menuAdapter) { // from class: com.google.android.apps.auto.sdk.y
                private final MenuController.c a;
                private final MenuAdapter b;

                {
                    this.a = this;
                    this.b = menuAdapter;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    this.a.a(this.b);
                }
            });
        }

        @Override // com.google.android.apps.auto.sdk.MenuAdapterCallback
        public final void notifyItemChanged(final MenuAdapter menuAdapter, final int i) {
            this.b.post(new Runnable(this, menuAdapter, i) { // from class: com.google.android.apps.auto.sdk.z
                private final MenuController.c a;
                private final MenuAdapter b;
                private final int c;

                {
                    this.a = this;
                    this.b = menuAdapter;
                    this.c = i;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    MenuController.c cVar = this.a;
                    MenuAdapter menuAdapter2 = this.b;
                    int i2 = this.c;
                    String strValueOf = String.valueOf(menuAdapter2);
                    StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 48);
                    sb.append("notifyItemChanged ");
                    sb.append(strValueOf);
                    sb.append(", displayPosition: ");
                    sb.append(i2);
                    Log.d("CSL.MenuController", sb.toString());
                    if (menuAdapter2 == MenuController.this.a.a) {
                        try {
                            MenuController.this.f.a(i2);
                        } catch (RemoteException e) {
                            Log.e("CSL.MenuController", "Error notifying item changed", e);
                        }
                    }
                }
            });
        }

        @Override // com.google.android.apps.auto.sdk.MenuAdapterCallback
        public final void showLoadingIndicator() {
            this.b.post(new Runnable(this) { // from class: com.google.android.apps.auto.sdk.aa
                private final MenuController.c a;

                {
                    this.a = this;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    this.a.a();
                }
            });
        }
    }

    final class d extends l {
        MenuAdapter a;

        public d(MenuAdapter menuAdapter) {
            this.a = menuAdapter;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void a(MenuAdapter menuAdapter) {
            this.a.onDetach();
            boolean z = this.a != menuAdapter;
            this.a = menuAdapter;
            menuAdapter.a(MenuController.this.c);
            this.a.onAttach(MenuController.this.g);
            if (z) {
                this.a.notifyDataSetChanged();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void b(int i) {
            if (MenuController.this.d.size() >= MenuController.this.b()) {
                CarToast.makeText(MenuController.this.e, String.format("Cannot have more than %s levels of submenu", Long.valueOf(MenuController.this.b())), 1).show();
                return;
            }
            if (this.a.a(i) == null) {
                MenuAdapter menuAdapterOnLoadSubmenu = this.a.onLoadSubmenu(i);
                MenuAdapter menuAdapter = this.a;
                if (menuAdapterOnLoadSubmenu == null) {
                    String strValueOf = String.valueOf(menuAdapter);
                    StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 52);
                    sb.append(strValueOf);
                    sb.append(" onLoadSubmenu returns null for position ");
                    sb.append(i);
                    Log.w("CSL.MenuController", sb.toString());
                    return;
                }
                menuAdapter.a(i, menuAdapterOnLoadSubmenu);
            }
            MenuAdapter menuAdapterA = this.a.a(i);
            menuAdapterA.a(this.a);
            MenuController.this.d.add(Integer.valueOf(i));
            a(menuAdapterA);
        }

        @Override // com.google.android.apps.auto.sdk.k
        public final int a() {
            return this.a.getMenuItemCount();
        }

        @Override // com.google.android.apps.auto.sdk.k
        public final MenuItem a(int i) {
            MenuItem menuItem = this.a.getMenuItem(i);
            menuItem.a(i);
            return menuItem;
        }

        @Override // com.google.android.apps.auto.sdk.k
        public final void a(Bundle bundle) {
            MenuController.this.c = bundle;
            this.a.a(MenuController.this.c);
        }

        @Override // com.google.android.apps.auto.sdk.k
        public final void a(MenuItem menuItem) {
            String strValueOf = String.valueOf(menuItem);
            StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 14);
            sb.append("onItemClicked ");
            sb.append(strValueOf);
            Log.d("CSL.MenuController", sb.toString());
            int iA = menuItem.a();
            if (menuItem.getType() == 2) {
                b(iA);
                return;
            }
            if (menuItem.getType() == 1) {
                a(iA).a(menuItem.isChecked());
            }
            this.a.onMenuItemClicked(iA);
        }

        @Override // com.google.android.apps.auto.sdk.k
        public final boolean b() {
            Log.d("CSL.MenuController", "hasParent");
            return this.a.a() != null;
        }

        @Override // com.google.android.apps.auto.sdk.k
        public final void c() {
            String strValueOf = String.valueOf(this.a.a());
            StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 21);
            sb.append("onBackClicked parent=");
            sb.append(strValueOf);
            Log.d("CSL.MenuController", sb.toString());
            if (this.a.a() == null) {
                throw new IllegalStateException("onBackClicked when there is no parent submenu");
            }
            MenuController.this.d.pop();
            a(this.a.a());
        }

        @Override // com.google.android.apps.auto.sdk.k
        public final void d() {
        }

        @Override // com.google.android.apps.auto.sdk.k
        public final void e() {
        }

        @Override // com.google.android.apps.auto.sdk.k
        public final String f() {
            return this.a.getTitle();
        }
    }

    public MenuController(Context context, m mVar) {
        this(context, mVar, true);
    }

    private MenuController(Context context, m mVar, boolean z) {
        this.c = null;
        this.d = new Stack<>();
        this.e = context;
        this.f = mVar;
        byte b2 = 0;
        this.b = new b(b2);
        this.g = new c(this, b2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final long b() {
        Bundle bundle = this.c;
        if (bundle != null) {
            return bundle.getLong("max_submenu_levels", 1000L);
        }
        return 1000L;
    }

    public final void a() {
        Log.d("CSL.MenuController", "onDrawerOpening");
        this.d.clear();
        d dVar = this.a;
        if (dVar != null) {
            dVar.a(this.h);
        }
    }

    final void a(Bundle bundle) {
        Log.d("CSL.MenuController", "onRestoreInstanceState");
        if (this.a == null) {
            Log.w("CSL.MenuController", "Root MenuAdapter is null after day/night mode Activity recreate.");
            return;
        }
        if (bundle.containsKey("com.google.android.apps.auto.sdk.MenuController.KEY_SUBMENU_PATH")) {
            for (int i : bundle.getIntArray("com.google.android.apps.auto.sdk.MenuController.KEY_SUBMENU_PATH")) {
                this.a.b(i);
            }
        }
        this.g.notifyDataSetChanged(this.a.a);
    }

    public void hideMenuButton() {
        try {
            this.f.c();
        } catch (RemoteException e) {
            Log.e("CSL.MenuController", "Error hide menu button", e);
        }
    }

    public void setRootMenuAdapter(MenuAdapter menuAdapter) {
        String strValueOf = String.valueOf(menuAdapter);
        StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 19);
        sb.append("setRootMenuAdapter ");
        sb.append(strValueOf);
        Log.d("CSL.MenuController", sb.toString());
        if (menuAdapter == null) {
            menuAdapter = this.b;
        } else {
            menuAdapter.a((MenuAdapter) null);
        }
        this.h = menuAdapter;
        Bundle bundle = this.c;
        if (bundle != null) {
            menuAdapter.a(bundle);
        }
        if (this.a == null) {
            d dVar = new d(this.b);
            this.a = dVar;
            try {
                this.f.a(dVar);
            } catch (RemoteException e) {
                Log.e("CSL.MenuController", "Error setting menu callbacks", e);
            }
        }
    }

    public void showMenuButton() {
        try {
            this.f.b();
        } catch (RemoteException e) {
            Log.e("CSL.MenuController", "Error showing menu button", e);
        }
    }
}
