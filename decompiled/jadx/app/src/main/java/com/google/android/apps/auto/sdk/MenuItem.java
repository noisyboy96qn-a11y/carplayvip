package com.google.android.apps.auto.sdk;

import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Log;
import android.widget.RemoteViews;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* JADX INFO: loaded from: classes.dex */
public class MenuItem extends a {
    public static final Parcelable.Creator<MenuItem> CREATOR = new b(MenuItem.class);
    private int a = -1;
    private int b;
    private Bundle c;
    private CharSequence d;
    private CharSequence e;
    private int f;
    private int g;
    private Bitmap h;
    private Uri i;
    private int j;
    private int k;
    private boolean l;
    private boolean m;
    private boolean n;
    private RemoteViews o;
    private char p;

    public static class Builder {
        private MenuItem a;

        public Builder() {
            this.a = new MenuItem();
        }

        public Builder(MenuItem menuItem) {
            Bundle bundle = new Bundle();
            menuItem.writeToBundle(bundle);
            MenuItem menuItem2 = new MenuItem();
            this.a = menuItem2;
            menuItem2.readFromBundle(bundle);
        }

        public MenuItem build() {
            if (TextUtils.isEmpty(this.a.d)) {
                Log.w("CSL.MenuItem", "MenuItem title should be non-empty");
            }
            if (this.a.b != 1 && this.a.n) {
                throw new IllegalArgumentException("MenuItem is not a checkbox type but is checked");
            }
            if (this.a.b != 3 && this.a.o != null) {
                throw new IllegalArgumentException("The menu is not a special view, but has remote views");
            }
            int i = this.a.getIconBitmap() != null ? 1 : 0;
            if ((this.a.getIconResId() != 0 ? 1 : 0) + i + (this.a.b() != null ? 1 : 0) > 1) {
                throw new IllegalArgumentException("Cannot set multiple icon types.");
            }
            if (this.a.j == 0 || this.a.b == 0) {
                return this.a;
            }
            throw new IllegalArgumentException("Cannot set right icon on non ITEM types.");
        }

        public Builder setChecked(boolean z) {
            this.a.n = z;
            return this;
        }

        public Builder setExtras(Bundle bundle) {
            this.a.c = bundle;
            return this;
        }

        public Builder setIconBitmap(Bitmap bitmap) {
            this.a.h = bitmap;
            return this;
        }

        public Builder setIconResId(int i) {
            this.a.f = i;
            return this;
        }

        public Builder setSubtitle(CharSequence charSequence) {
            this.a.e = charSequence;
            return this;
        }

        public Builder setTitle(CharSequence charSequence) {
            this.a.d = charSequence;
            return this;
        }

        public Builder setType(int i) {
            this.a.b = i;
            return this;
        }
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface Type {
        public static final int CHECKBOX = 1;
        public static final int ITEM = 0;
        public static final int SUBMENU = 2;
    }

    MenuItem() {
    }

    public final int a() {
        return this.a;
    }

    final void a(int i) {
        this.a = i;
    }

    final void a(boolean z) {
        if (this.b != 1) {
            throw new IllegalArgumentException("MenuItem is not a checkbox type");
        }
        this.n = z;
    }

    public final Uri b() {
        return this.i;
    }

    public Bundle getExtras() {
        return this.c;
    }

    public Bitmap getIconBitmap() {
        return this.h;
    }

    public int getIconResId() {
        return this.f;
    }

    public CharSequence getSubtitle() {
        return this.e;
    }

    public CharSequence getTitle() {
        return this.d;
    }

    public int getType() {
        return this.b;
    }

    public boolean isChecked() {
        return this.n;
    }

    @Override // com.google.android.apps.auto.sdk.a
    protected void readFromBundle(Bundle bundle) {
        this.a = bundle.getInt("position", -2);
        this.b = bundle.getInt("type");
        this.c = bundle.getBundle("extras");
        CharSequence charSequence = bundle.getCharSequence("title");
        this.d = charSequence;
        if (charSequence != null) {
            this.d = charSequence.toString();
        }
        CharSequence charSequence2 = bundle.getCharSequence("subtitle");
        this.e = charSequence2;
        if (charSequence2 != null) {
            this.e = charSequence2.toString();
        }
        this.f = bundle.getInt("icon_res_id");
        this.l = bundle.containsKey("has_icon_tint_color") ? bundle.getBoolean("has_icon_tint_color") : bundle.containsKey("icon_tint_color");
        this.g = bundle.getInt("icon_tint_color");
        this.h = (Bitmap) bundle.getParcelable("icon_bitmap_id");
        this.i = (Uri) bundle.getParcelable("icon_uri");
        this.j = bundle.getInt("right_icon_uri_res_id");
        this.m = bundle.containsKey("has_right_icon_tint_color") ? bundle.getBoolean("has_right_icon_tint_color") : bundle.containsKey("right_icon_tint_color");
        this.k = bundle.getInt("right_icon_tint_color");
        this.n = bundle.getBoolean("is_checked");
        this.o = (RemoteViews) bundle.getParcelable("remote_views");
        this.p = bundle.getChar("normalized_title_initial");
    }

    @Override // com.google.android.apps.auto.sdk.a
    public String toString() {
        return "[MenuItem " + this.a + ", type " + this.b + ", extras " + this.c + ", title " + this.d + ", subtitle " + this.e + ", iconResId " + this.f + ", hasIconTintColor" + this.l + ", iconTintColor " + this.g + ", iconBitmap " + this.h + ", iconUri " + this.i + ", rightIconResId " + this.j + ", hasRightIconTintColor" + this.m + ", rightIconTintColor " + this.k + ", isChecked " + this.n + ", remoteViews " + this.o + ", normalizedTitleInitial " + this.p + "]";
    }

    @Override // com.google.android.apps.auto.sdk.a
    protected void writeToBundle(Bundle bundle) {
        bundle.putInt("position", this.a);
        bundle.putInt("type", this.b);
        bundle.putBundle("extras", this.c);
        bundle.putCharSequence("title", this.d);
        bundle.putCharSequence("subtitle", this.e);
        bundle.putInt("icon_res_id", this.f);
        bundle.putBoolean("has_icon_tint_color", this.l);
        bundle.putInt("icon_tint_color", this.g);
        bundle.putParcelable("icon_bitmap_id", this.h);
        bundle.putParcelable("icon_uri", this.i);
        bundle.putInt("right_icon_uri_res_id", this.j);
        bundle.putBoolean("has_right_icon_tint_color", this.m);
        bundle.putInt("right_icon_tint_color", this.k);
        bundle.putBoolean("is_checked", this.n);
        bundle.putParcelable("remote_views", this.o);
        bundle.putChar("normalized_title_initial", this.p);
    }
}
