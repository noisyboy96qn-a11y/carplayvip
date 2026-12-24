package com.google.android.apps.auto.sdk.ui;

import android.content.Context;
import android.graphics.PointF;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.LruCache;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.view.animation.Transformation;
import androidx.recyclerview.widget.LinearSmoothScroller;
import androidx.recyclerview.widget.RecyclerView;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class CarLayoutManager extends RecyclerView.LayoutManager {
    public static final int ROW_OFFSET_MODE_INDIVIDUAL = 0;
    public static final int ROW_OFFSET_MODE_PAGE = 1;
    private final Context b;
    private a f;
    private PagedListView.OnScrollListener g;
    private boolean i;
    private LruCache<View, b> q;
    private final AccelerateInterpolator a = new AccelerateInterpolator(2.0f);
    private boolean c = false;
    private int d = 1;
    private int e = 0;
    private int h = 0;
    private int j = 0;
    private int k = -1;
    private int l = -1;
    private int m = -1;
    private int n = -1;
    private int o = 1;
    private int p = 0;
    private int r = -1;

    final class a extends LinearSmoothScroller {
        private final Interpolator a;
        private final boolean b;
        private final int c;

        public a(Context context, int i) {
            super(context);
            this.a = new DecelerateInterpolator(1.8f);
            this.c = i;
            this.b = CarLayoutManager.this.b.getResources().getBoolean(R.bool.car_true_for_touch);
        }

        protected final float calculateSpeedPerPixel(DisplayMetrics displayMetrics) {
            return 150.0f / displayMetrics.densityDpi;
        }

        protected final int calculateTimeForDeceleration(int i) {
            int iCeil = (int) Math.ceil(calculateTimeForScrolling(i) / 0.45f);
            return this.b ? iCeil : Math.min(iCeil, 1000);
        }

        public final PointF computeScrollVectorForPosition(int i) {
            if (getChildCount() == 0) {
                return null;
            }
            CarLayoutManager carLayoutManager = CarLayoutManager.this;
            return new PointF(0.0f, this.c < carLayoutManager.getPosition(carLayoutManager.getChildAt(carLayoutManager.getFirstFullyVisibleChildIndex())) ? -1 : 1);
        }

        public final int getTargetPosition() {
            return this.c;
        }

        protected final int getVerticalSnapPreference() {
            return -1;
        }

        protected final void onTargetFound(View view, RecyclerView.State state, RecyclerView.SmoothScroller.Action action) {
            int iCalculateDyToMakeVisible = calculateDyToMakeVisible(view, -1);
            if (iCalculateDyToMakeVisible == 0) {
                if (Log.isLoggable("CarLayoutManager", 3)) {
                    Log.d("CarLayoutManager", "Scroll distance is 0");
                }
            } else {
                int iCalculateTimeForDeceleration = calculateTimeForDeceleration(iCalculateDyToMakeVisible);
                if (iCalculateTimeForDeceleration > 0) {
                    action.update(0, -iCalculateDyToMakeVisible, iCalculateTimeForDeceleration, this.a);
                }
            }
        }
    }

    static final class b extends Animation {
        public float a;

        private b() {
        }

        /* synthetic */ b(byte b) {
            this();
        }

        @Override // android.view.animation.Animation
        protected final void applyTransformation(float f, Transformation transformation) {
            super.applyTransformation(f, transformation);
            transformation.getMatrix().setTranslate(0.0f, this.a);
        }
    }

    public CarLayoutManager(Context context) {
        this.b = context;
    }

    private int a(int i) {
        if (i == -1) {
            return -1;
        }
        View viewFindViewByPosition = findViewByPosition(i);
        int decoratedTop = getDecoratedTop(viewFindViewByPosition);
        int i2 = viewFindViewByPosition.getLayoutParams().topMargin;
        while (i > 0) {
            int i3 = i - 1;
            View viewFindViewByPosition2 = findViewByPosition(i3);
            if (viewFindViewByPosition2 == null || getDecoratedTop(viewFindViewByPosition2) - viewFindViewByPosition2.getLayoutParams().topMargin < (decoratedTop - i2) - getHeight()) {
                return i;
            }
            i = i3;
        }
        return 0;
    }

    private final View a(RecyclerView.Recycler recycler, View view, int i) {
        int decoratedBottom;
        int decoratedMeasuredHeight;
        int position = getPosition(view);
        if (i == 0) {
            position--;
        } else if (i == 1) {
            position++;
        }
        View viewForPosition = recycler.getViewForPosition(position);
        measureChildWithMargins(viewForPosition, 0, 0);
        RecyclerView.LayoutParams layoutParams = viewForPosition.getLayoutParams();
        RecyclerView.LayoutParams layoutParams2 = view.getLayoutParams();
        int paddingLeft = getPaddingLeft() + layoutParams.leftMargin;
        int decoratedMeasuredWidth = getDecoratedMeasuredWidth(viewForPosition);
        if (i == 0) {
            decoratedMeasuredHeight = (view.getTop() - layoutParams2.topMargin) - layoutParams.bottomMargin;
            decoratedBottom = decoratedMeasuredHeight - getDecoratedMeasuredHeight(viewForPosition);
        } else {
            decoratedBottom = layoutParams2.bottomMargin + getDecoratedBottom(view) + layoutParams.topMargin;
            decoratedMeasuredHeight = getDecoratedMeasuredHeight(viewForPosition) + decoratedBottom;
        }
        layoutDecorated(viewForPosition, paddingLeft, decoratedBottom, decoratedMeasuredWidth + paddingLeft, decoratedMeasuredHeight);
        if (i == 0) {
            addView(viewForPosition, 0);
            return viewForPosition;
        }
        addView(viewForPosition);
        return viewForPosition;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:39:? A[RETURN, SYNTHETIC] */
    private final void a() {
        int i;
        if (getChildCount() == 0) {
            if (Log.isLoggable("CarLayoutManager", 3)) {
                Log.d("CarLayoutManager", ":: updatePageBreakPosition getChildCount: 0");
                return;
            }
            return;
        }
        if (Log.isLoggable("CarLayoutManager", 2)) {
            Log.v("CarLayoutManager", String.format(":: #BEFORE updatePageBreakPositions mAnchorPageBreakPosition:%s, mUpperPageBreakPosition:%s, mLowerPageBreakPosition:%s", Integer.valueOf(this.j), Integer.valueOf(this.k), Integer.valueOf(this.l)));
        }
        int position = getPosition(getFirstFullyVisibleChild());
        this.j = position;
        if (position == -1) {
            Log.w("CarLayoutManager", "Unable to update anchor positions. There is no anchor position.");
            return;
        }
        View viewFindViewByPosition = findViewByPosition(position);
        if (viewFindViewByPosition != null) {
            int i2 = viewFindViewByPosition.getLayoutParams().topMargin;
            int decoratedTop = getDecoratedTop(viewFindViewByPosition) - i2;
            View viewFindViewByPosition2 = findViewByPosition(this.k);
            int decoratedTop2 = viewFindViewByPosition2 == null ? Integer.MIN_VALUE : getDecoratedTop(viewFindViewByPosition2) - viewFindViewByPosition2.getLayoutParams().topMargin;
            if (Log.isLoggable("CarLayoutManager", 2)) {
                Log.v("CarLayoutManager", String.format(":: #MID updatePageBreakPositions topMargin:%s, anchorTop:%s mAnchorPageBreakPosition:%s, mUpperPageBreakPosition:%s, mLowerPageBreakPosition:%s", Integer.valueOf(i2), Integer.valueOf(decoratedTop), Integer.valueOf(this.j), Integer.valueOf(this.k), Integer.valueOf(this.l)));
            }
            int paddingTop = getPaddingTop();
            int i3 = this.j;
            if (decoratedTop >= paddingTop) {
                if (i3 <= 0 || decoratedTop2 < getPaddingTop()) {
                    this.k = a(this.j);
                    i = this.j;
                } else {
                    this.l = this.j;
                    int i4 = this.k;
                    this.j = i4;
                    this.k = a(i4);
                }
                if (Log.isLoggable("CarLayoutManager", 2)) {
                    Log.v("CarLayoutManager", String.format(":: #AFTER updatePageBreakPositions mAnchorPageBreakPosition:%s, mUpperPageBreakPosition:%s, mLowerPageBreakPosition:%s", Integer.valueOf(this.j), Integer.valueOf(this.k), Integer.valueOf(this.l)));
                }
            }
            this.k = i3;
            i = this.l;
            this.j = i;
            this.l = b(i);
            if (Log.isLoggable("CarLayoutManager", 2)) {
                Log.v("CarLayoutManager", String.format(":: #AFTER updatePageBreakPositions mAnchorPageBreakPosition:%s, mUpperPageBreakPosition:%s, mLowerPageBreakPosition:%s", Integer.valueOf(this.j), Integer.valueOf(this.k), Integer.valueOf(this.l)));
            }
        }
    }

    private final void a(View view, float f) {
        b bVar = this.q.get(view);
        if (bVar == null) {
            bVar = new b((byte) 0);
            bVar.setFillEnabled(true);
            bVar.setFillAfter(true);
            bVar.setDuration(0L);
            this.q.put(view, bVar);
        } else if (bVar.a == f) {
            return;
        }
        bVar.reset();
        bVar.a = f;
        bVar.setStartTime(-1L);
        view.setAnimation(bVar);
        bVar.startNow();
    }

    private final boolean a(RecyclerView.State state, View view, int i) {
        int position = getPosition(view);
        if (i == 0) {
            if (position == 0) {
                return false;
            }
        } else if (i == 1 && position >= state.getItemCount() - 1) {
            return false;
        }
        a aVar = this.f;
        if (aVar != null) {
            if (i == 0 && position >= aVar.getTargetPosition()) {
                return true;
            }
            if (i == 1 && position <= this.f.getTargetPosition()) {
                return true;
            }
        }
        View focusedChild = getFocusedChild();
        if (focusedChild != null) {
            int position2 = getPosition(focusedChild);
            if (i == 0 && position >= position2 - 2) {
                return true;
            }
            if (i == 1 && position <= position2 + 2) {
                return true;
            }
        }
        RecyclerView.LayoutParams layoutParams = view.getLayoutParams();
        int decoratedTop = getDecoratedTop(view);
        int i2 = layoutParams.topMargin;
        int decoratedBottom = getDecoratedBottom(view);
        int i3 = layoutParams.bottomMargin;
        if (i != 0 || decoratedTop - i2 >= getPaddingTop() - getHeight()) {
            return i != 1 || decoratedBottom - i3 <= getHeight() - getPaddingBottom();
        }
        return false;
    }

    private final int b() {
        int i = this.n;
        if (i != -1) {
            return i;
        }
        int firstFullyVisibleChildIndex = getFirstFullyVisibleChildIndex();
        View childAt = getChildAt(firstFullyVisibleChildIndex);
        if (getPosition(childAt) == 0 && firstFullyVisibleChildIndex < getChildCount() - 1) {
            childAt = getChildAt(firstFullyVisibleChildIndex + 1);
        }
        RecyclerView.LayoutParams layoutParams = childAt.getLayoutParams();
        int decoratedMeasuredHeight = layoutParams.bottomMargin + getDecoratedMeasuredHeight(childAt) + layoutParams.topMargin;
        if (decoratedMeasuredHeight == 0) {
            Log.w("CarLayoutManager", "The sample view has a height of 0. Returning a dummy value for now that won't be cached.");
            return this.b.getResources().getDimensionPixelSize(R.dimen.car_sample_row_height);
        }
        this.n = decoratedMeasuredHeight;
        return decoratedMeasuredHeight;
    }

    private int b(int i) {
        int i2;
        View viewFindViewByPosition;
        if (i == -1) {
            return -1;
        }
        View viewFindViewByPosition2 = findViewByPosition(i);
        if (viewFindViewByPosition2 == null) {
            return i;
        }
        int decoratedTop = getDecoratedTop(viewFindViewByPosition2);
        int i3 = viewFindViewByPosition2.getLayoutParams().topMargin;
        int i4 = i;
        while (i4 < getItemCount() - 1 && (viewFindViewByPosition = findViewByPosition((i2 = i4 + 1))) != null) {
            if (getDecoratedTop(viewFindViewByPosition) - viewFindViewByPosition.getLayoutParams().topMargin > getHeight() + (decoratedTop - i3)) {
                return i4 == i ? i2 : i4;
            }
            i4 = i2;
        }
        return i4;
    }

    private final int c() {
        return (getHeight() - getPaddingTop()) - getPaddingBottom();
    }

    public boolean canScrollVertically() {
        return true;
    }

    public int computeVerticalScrollExtent(RecyclerView.State state) {
        if (getChildCount() <= 1) {
            return 0;
        }
        int iC = c() / b();
        if (state.getItemCount() <= iC) {
            return 1000;
        }
        return (iC * 1000) / state.getItemCount();
    }

    public int computeVerticalScrollOffset(RecyclerView.State state) {
        View firstFullyVisibleChild = getFirstFullyVisibleChild();
        if (firstFullyVisibleChild == null) {
            return 0;
        }
        RecyclerView.LayoutParams layoutParams = firstFullyVisibleChild.getLayoutParams();
        float position = getPosition(firstFullyVisibleChild) - Math.min((getDecoratedTop(firstFullyVisibleChild) - layoutParams.topMargin) / (layoutParams.bottomMargin + (getDecoratedMeasuredHeight(firstFullyVisibleChild) + layoutParams.topMargin)), 1.0f);
        int itemCount = state.getItemCount() - (c() / b());
        if (itemCount <= 0) {
            return 0;
        }
        float f = itemCount;
        if (position >= f) {
            return 1000;
        }
        return (int) ((position * 1000.0f) / f);
    }

    public int computeVerticalScrollRange(RecyclerView.State state) {
        return 1000;
    }

    public RecyclerView.LayoutParams generateDefaultLayoutParams() {
        return new RecyclerView.LayoutParams(-1, -2);
    }

    public View getFirstFullyVisibleChild() {
        int firstFullyVisibleChildIndex = getFirstFullyVisibleChildIndex();
        if (firstFullyVisibleChildIndex != -1) {
            return getChildAt(firstFullyVisibleChildIndex);
        }
        return null;
    }

    public int getFirstFullyVisibleChildIndex() {
        for (int i = 0; i < getChildCount(); i++) {
            View childAt = getChildAt(i);
            if (getDecoratedTop(childAt) - childAt.getLayoutParams().topMargin >= getPaddingTop()) {
                return i;
            }
        }
        return -1;
    }

    public int getFirstFullyVisibleChildPosition() {
        View firstFullyVisibleChild = getFirstFullyVisibleChild();
        if (firstFullyVisibleChild == null) {
            return -1;
        }
        return getPosition(firstFullyVisibleChild);
    }

    public int getLastFocusedChildIndexIfVisible() {
        if (this.m == -1) {
            return -1;
        }
        for (int i = 0; i < getChildCount(); i++) {
            View childAt = getChildAt(i);
            if (getPosition(childAt) == this.m) {
                RecyclerView.LayoutParams layoutParams = childAt.getLayoutParams();
                if (layoutParams.bottomMargin + getDecoratedBottom(childAt) > getHeight() - getPaddingBottom()) {
                    break;
                }
                return i;
            }
        }
        return -1;
    }

    public View getLastFullyVisibleChild() {
        int lastFullyVisibleChildIndex = getLastFullyVisibleChildIndex();
        if (lastFullyVisibleChildIndex != -1) {
            return getChildAt(lastFullyVisibleChildIndex);
        }
        return null;
    }

    public int getLastFullyVisibleChildIndex() {
        View childAt;
        int childCount = getChildCount();
        do {
            childCount--;
            if (childCount < 0) {
                return -1;
            }
            childAt = getChildAt(childCount);
        } while (childAt.getLayoutParams().bottomMargin + getDecoratedBottom(childAt) > getHeight() - getPaddingBottom());
        return childCount;
    }

    public int getLastFullyVisibleChildPosition() {
        View lastFullyVisibleChild = getLastFullyVisibleChild();
        if (lastFullyVisibleChild == null) {
            return -1;
        }
        return getPosition(lastFullyVisibleChild);
    }

    public int getPageDownPosition() {
        return this.l;
    }

    public int getPageUpPosition() {
        return this.k;
    }

    public boolean isAtBottom() {
        int lastFullyVisibleChildIndex = getLastFullyVisibleChildIndex();
        return lastFullyVisibleChildIndex == -1 || getPosition(getChildAt(lastFullyVisibleChildIndex)) == getItemCount() - 1;
    }

    public boolean isAtTop() {
        return getFirstFullyVisibleChildIndex() <= 0;
    }

    /* JADX WARN: Failed to analyze thrown exceptions
    java.util.ConcurrentModificationException
    	at java.base/java.util.ArrayList$Itr.checkForComodification(ArrayList.java:1013)
    	at java.base/java.util.ArrayList$Itr.next(ArrayList.java:967)
    	at jadx.core.dex.visitors.MethodThrowsVisitor.processInstructions(MethodThrowsVisitor.java:130)
    	at jadx.core.dex.visitors.MethodThrowsVisitor.visit(MethodThrowsVisitor.java:68)
    	at jadx.core.dex.visitors.MethodThrowsVisitor.checkInsn(MethodThrowsVisitor.java:178)
    	at jadx.core.dex.visitors.MethodThrowsVisitor.processInstructions(MethodThrowsVisitor.java:131)
    	at jadx.core.dex.visitors.MethodThrowsVisitor.visit(MethodThrowsVisitor.java:68)
    	at jadx.core.dex.visitors.MethodThrowsVisitor.checkInsn(MethodThrowsVisitor.java:178)
    	at jadx.core.dex.visitors.MethodThrowsVisitor.processInstructions(MethodThrowsVisitor.java:131)
    	at jadx.core.dex.visitors.MethodThrowsVisitor.visit(MethodThrowsVisitor.java:68)
     */
    public void offsetRows() {
        String str;
        int i;
        if (this.c) {
            int i2 = this.d;
            if (i2 == 1) {
                View viewFindViewByPosition = findViewByPosition(this.j);
                if (viewFindViewByPosition != null) {
                    int decoratedTop = getDecoratedTop(viewFindViewByPosition) - viewFindViewByPosition.getLayoutParams().topMargin;
                    View viewFindViewByPosition2 = findViewByPosition(this.k);
                    int decoratedTop2 = (getDecoratedTop(viewFindViewByPosition2) - viewFindViewByPosition2.getLayoutParams().topMargin) - decoratedTop;
                    int paddingTop = decoratedTop - getPaddingTop();
                    float fAbs = (Math.abs(decoratedTop2) - paddingTop) / Math.abs(decoratedTop2);
                    if (Log.isLoggable("CarLayoutManager", 2)) {
                        Log.v("CarLayoutManager", String.format(":: offsetRowsByPage scrollDistance:%s, distanceLeft:%s, scrollPercentage:%s", Integer.valueOf(decoratedTop2), Integer.valueOf(paddingTop), Float.valueOf(fAbs)));
                    }
                    RecyclerView parent = getChildAt(0).getParent();
                    int[] iArr = new int[2];
                    parent.getLocationInWindow(iArr);
                    int paddingTop2 = iArr[1] + parent.getPaddingTop();
                    int childCount = getChildCount();
                    for (int i3 = 0; i3 < childCount; i3++) {
                        View childAt = getChildAt(i3);
                        int position = getPosition(childAt);
                        if (position < this.k) {
                            childAt.setAlpha(0.0f);
                            i = -paddingTop2;
                        } else {
                            if (position < this.j) {
                                RecyclerView.LayoutParams layoutParams = childAt.getLayoutParams();
                                int i4 = layoutParams.topMargin < 0 ? 0 - layoutParams.topMargin : 0;
                                if (layoutParams.bottomMargin < 0) {
                                    i4 -= layoutParams.bottomMargin;
                                }
                                int interpolation = (int) ((i4 + paddingTop2) * this.a.getInterpolation(fAbs));
                                childAt.setAlpha(1.0f);
                                i = -interpolation;
                            } else {
                                childAt.setAlpha(1.0f);
                                a(childAt, 0.0f);
                            }
                        }
                        a(childAt, i);
                    }
                    return;
                }
                if (!Log.isLoggable("CarLayoutManager", 3)) {
                    return;
                } else {
                    str = ":: offsetRowsByPage anchorView null";
                }
            } else {
                if (i2 != 0) {
                    return;
                }
                if (getChildCount() != 0) {
                    int childCount2 = getChildCount() - 1;
                    while (true) {
                        if (childCount2 < 0) {
                            childCount2 = -1;
                            break;
                        }
                        View childAt2 = getChildAt(childCount2);
                        if (getDecoratedTop(childAt2) - childAt2.getLayoutParams().topMargin <= getPaddingTop()) {
                            break;
                        } else {
                            childCount2--;
                        }
                    }
                    this.j = childCount2;
                    if (Log.isLoggable("CarLayoutManager", 2)) {
                        StringBuilder sb = new StringBuilder(57);
                        sb.append(":: offsetRowsIndividually danglingChildIndex: ");
                        sb.append(childCount2);
                        Log.v("CarLayoutManager", sb.toString());
                    }
                    RecyclerView parent2 = getChildAt(0).getParent();
                    int[] iArr2 = new int[2];
                    parent2.getLocationInWindow(iArr2);
                    int paddingTop3 = iArr2[1] + parent2.getPaddingTop();
                    int childCount3 = getChildCount();
                    for (int i5 = 0; i5 < childCount3; i5++) {
                        View childAt3 = getChildAt(i5);
                        RecyclerView.LayoutParams layoutParams2 = childAt3.getLayoutParams();
                        int i6 = layoutParams2.topMargin < 0 ? paddingTop3 - layoutParams2.topMargin : paddingTop3;
                        if (layoutParams2.bottomMargin < 0) {
                            i6 -= layoutParams2.bottomMargin;
                        }
                        if (i5 < childCount2) {
                            childAt3.setAlpha(0.0f);
                        } else if (i5 > childCount2) {
                            childAt3.setAlpha(1.0f);
                            a(childAt3, 0.0f);
                        } else {
                            float interpolation2 = this.a.getInterpolation(1.0f - (((layoutParams2.bottomMargin + getDecoratedBottom(childAt3)) - getPaddingTop()) / ((getDecoratedMeasuredHeight(childAt3) + layoutParams2.topMargin) + layoutParams2.bottomMargin)));
                            childAt3.setAlpha(1.0f);
                            a(childAt3, -(interpolation2 * i6));
                        }
                    }
                    return;
                }
                if (!Log.isLoggable("CarLayoutManager", 3)) {
                    return;
                } else {
                    str = ":: offsetRowsIndividually getChildCount=0";
                }
            }
            Log.d("CarLayoutManager", str);
        }
    }

    public boolean onAddFocusables(RecyclerView recyclerView, ArrayList<View> arrayList, int i, int i2) {
        int lastFocusedChildIndexIfVisible;
        int i3;
        if (getFocusedChild() != null) {
            return false;
        }
        int firstFullyVisibleChildIndex = getFirstFullyVisibleChildIndex();
        if (firstFullyVisibleChildIndex == -1) {
            Log.w("CarLayoutManager", "There is a focused child but no first fully visible child.");
            return false;
        }
        if (getPosition(getChildAt(firstFullyVisibleChildIndex)) > 0 && (i3 = firstFullyVisibleChildIndex + 1) < getItemCount()) {
            firstFullyVisibleChildIndex = i3;
        }
        if (i == 2) {
            while (firstFullyVisibleChildIndex < getChildCount()) {
                arrayList.add(getChildAt(firstFullyVisibleChildIndex));
                firstFullyVisibleChildIndex++;
            }
            return true;
        }
        if (i == 1) {
            while (firstFullyVisibleChildIndex >= 0) {
                arrayList.add(getChildAt(firstFullyVisibleChildIndex));
                firstFullyVisibleChildIndex--;
            }
            return true;
        }
        if (i != 130 || (lastFocusedChildIndexIfVisible = getLastFocusedChildIndexIfVisible()) == -1) {
            return false;
        }
        arrayList.add(getChildAt(lastFocusedChildIndexIfVisible));
        return true;
    }

    public void onAttachedToWindow(RecyclerView recyclerView) {
        super.onAttachedToWindow(recyclerView);
        a();
        offsetRows();
    }

    public void onDetachedFromWindow(RecyclerView recyclerView, RecyclerView.Recycler recycler) {
        super.onDetachedFromWindow(recyclerView, recycler);
    }

    public View onFocusSearchFailed(View view, int i, RecyclerView.Recycler recycler, RecyclerView.State state) {
        return null;
    }

    public void onItemsChanged(RecyclerView recyclerView) {
        super.onItemsChanged(recyclerView);
        this.n = -1;
    }

    public void onLayoutChildren(RecyclerView.Recycler recycler, RecyclerView.State state) {
        int decoratedTop;
        int i = this.r;
        if (i == -1) {
            View firstFullyVisibleChild = getFirstFullyVisibleChild();
            if (firstFullyVisibleChild != null) {
                int position = getPosition(firstFullyVisibleChild);
                decoratedTop = getDecoratedTop(firstFullyVisibleChild);
                i = position;
            } else {
                decoratedTop = -1;
                i = 0;
            }
        } else {
            this.r = -1;
            this.j = i;
            this.k = -1;
            this.l = -1;
            decoratedTop = -1;
        }
        if (Log.isLoggable("CarLayoutManager", 2)) {
            Log.v("CarLayoutManager", String.format(":: onLayoutChildren anchorPosition:%s, anchorTop:%s, mPendingScrollPosition: %s, mAnchorPageBreakPosition:%s, mUpperPageBreakPosition:%s, mLowerPageBreakPosition:%s", Integer.valueOf(i), Integer.valueOf(decoratedTop), Integer.valueOf(this.r), Integer.valueOf(this.j), Integer.valueOf(this.k), Integer.valueOf(this.l)));
        }
        detachAndScrapAttachedViews(recycler);
        int iMin = Math.min(i, getItemCount() - 1);
        if (iMin >= 0) {
            View viewForPosition = recycler.getViewForPosition(iMin);
            RecyclerView.LayoutParams layoutParams = viewForPosition.getLayoutParams();
            measureChildWithMargins(viewForPosition, 0, 0);
            int paddingLeft = getPaddingLeft() + layoutParams.leftMargin;
            if (decoratedTop == -1) {
                decoratedTop = layoutParams.topMargin;
            }
            layoutDecorated(viewForPosition, paddingLeft, decoratedTop, paddingLeft + getDecoratedMeasuredWidth(viewForPosition), getDecoratedMeasuredHeight(viewForPosition) + decoratedTop);
            addView(viewForPosition);
            View viewA = viewForPosition;
            while (a(state, viewA, 0)) {
                viewA = a(recycler, viewA, 0);
            }
            while (a(state, viewForPosition, 1)) {
                viewForPosition = a(recycler, viewForPosition, 1);
            }
        }
        a();
        offsetRows();
        if (Log.isLoggable("CarLayoutManager", 2) && getChildCount() > 1) {
            int childCount = getChildCount();
            int position2 = getPosition(getChildAt(0));
            int position3 = getPosition(getChildAt(getChildCount() - 1));
            StringBuilder sb = new StringBuilder(81);
            sb.append("Currently showing ");
            sb.append(childCount);
            sb.append(" views ");
            sb.append(position2);
            sb.append(" to ");
            sb.append(position3);
            sb.append(" anchor ");
            sb.append(iMin);
            Log.v("CarLayoutManager", sb.toString());
        }
        this.o = Math.max((getLastFullyVisibleChildIndex() + 1) - getFirstFullyVisibleChildIndex(), 1);
        int firstFullyVisibleChildPosition = getFirstFullyVisibleChildPosition();
        int i2 = this.o;
        this.p = firstFullyVisibleChildPosition / i2;
        StringBuilder sb2 = new StringBuilder(24);
        sb2.append("viewsPerPage ");
        sb2.append(i2);
        Log.v("CarLayoutManager", sb2.toString());
    }

    public boolean onRequestChildFocus(RecyclerView recyclerView, RecyclerView.State state, View view, View view2) {
        if (view == null) {
            Log.w("CarLayoutManager", "onRequestChildFocus with a null child!");
        } else {
            if (Log.isLoggable("CarLayoutManager", 2)) {
                Log.v("CarLayoutManager", String.format(":: onRequestChildFocus child: %s, focused: %s", view, view2));
            }
            int position = getPosition(view);
            if (position != this.m) {
                this.m = position;
                int iC = c();
                int decoratedTop = getDecoratedTop(view);
                int decoratedBottom = getDecoratedBottom(view);
                for (int iIndexOfChild = recyclerView.indexOfChild(view); iIndexOfChild >= 0; iIndexOfChild--) {
                    View childAt = getChildAt(iIndexOfChild);
                    if (childAt != null) {
                        if (iIndexOfChild != 0) {
                            View childAt2 = getChildAt(iIndexOfChild - 1);
                            if (childAt2 != null) {
                                int decoratedTop2 = getDecoratedTop(childAt2);
                                int decoratedTop3 = getDecoratedTop(childAt2);
                                if (decoratedTop - decoratedTop2 > iC / 2 || decoratedBottom - decoratedTop3 > iC) {
                                }
                            } else {
                                continue;
                            }
                        }
                        recyclerView.smoothScrollToPosition(getPosition(childAt));
                        return true;
                    }
                    StringBuilder sb = new StringBuilder(34);
                    sb.append("Child is null at index ");
                    sb.append(iIndexOfChild);
                    Log.e("CarLayoutManager", sb.toString());
                }
            }
        }
        return true;
    }

    public void onScrollStateChanged(int i) {
        if (Log.isLoggable("CarLayoutManager", 2)) {
            StringBuilder sb = new StringBuilder(35);
            sb.append(":: onScrollStateChanged ");
            sb.append(i);
            Log.v("CarLayoutManager", sb.toString());
        }
        if (i == 0) {
            View focusedChild = getFocusedChild();
            if (focusedChild != null && (getDecoratedTop(focusedChild) >= getHeight() - getPaddingBottom() || getDecoratedBottom(focusedChild) <= getPaddingTop())) {
                focusedChild.clearFocus();
                requestLayout();
            }
        } else if (i == 1) {
            this.h = 0;
        }
        if (i != 2) {
            this.f = null;
        }
        this.e = i;
        a();
    }

    public void scrollToPosition(int i) {
        this.r = i;
        requestLayout();
    }

    public int scrollVerticallyBy(int i, RecyclerView.Recycler recycler, RecyclerView.State state) {
        if (getItemCount() == 0) {
            return i;
        }
        if (getChildCount() <= 1 || i == 0) {
            this.i = true;
            return 0;
        }
        View childAt = getChildAt(0);
        if (childAt == null) {
            this.i = true;
            return 0;
        }
        int position = getPosition(childAt);
        int decoratedTop = getDecoratedTop(childAt) - childAt.getLayoutParams().topMargin;
        View childAt2 = getChildAt(getLastFullyVisibleChildIndex());
        if (childAt2 == null) {
            this.i = true;
            return 0;
        }
        boolean z = getPosition(childAt2) == getItemCount() - 1;
        View firstFullyVisibleChild = getFirstFullyVisibleChild();
        if (firstFullyVisibleChild == null) {
            this.i = true;
            return 0;
        }
        int position2 = getPosition(firstFullyVisibleChild);
        int decoratedTop2 = (getDecoratedTop(firstFullyVisibleChild) - firstFullyVisibleChild.getLayoutParams().topMargin) - getPaddingTop();
        if (z && position2 == this.j && i > decoratedTop2 && i > 0) {
            this.i = true;
            i = decoratedTop2;
        } else if (i >= 0 || position != 0 || Math.abs(i) + decoratedTop <= getPaddingTop()) {
            this.i = false;
        } else {
            i = decoratedTop - getPaddingTop();
            this.i = true;
        }
        if (this.e == 1) {
            this.h += i;
        }
        offsetChildrenVertical(-i);
        View childAt3 = getChildAt(getChildCount() - 1);
        if (childAt3.getTop() < 0) {
            childAt3.setTop(0);
        }
        if (i > 0) {
            int paddingTop = getPaddingTop();
            int height = getHeight();
            View focusedChild = getFocusedChild();
            int position3 = focusedChild != null ? getPosition(focusedChild) : Integer.MAX_VALUE;
            int childCount = getChildCount();
            int i2 = 0;
            int i3 = 0;
            while (i2 < childCount) {
                View childAt4 = getChildAt(i2);
                int decoratedBottom = getDecoratedBottom(childAt4);
                int position4 = getPosition(childAt4);
                if (decoratedBottom >= paddingTop - height || position4 >= position3 - 1) {
                    break;
                }
                i2++;
                i3++;
            }
            while (true) {
                i3--;
                if (i3 < 0) {
                    break;
                }
                removeAndRecycleView(getChildAt(0), recycler);
            }
            View childAt5 = getChildAt(getChildCount() - 1);
            while (a(state, childAt5, 1)) {
                childAt5 = a(recycler, childAt5, 1);
            }
        } else {
            int height2 = getHeight();
            View focusedChild2 = getFocusedChild();
            int position5 = focusedChild2 != null ? getPosition(focusedChild2) : -2147483647;
            int i4 = 0;
            int i5 = 0;
            for (int childCount2 = getChildCount() - 1; childCount2 >= 0; childCount2--) {
                View childAt6 = getChildAt(childCount2);
                int decoratedTop3 = getDecoratedTop(childAt6);
                int position6 = getPosition(childAt6);
                if (decoratedTop3 <= height2 || position6 <= position5 - 1) {
                    break;
                }
                i4++;
                i5 = childCount2;
            }
            while (true) {
                i4--;
                if (i4 < 0) {
                    break;
                }
                removeAndRecycleView(getChildAt(i5), recycler);
            }
            View childAt7 = getChildAt(0);
            while (a(state, childAt7, 0)) {
                childAt7 = a(recycler, childAt7, 0);
            }
        }
        a();
        offsetRows();
        if (getChildCount() > 1 && Log.isLoggable("CarLayoutManager", 2)) {
            Log.v("CarLayoutManager", String.format("Currently showing  %d views (%d to %d)", Integer.valueOf(getChildCount()), Integer.valueOf(getPosition(getChildAt(0))), Integer.valueOf(getPosition(getChildAt(getChildCount() - 1)))));
        }
        int firstFullyVisibleChildPosition = getFirstFullyVisibleChildPosition() / this.o;
        PagedListView.OnScrollListener onScrollListener = this.g;
        if (onScrollListener != null) {
            int i6 = this.p;
            if (firstFullyVisibleChildPosition > i6) {
                onScrollListener.onPageDown();
            } else if (firstFullyVisibleChildPosition < i6) {
                onScrollListener.onPageUp();
            }
        }
        this.p = firstFullyVisibleChildPosition;
        return i;
    }

    public void setOffsetRows(boolean z) {
        this.c = z;
        if (z) {
            if (this.q == null) {
                this.q = new LruCache<>(30);
            }
            offsetRows();
        } else {
            int childCount = getChildCount();
            for (int i = 0; i < childCount; i++) {
                a(getChildAt(i), 0.0f);
            }
            this.q = null;
        }
    }

    public void setOnScrollListener(PagedListView.OnScrollListener onScrollListener) {
        this.g = onScrollListener;
    }

    public void setRowOffsetMode(int i) {
        if (i == this.d) {
            return;
        }
        this.d = i;
        offsetRows();
    }

    public boolean settleScrollForFling(RecyclerView recyclerView, int i) {
        int position;
        int i2;
        if (getChildCount() != 0 && !this.i) {
            if (Math.abs(i) < 0 || Math.abs(this.h) < 0) {
                int firstFullyVisibleChildIndex = getFirstFullyVisibleChildIndex();
                if (firstFullyVisibleChildIndex != -1) {
                    position = getPosition(getChildAt(firstFullyVisibleChildIndex));
                    recyclerView.smoothScrollToPosition(position);
                    return true;
                }
            } else {
                boolean z = i > 0 || (i == 0 && this.h >= 0);
                boolean z2 = i < 0 || (i == 0 && this.h < 0);
                if (z && this.l != -1) {
                    recyclerView.smoothScrollToPosition(this.j);
                    PagedListView.OnScrollListener onScrollListener = this.g;
                    if (onScrollListener != null) {
                        onScrollListener.onGestureDown();
                    }
                    return true;
                }
                if (z2 && (i2 = this.k) != -1) {
                    recyclerView.smoothScrollToPosition(i2);
                    PagedListView.OnScrollListener onScrollListener2 = this.g;
                    if (onScrollListener2 != null) {
                        onScrollListener2.onGestureUp();
                    }
                    return true;
                }
                int i3 = this.h;
                int i4 = this.k;
                int i5 = this.l;
                StringBuilder sb = new StringBuilder(157);
                sb.append("Error setting scroll for fling! flingVelocity: \t");
                sb.append(i);
                sb.append("\tlastDragDistance: ");
                sb.append(i3);
                sb.append("\tpageUpAtStartOfDrag: ");
                sb.append(i4);
                sb.append("\tpageDownAtStartOfDrag: ");
                sb.append(i5);
                Log.e("CarLayoutManager", sb.toString());
                a aVar = this.f;
                if (aVar != null) {
                    position = aVar.getTargetPosition();
                    recyclerView.smoothScrollToPosition(position);
                    return true;
                }
            }
        }
        return false;
    }

    public void smoothScrollToPosition(RecyclerView recyclerView, RecyclerView.State state, int i) {
        a aVar = new a(this.b, i);
        this.f = aVar;
        aVar.setTargetPosition(i);
        startSmoothScroll(this.f);
    }
}
