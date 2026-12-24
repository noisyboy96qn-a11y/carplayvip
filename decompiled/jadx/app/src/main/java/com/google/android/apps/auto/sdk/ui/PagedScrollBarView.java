package com.google.android.apps.auto.sdk.ui;

import android.content.Context;
import android.graphics.PorterDuff;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.Interpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.core.content.ContextCompat;

/* JADX INFO: loaded from: classes.dex */
public class PagedScrollBarView extends FrameLayout implements View.OnClickListener, View.OnLongClickListener {
    private int a;
    private final ImageView b;
    private final ImageView c;
    private final ImageView d;
    private final View e;
    private final Interpolator f;
    private final int g;
    private final int h;
    private PaginationListener i;

    public interface PaginationListener {
        public static final int PAGE_DOWN = 1;
        public static final int PAGE_UP = 0;

        void onPaginate(int i);
    }

    public PagedScrollBarView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 0);
    }

    public PagedScrollBarView(Context context, AttributeSet attributeSet, int i) {
        this(context, attributeSet, i, 0);
    }

    public PagedScrollBarView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        this.f = new AccelerateDecelerateInterpolator();
        ((LayoutInflater) context.getSystemService("layout_inflater")).inflate(R.layout.car_paged_scrollbar_buttons, (ViewGroup) this, true);
        ImageView imageView = (ImageView) findViewById(R.id.page_up);
        this.b = imageView;
        imageView.setOnClickListener(this);
        imageView.setOnLongClickListener(this);
        ImageView imageView2 = (ImageView) findViewById(R.id.page_down);
        this.c = imageView2;
        imageView2.setOnClickListener(this);
        imageView2.setOnLongClickListener(this);
        this.d = (ImageView) findViewById(R.id.scrollbar_thumb);
        this.e = findViewById(R.id.filler);
        this.g = getResources().getDimensionPixelSize(R.dimen.min_thumb_height);
        this.h = getResources().getDimensionPixelSize(R.dimen.max_thumb_height);
        if (context.getResources().getBoolean(R.bool.car_true_for_touch)) {
            return;
        }
        imageView.setVisibility(8);
        imageView2.setVisibility(8);
    }

    private final void a(View view) {
        PaginationListener paginationListener = this.i;
        if (paginationListener == null) {
            return;
        }
        paginationListener.onPaginate(view.getId() == R.id.page_up ? 0 : 1);
    }

    public boolean isDownEnabled() {
        return this.c.isEnabled();
    }

    public boolean isDownPressed() {
        return this.c.isPressed();
    }

    public boolean isUpPressed() {
        return this.b.isPressed();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        a(view);
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        a(view);
        return true;
    }

    @Deprecated
    public void setAutoDayNightMode() {
        setDayNightStyle(0);
    }

    @Deprecated
    public void setDarkMode() {
        setDayNightStyle(3);
    }

    public void setDayNightStyle(int i) {
        int color;
        int color2;
        int i2;
        this.a = i;
        if (i == 0) {
            color = ContextCompat.getColor(getContext(), R.color.car_tint);
            color2 = ContextCompat.getColor(getContext(), R.color.car_scrollbar_thumb);
            i2 = R.drawable.car_pagination_background;
        } else if (i == 1) {
            color = ContextCompat.getColor(getContext(), R.color.car_tint_inverse);
            color2 = ContextCompat.getColor(getContext(), R.color.car_scrollbar_thumb_inverse);
            i2 = R.drawable.car_pagination_background_inverse;
        } else if (i == 2) {
            color = ContextCompat.getColor(getContext(), R.color.car_tint_night);
            color2 = ContextCompat.getColor(getContext(), R.color.car_scrollbar_thumb_night);
            i2 = R.drawable.car_pagination_background_night;
        } else {
            if (i != 3) {
                StringBuilder sb = new StringBuilder(34);
                sb.append("Unknown DayNightStyle: ");
                sb.append(i);
                throw new IllegalArgumentException(sb.toString());
            }
            color = ContextCompat.getColor(getContext(), R.color.car_tint_day);
            color2 = ContextCompat.getColor(getContext(), R.color.car_scrollbar_thumb_day);
            i2 = R.drawable.car_pagination_background_day;
        }
        this.d.setBackgroundColor(color2);
        this.b.setColorFilter(color, PorterDuff.Mode.SRC_IN);
        this.b.setBackgroundResource(i2);
        this.c.setColorFilter(color, PorterDuff.Mode.SRC_IN);
        this.c.setBackgroundResource(i2);
    }

    public void setDownEnabled(boolean z) {
        this.c.setEnabled(z);
        this.c.setAlpha(z ? 1.0f : 0.2f);
    }

    @Deprecated
    public void setLightMode() {
        setDayNightStyle(2);
    }

    public void setPaginationListener(PaginationListener paginationListener) {
        this.i = paginationListener;
    }

    public void setParameters(int i, int i2, int i3, boolean z) {
        int height = (this.e.getHeight() - this.e.getPaddingTop()) - this.e.getPaddingBottom();
        int iMax = Math.max(Math.min((i3 * height) / i, this.h), this.g);
        int i4 = height - iMax;
        if (isDownEnabled()) {
            i4 = (i4 * i2) / i;
        }
        ViewGroup.LayoutParams layoutParams = this.d.getLayoutParams();
        if (layoutParams.height != iMax) {
            layoutParams.height = iMax;
            this.d.requestLayout();
        }
        this.d.animate().y(i4).setDuration(z ? 200 : 0).setInterpolator(this.f).start();
    }

    public void setUpEnabled(boolean z) {
        this.b.setEnabled(z);
        this.b.setAlpha(z ? 1.0f : 0.2f);
    }
}
