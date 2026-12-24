package com.google.android.apps.auto.sdk.ui;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.animation.DecelerateInterpolator;

/* JADX INFO: loaded from: classes.dex */
public class FabDrawable extends Drawable {
    private final int a;
    private final int b;
    private final Paint c;
    private final Paint d;
    private final ValueAnimator e;
    private boolean f;
    private int g;
    private int h;
    private Outline i;

    public FabDrawable(int i, int i2, int i3) {
        this.c = new Paint(1);
        this.d = new Paint(1);
        if (i < 0) {
            throw new IllegalArgumentException("Fab growth must be >= 0.");
        }
        if (i > i2) {
            throw new IllegalArgumentException("Fab growth must be <= strokeWidth.");
        }
        if (i2 < 0) {
            throw new IllegalArgumentException("Stroke width must be >= 0.");
        }
        this.a = i;
        this.b = i2;
        ValueAnimator duration = ValueAnimator.ofFloat(0.0f, 1.0f).setDuration(i3);
        this.e = duration;
        duration.setInterpolator(new DecelerateInterpolator());
        duration.addUpdateListener(new c(this));
    }

    public FabDrawable(Context context) {
        this(context.getResources().getDimensionPixelSize(R.dimen.car_fab_focused_growth), context.getResources().getDimensionPixelSize(R.dimen.car_fab_focused_stroke_width), context.getResources().getInteger(R.integer.car_fab_animation_duration));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void a() {
        int iMin = (Math.min(getBounds().width(), getBounds().height()) / 2) - this.b;
        float animatedFraction = this.e.getAnimatedFraction();
        float f = iMin;
        this.h = (int) ((this.b * animatedFraction) + f);
        this.g = (int) (f + (animatedFraction * this.a));
        b();
        invalidateSelf();
    }

    private final void b() {
        int iWidth = getBounds().width() / 2;
        int iHeight = getBounds().height() / 2;
        Outline outline = this.i;
        if (outline != null) {
            int i = this.h;
            outline.setRoundRect(iWidth - i, iHeight - i, iWidth + i, iHeight + i, i);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        float width = canvas.getWidth() / 2;
        float height = canvas.getHeight() / 2;
        canvas.drawCircle(width, height, this.h, this.d);
        canvas.drawCircle(width, height, this.g, this.c);
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -1;
    }

    @Override // android.graphics.drawable.Drawable
    public void getOutline(Outline outline) {
        this.i = outline;
        b();
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        a();
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] iArr) {
        boolean zOnStateChange = super.onStateChange(iArr);
        boolean z = false;
        boolean z2 = false;
        for (int i : iArr) {
            if (i == 16842908) {
                z = true;
            }
            if (i == 16842919) {
                z2 = true;
            }
        }
        if ((z || z2) && this.f) {
            this.e.start();
            this.f = false;
        } else if (!z && !z2 && !this.f) {
            this.e.reverse();
            this.f = true;
        }
        return zOnStateChange || z;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.c.setAlpha(i);
        this.d.setAlpha(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.c.setColorFilter(colorFilter);
        this.d.setColorFilter(colorFilter);
    }

    public void setFabAndStrokeColor(int i) {
        setFabAndStrokeColor(i, 0.9f);
    }

    public void setFabAndStrokeColor(int i, float f) {
        setFabColor(i);
        float[] fArr = new float[3];
        Color.colorToHSV(i, fArr);
        fArr[2] = fArr[2] * f;
        setStrokeColor(Color.HSVToColor(fArr));
    }

    public void setFabColor(int i) {
        this.c.setColor(i);
    }

    public void setStrokeColor(int i) {
        this.d.setColor(i);
    }
}
