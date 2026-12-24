package com.google.android.apps.auto.sdk.ui;

import android.content.Context;
import android.graphics.Canvas;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes.dex */
public class CarRecyclerView extends RecyclerView {
    private boolean a;
    private Constructor<?> b;
    private boolean c;

    public CarRecyclerView(Context context) {
        this(context, null);
    }

    public CarRecyclerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public CarRecyclerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        setFocusableInTouchMode(false);
        setFocusable(false);
    }

    private final void a(View view, float f) {
        if (!(view instanceof ViewGroup)) {
            view.setAlpha(f);
            return;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            a(viewGroup.getChildAt(i), f);
        }
    }

    public boolean drawChild(Canvas canvas, View view, long j) {
        float height;
        int bottom;
        int top;
        if (this.a) {
            if (view.getTop() >= getBottom() || view.getBottom() <= getBottom()) {
                if (view.getTop() >= getTop() || view.getBottom() <= getTop()) {
                    height = 1.0f;
                } else {
                    bottom = view.getBottom();
                    top = getTop();
                }
                float f = 1.0f - height;
                a(view, 1.0f - (f * f));
            } else {
                bottom = getBottom();
                top = view.getTop();
            }
            height = (bottom - top) / view.getHeight();
            float f2 = 1.0f - height;
            a(view, 1.0f - (f2 * f2));
        }
        return super.drawChild(canvas, view, j);
    }

    public boolean fling(int i, int i2) {
        this.c = true;
        return ((CarLayoutManager) getLayoutManager()).settleScrollForFling(this, i2);
    }

    protected void onRestoreInstanceState(Parcelable parcelable) {
        Class<?> cls;
        if (parcelable.getClass().getClassLoader() == getClass().getClassLoader()) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        if (this.b == null) {
            Class<?>[] declaredClasses = RecyclerView.class.getDeclaredClasses();
            int length = declaredClasses.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    cls = null;
                    break;
                }
                cls = declaredClasses[i];
                if (cls.getCanonicalName().equals("androidx.recyclerview.widget.RecyclerView.SavedState")) {
                    break;
                } else {
                    i++;
                }
            }
            if (cls == null) {
                throw new RuntimeException("RecyclerView$SavedState not found!");
            }
            for (Constructor<?> constructor : cls.getDeclaredConstructors()) {
                Class<?>[] parameterTypes = constructor.getParameterTypes();
                if (parameterTypes.length == 1 && parameterTypes[0].getCanonicalName().equals("android.os.Parcel")) {
                    this.b = constructor;
                    constructor.setAccessible(true);
                    break;
                }
            }
            Constructor<?> constructor2 = this.b;
            if (constructor2 == null) {
                throw new RuntimeException("RecyclerView$SavedState constructor not found!");
            }
            this.b = constructor2;
        }
        Parcel parcelObtain = Parcel.obtain();
        parcelable.writeToParcel(parcelObtain, 0);
        try {
            super.onRestoreInstanceState((Parcelable) this.b.newInstance(parcelObtain));
        } catch (IllegalAccessException | IllegalArgumentException | InstantiationException | InvocationTargetException e) {
            throw new RuntimeException(e);
        }
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean zOnTouchEvent = super.onTouchEvent(motionEvent);
        if (motionEvent.getActionMasked() == 1) {
            if (!this.c) {
                ((CarLayoutManager) getLayoutManager()).settleScrollForFling(this, 0);
            }
            this.c = false;
        }
        return zOnTouchEvent;
    }

    public void pageDown() {
        int pageDownPosition = ((CarLayoutManager) getLayoutManager()).getPageDownPosition();
        if (pageDownPosition == -1) {
            return;
        }
        smoothScrollToPosition(pageDownPosition);
    }

    public void pageUp() {
        int pageUpPosition = ((CarLayoutManager) getLayoutManager()).getPageUpPosition();
        if (pageUpPosition == -1) {
            return;
        }
        smoothScrollToPosition(pageUpPosition);
    }

    public void setFadeLastItem(boolean z) {
        this.a = z;
    }
}
