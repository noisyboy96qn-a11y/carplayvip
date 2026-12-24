package com.google.android.apps.auto.sdk.notification;

import android.app.Notification;
import android.content.Intent;
import android.graphics.Bitmap;
import android.os.Bundle;
import android.text.TextUtils;
import androidx.core.app.NotificationCompat;

/* JADX INFO: loaded from: classes.dex */
public class CarNotificationExtender implements NotificationCompat.Extender {
    private boolean a;
    private Long b;
    private CharSequence c;
    private CharSequence d;
    private Bitmap e;
    private int f;
    private Intent g;
    private int h;
    private int i;
    private boolean j;

    public static class Builder {
        private final CarNotificationExtender a = new CarNotificationExtender((byte) 0);

        public CarNotificationExtender build() {
            if (TextUtils.isEmpty(this.a.c)) {
                throw new IllegalArgumentException("A title is required.");
            }
            if (this.a.f == 0) {
                throw new IllegalArgumentException("An action icon is required");
            }
            if (this.a.j && this.a.e == null) {
                throw new IllegalArgumentException("A thumbnail icon is required for heads up notification.");
            }
            return this.a;
        }

        public Builder setActionIconResId(int i) {
            this.a.f = i;
            return this;
        }

        public Builder setActionIntent(Intent intent) {
            this.a.g = intent;
            return this;
        }

        public Builder setBackgroundColor(int i) {
            this.a.h = i;
            return this;
        }

        public Builder setContentId(long j) {
            this.a.b = Long.valueOf(j);
            return this;
        }

        public Builder setNightBackgroundColor(int i) {
            this.a.i = i;
            return this;
        }

        public Builder setShouldShowAsHeadsUp(boolean z) {
            this.a.j = z;
            return this;
        }

        public Builder setSubtitle(CharSequence charSequence) {
            this.a.d = charSequence;
            return this;
        }

        public Builder setThumbnail(Bitmap bitmap) {
            this.a.e = bitmap;
            return this;
        }

        public Builder setTitle(CharSequence charSequence) {
            this.a.c = charSequence;
            return this;
        }
    }

    private CarNotificationExtender() {
        this.h = 0;
        this.i = 0;
    }

    /* synthetic */ CarNotificationExtender(byte b) {
        this();
    }

    public CarNotificationExtender(Notification notification) {
        this.h = 0;
        this.i = 0;
        Bundle bundle = NotificationCompat.getExtras(notification) == null ? null : NotificationCompat.getExtras(notification).getBundle("android.car.EXTENSIONS");
        if (bundle != null) {
            this.a = bundle.getBoolean("com.google.android.gms.car.support.CarNotificationExtender.EXTENDED");
            this.b = (Long) bundle.getSerializable("content_id");
            this.c = bundle.getCharSequence(NotificationCompat.EXTRA_TITLE);
            this.d = bundle.getCharSequence("subtitle");
            this.e = (Bitmap) bundle.getParcelable("thumbnail");
            this.f = bundle.getInt("action_icon");
            this.g = (Intent) bundle.getParcelable("content_intent");
            this.h = bundle.getInt("app_color", 0);
            this.i = bundle.getInt("app_night_color", 0);
            this.j = bundle.getBoolean("heads_up_visibility");
        }
    }

    @Override // androidx.core.app.NotificationCompat.Extender
    public NotificationCompat.Builder extend(NotificationCompat.Builder builder) {
        Bundle bundle = new Bundle();
        bundle.putBoolean("com.google.android.gms.car.support.CarNotificationExtender.EXTENDED", true);
        bundle.putSerializable("content_id", this.b);
        bundle.putCharSequence(NotificationCompat.EXTRA_TITLE, this.c);
        bundle.putCharSequence("subtitle", this.d);
        bundle.putParcelable("thumbnail", this.e);
        bundle.putInt("action_icon", this.f);
        bundle.putParcelable("content_intent", this.g);
        bundle.putInt("app_color", this.h);
        bundle.putInt("app_night_color", this.i);
        bundle.putBoolean("heads_up_visibility", this.j);
        builder.getExtras().putBundle("android.car.EXTENSIONS", bundle);
        return builder;
    }

    public int getActionIconResId() {
        return this.f;
    }

    public Intent getActionIntent() {
        return this.g;
    }

    public int getBackgroundColor() {
        return this.h;
    }

    public Long getContentId() {
        return this.b;
    }

    public int getNightBackgroundColor() {
        return this.i;
    }

    public boolean getShouldShowAsHeadsUp() {
        return this.j;
    }

    public CharSequence getSubtitle() {
        return this.d;
    }

    public Bitmap getThumbnail() {
        return this.e;
    }

    public CharSequence getTitle() {
        return this.c;
    }

    public boolean isExtended() {
        return this.a;
    }
}
