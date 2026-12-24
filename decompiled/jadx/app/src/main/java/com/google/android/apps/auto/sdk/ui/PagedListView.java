package com.google.android.apps.auto.sdk.ui;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.os.Handler;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes.dex */
public class PagedListView extends FrameLayout {
    public static final int DEFAULT_MAX_CLICKS = 6;
    protected static final int PAGINATION_HOLD_DELAY_MS = 400;
    private final boolean a;
    private final boolean b;
    private final PagedScrollBarView c;
    private int d;
    private int e;
    private Decoration f;
    private int g;
    private int h;
    private boolean i;
    private float j;
    private float k;
    private boolean l;
    private boolean m;
    protected RecyclerView.Adapter<? extends RecyclerView.ViewHolder> mAdapter;
    protected final Handler mHandler;
    protected final CarLayoutManager mLayoutManager;
    protected OnScrollListener mOnScrollListener;
    protected final Runnable mPaginationRunnable;
    protected final CarRecyclerView mRecyclerView;
    private final RecyclerView.OnScrollListener n;
    private final Runnable o;

    public static class Decoration extends RecyclerView.ItemDecoration {
        private final boolean a;
        protected final Context mContext;
        protected final int mDividerHeight;
        protected final Paint mPaint;

        public Decoration(Context context) {
            this(context, true);
        }

        public Decoration(Context context, boolean z) {
            this.mContext = context;
            this.a = z;
            this.mPaint = new Paint();
            updateDividerColor();
            this.mDividerHeight = context.getResources().getDimensionPixelSize(R.dimen.car_divider_height);
        }

        private final TextView a(View view) {
            if (view == null) {
                return null;
            }
            if (view instanceof TextView) {
                return (TextView) view;
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                int childCount = viewGroup.getChildCount();
                for (int i = 0; i < childCount; i++) {
                    TextView textViewA = a(viewGroup.getChildAt(i));
                    if (textViewA != null) {
                        return textViewA;
                    }
                }
            }
            return null;
        }

        protected int getLeft(View view) {
            int i = 0;
            if (view == null) {
                return 0;
            }
            View viewA = a(view);
            if (viewA == null) {
                viewA = view;
            }
            while (viewA != null && viewA != view) {
                int left = viewA.getLeft();
                viewA = (View) viewA.getParent();
                i += left;
            }
            return i;
        }

        public void onDrawOver(Canvas canvas, RecyclerView recyclerView, RecyclerView.State state) {
            int left = getLeft(recyclerView.getChildAt(0));
            int width = recyclerView.getWidth() - recyclerView.getPaddingRight();
            if (this.a) {
                canvas.drawRect(left, 0.0f, width, this.mDividerHeight, this.mPaint);
            }
            int childCount = recyclerView.getChildCount();
            for (int i = 0; i < childCount; i++) {
                View childAt = recyclerView.getChildAt(i);
                int bottom = childAt.getBottom() - childAt.getLayoutParams().bottomMargin;
                int i2 = bottom - this.mDividerHeight;
                if (i2 > 0) {
                    canvas.drawRect(left, i2, width, bottom, this.mPaint);
                }
            }
        }

        public void updateDividerColor() {
            this.mPaint.setColor(this.mContext.getResources().getColor(R.color.car_list_divider));
        }
    }

    public interface ItemCap {
        void setMaxItems(int i);
    }

    public interface ItemPositionOffset {
        void setPositionOffset(int i);
    }

    public static class OnScrollListener {
        public void onGestureDown() {
        }

        public void onGestureUp() {
        }

        public void onLeaveBottom() {
        }

        public void onPageDown() {
        }

        public void onPageUp() {
        }

        public void onReachBottom() {
        }

        public void onScrollDownButtonClicked() {
        }

        public void onScrollStateChanged(RecyclerView recyclerView, int i) {
        }

        public void onScrollUpButtonClicked() {
        }

        public void onScrolled(RecyclerView recyclerView, int i, int i2) {
        }
    }

    public PagedListView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 0);
    }

    public PagedListView(Context context, AttributeSet attributeSet, int i) {
        this(context, attributeSet, i, 0);
    }

    public PagedListView(Context context, AttributeSet attributeSet, int i, int i2) {
        this(context, attributeSet, i, i2, 0);
    }

    public PagedListView(Context context, AttributeSet attributeSet, int i, int i2, int i3) {
        super(context, attributeSet, i, i2);
        this.mHandler = new Handler();
        this.d = -1;
        this.e = -1;
        this.f = new Decoration(getContext());
        this.g = 6;
        this.h = 0;
        f fVar = new f(this);
        this.n = fVar;
        this.mPaginationRunnable = new g(this);
        this.o = new h(this);
        LayoutInflater.from(context).inflate(i3 == 0 ? R.layout.car_paged_recycler_view : i3, (ViewGroup) this, true);
        FrameLayout frameLayout = (FrameLayout) findViewById(R.id.max_width_layout);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.PagedListView, i, i2);
        CarRecyclerView carRecyclerView = (CarRecyclerView) findViewById(R.id.recycler_view);
        this.mRecyclerView = carRecyclerView;
        carRecyclerView.setFadeLastItem(typedArrayObtainStyledAttributes.getBoolean(R.styleable.PagedListView_fadeLastItem, false));
        boolean z = typedArrayObtainStyledAttributes.getBoolean(R.styleable.PagedListView_offsetRows, false);
        this.e = getDefaultMaxPages();
        CarLayoutManager carLayoutManager = new CarLayoutManager(context);
        this.mLayoutManager = carLayoutManager;
        carLayoutManager.setOffsetRows(z);
        carRecyclerView.setLayoutManager(carLayoutManager);
        carRecyclerView.addItemDecoration(this.f);
        carRecyclerView.setOnScrollListener(fVar);
        carRecyclerView.getRecycledViewPool().setMaxRecycledViews(0, 12);
        carRecyclerView.setItemAnimator(new a(carLayoutManager));
        setClickable(true);
        setFocusable(false);
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(R.styleable.PagedListView_scrollBarEnabled, true);
        this.a = z2;
        PagedScrollBarView pagedScrollBarView = (PagedScrollBarView) findViewById(R.id.paged_scroll_view);
        this.c = pagedScrollBarView;
        pagedScrollBarView.setPaginationListener(new e(this));
        pagedScrollBarView.setVisibility(z2 ? 0 : 8);
        boolean z3 = typedArrayObtainStyledAttributes.getBoolean(R.styleable.PagedListView_rightGutterEnabled, false);
        this.b = z3;
        if (z3 || !z2) {
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) frameLayout.getLayoutParams();
            if (z3) {
                layoutParams.rightMargin = getResources().getDimensionPixelSize(R.dimen.car_card_margin);
            }
            if (!z2) {
                layoutParams.setMarginStart(0);
            }
            frameLayout.setLayoutParams(layoutParams);
        }
        setDayNightStyle(0);
        typedArrayObtainStyledAttributes.recycle();
    }

    public void addItemDecoration(RecyclerView.ItemDecoration itemDecoration) {
        this.mRecyclerView.addItemDecoration(itemDecoration);
    }

    public void addOnItemTouchListener(RecyclerView.OnItemTouchListener onItemTouchListener) {
        this.mRecyclerView.addOnItemTouchListener(onItemTouchListener);
    }

    protected int calculateMaxItemCount() {
        int i;
        View childAt = this.mLayoutManager.getChildAt(0);
        if (childAt == null || childAt.getHeight() == 0 || (i = this.e) < 0) {
            return -1;
        }
        return this.d * i;
    }

    public View findViewByPosition(int i) {
        return this.mLayoutManager.findViewByPosition(i);
    }

    public RecyclerView.Adapter<? extends RecyclerView.ViewHolder> getAdapter() {
        return this.mRecyclerView.getAdapter();
    }

    protected int getDefaultMaxPages() {
        return this.g - 1;
    }

    public int getFirstFullyVisibleChildPosition() {
        return this.mLayoutManager.getFirstFullyVisibleChildPosition();
    }

    public int getLastFullyVisibleChildPosition() {
        return this.mLayoutManager.getLastFullyVisibleChildPosition();
    }

    public RecyclerView.ViewHolder getLastViewHolder() {
        View lastFullyVisibleChild = this.mLayoutManager.getLastFullyVisibleChild();
        if (lastFullyVisibleChild == null) {
            return null;
        }
        int position = this.mLayoutManager.getPosition(lastFullyVisibleChild);
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = getRecyclerView().findViewHolderForAdapterPosition(position + 1);
        return viewHolderFindViewHolderForAdapterPosition == null ? getRecyclerView().findViewHolderForAdapterPosition(position) : viewHolderFindViewHolderForAdapterPosition;
    }

    public int getMaxPages() {
        return this.e;
    }

    public int getPage(int i) {
        int i2 = this.d;
        if (i2 == -1) {
            return -1;
        }
        if (i2 == 0) {
            return 0;
        }
        return i / i2;
    }

    public CarRecyclerView getRecyclerView() {
        return this.mRecyclerView;
    }

    public int getRowsPerPage() {
        return this.d;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.mHandler.removeCallbacks(this.o);
    }

    @Override // android.view.View
    public boolean onGenericMotionEvent(MotionEvent motionEvent) {
        boolean z;
        boolean z2;
        Log.v("PagedListView", "onGenericMotionEvent");
        if (getResources().getBoolean(R.bool.car_true_for_touch) || getResources().getBoolean(R.bool.has_wheel)) {
            return false;
        }
        int action = motionEvent.getAction();
        if (action == 2) {
            float y = motionEvent.getY() - this.j;
            float y2 = motionEvent.getY() - this.k;
            if (this.l && y != 0.0d) {
                int iSignum = (int) Math.signum(y);
                View focusedChild = this.mRecyclerView.getFocusedChild();
                if (focusedChild != null) {
                    int position = this.mLayoutManager.getPosition(focusedChild);
                    if (Math.max(Math.min(iSignum + position, this.mLayoutManager.getItemCount() - 1), 0) != position) {
                        this.m = true;
                    }
                }
                this.l = false;
            }
            z2 = this.m && Math.abs(y) >= 15.0f;
            if ((y < 0.0f || y2 < 0.0f) && (y > 0.0f || y2 > 0.0f)) {
                z = true;
            } else {
                if (((int) (y / 50.0f)) != ((int) ((this.k - this.j) / 50.0f))) {
                    int iSignum2 = (int) Math.signum(y);
                    View focusedChild2 = this.mRecyclerView.getFocusedChild();
                    if (focusedChild2 != null) {
                        int position2 = this.mLayoutManager.getPosition(focusedChild2);
                        int iMax = Math.max(Math.min(iSignum2 + position2, this.mLayoutManager.getItemCount() - 1), 0);
                        if (iMax != position2) {
                            CarRecyclerView carRecyclerView = this.mRecyclerView;
                            CarLayoutManager carLayoutManager = this.mLayoutManager;
                            View childAt = carRecyclerView.getChildAt(iMax - carLayoutManager.getPosition(carLayoutManager.getChildAt(0)));
                            if (childAt != null) {
                                childAt.requestFocus();
                            }
                        }
                    }
                }
                z = false;
            }
            this.k = motionEvent.getY();
        } else {
            z = false;
            z2 = false;
        }
        if (z || action == 0) {
            this.j = motionEvent.getY();
            this.k = motionEvent.getY();
            this.l = true;
            this.m = false;
            if (action == 0) {
                return false;
            }
        }
        return z2;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.mLayoutManager.setRowOffsetMode(1);
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        View focusedChild = this.mLayoutManager.getFocusedChild();
        View childAt = this.mLayoutManager.getChildAt(0);
        super.onLayout(z, i, i2, i3, i4);
        RecyclerView.Adapter<? extends RecyclerView.ViewHolder> adapter = this.mAdapter;
        if (adapter != null) {
            int itemCount = adapter.getItemCount();
            if (Log.isLoggable("PagedListView", 3)) {
                Log.d("PagedListView", String.format("onLayout hasFocus: %s, mLastItemCount: %s, itemCount: %s, focusedChild: %s, firstBorn: %s, isInTouchMode: %s, mNeedsFocus: %s", Boolean.valueOf(hasFocus()), Integer.valueOf(this.h), Integer.valueOf(itemCount), focusedChild, childAt, Boolean.valueOf(isInTouchMode()), Boolean.valueOf(this.i)));
            }
            updateMaxItems();
            if (this.i && itemCount > 0) {
                if (focusedChild == null) {
                    requestFocus();
                }
                this.i = false;
            }
            if (itemCount > this.h && focusedChild == childAt && getContext().getResources().getBoolean(R.bool.has_wheel)) {
                requestFocus();
            }
            this.h = itemCount;
        }
        updatePaginationButtons(false);
    }

    public int positionOf(View view) {
        if (view == null || view.getParent() != this.mRecyclerView) {
            return -1;
        }
        return this.mLayoutManager.getPosition(view);
    }

    public void removeDefaultItemDecoration() {
        this.mRecyclerView.removeItemDecoration(this.f);
    }

    public void removeItemDecoration(RecyclerView.ItemDecoration itemDecoration) {
        this.mRecyclerView.removeItemDecoration(itemDecoration);
    }

    public void removeOnItemTouchListener(RecyclerView.OnItemTouchListener onItemTouchListener) {
        this.mRecyclerView.removeOnItemTouchListener(onItemTouchListener);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestChildFocus(View view, View view2) {
        super.requestChildFocus(view, view2);
        this.mLayoutManager.setRowOffsetMode(0);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean requestFocus(int i, Rect rect) {
        if (getContext().getResources().getBoolean(R.bool.has_wheel)) {
            this.i = true;
        }
        return super.requestFocus(i, rect);
    }

    public void resetMaxPages() {
        this.e = getDefaultMaxPages();
        updateMaxItems();
    }

    public void scrollToPosition(int i) {
        this.mLayoutManager.scrollToPosition(i);
        this.mHandler.post(this.o);
    }

    public void setAdapter(RecyclerView.Adapter<? extends RecyclerView.ViewHolder> adapter) {
        if (adapter instanceof ItemCap) {
            this.mAdapter = adapter;
            this.mRecyclerView.setAdapter(adapter);
            updateMaxItems();
        } else {
            String canonicalName = adapter.getClass().getCanonicalName();
            StringBuilder sb = new StringBuilder(String.valueOf(canonicalName).length() + 40);
            sb.append("ERROR: adapter [");
            sb.append(canonicalName);
            sb.append("] MUST implement ItemCap");
            throw new IllegalArgumentException(sb.toString());
        }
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
        this.c.setDayNightStyle(i);
        this.f.updateDividerColor();
    }

    public void setDefaultItemDecoration(Decoration decoration) {
        removeDefaultItemDecoration();
        this.f = decoration;
        addItemDecoration(decoration);
    }

    public void setDefaultMaxPages(int i) {
        this.g = i;
    }

    @Deprecated
    public void setLightMode() {
        setDayNightStyle(2);
    }

    public void setListViewStartEndPadding(int i, int i2) {
        int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.car_card_margin);
        int iMax = Math.max(i - (this.a ? dimensionPixelSize : 0), 0);
        if (!this.b) {
            dimensionPixelSize = 0;
        }
        int iMax2 = Math.max(i2 - dimensionPixelSize, 0);
        CarRecyclerView carRecyclerView = this.mRecyclerView;
        carRecyclerView.setPaddingRelative(iMax, carRecyclerView.getPaddingTop(), iMax2, this.mRecyclerView.getPaddingBottom());
        CarRecyclerView carRecyclerView2 = this.mRecyclerView;
        carRecyclerView2.setClipToPadding(carRecyclerView2.getClipChildren());
    }

    public void setMaxPages(int i) {
        this.e = i;
        updateMaxItems();
    }

    public void setOnScrollListener(OnScrollListener onScrollListener) {
        this.mOnScrollListener = onScrollListener;
        this.mLayoutManager.setOnScrollListener(onScrollListener);
    }

    protected boolean shouldEnablePageDownButton() {
        return !this.mLayoutManager.isAtBottom();
    }

    protected boolean shouldEnablePageUpButton() {
        return !this.mLayoutManager.isAtTop();
    }

    protected void updateMaxItems() {
        RecyclerView.Adapter<? extends RecyclerView.ViewHolder> adapter = this.mAdapter;
        if (adapter == null) {
            return;
        }
        int itemCount = adapter.getItemCount();
        updateRowsPerPage();
        this.mAdapter.setMaxItems(calculateMaxItemCount());
        int itemCount2 = this.mAdapter.getItemCount();
        if (itemCount2 != itemCount) {
            RecyclerView.Adapter<? extends RecyclerView.ViewHolder> adapter2 = this.mAdapter;
            if (itemCount2 < itemCount) {
                adapter2.notifyItemRangeRemoved(itemCount2, itemCount - itemCount2);
            } else {
                adapter2.notifyItemRangeInserted(itemCount, itemCount2 - itemCount);
            }
        }
    }

    protected void updatePaginationButtons(boolean z) {
        PagedScrollBarView pagedScrollBarView;
        int i;
        if (this.a) {
            if ((this.mLayoutManager.isAtTop() && this.mLayoutManager.isAtBottom()) || this.mLayoutManager.getItemCount() == 0) {
                pagedScrollBarView = this.c;
                i = 4;
            } else {
                pagedScrollBarView = this.c;
                i = 0;
            }
            pagedScrollBarView.setVisibility(i);
            this.c.setUpEnabled(shouldEnablePageUpButton());
            this.c.setDownEnabled(shouldEnablePageDownButton());
            this.c.setParameters(this.mRecyclerView.computeVerticalScrollRange(), this.mRecyclerView.computeVerticalScrollOffset(), this.mRecyclerView.computeVerticalScrollExtent(), z);
            invalidate();
        }
    }

    protected void updateRowsPerPage() {
        View childAt = this.mLayoutManager.getChildAt(0);
        if (childAt == null || childAt.getHeight() == 0) {
            this.d = 1;
        } else {
            this.d = Math.max(1, (getHeight() - getPaddingTop()) / childAt.getHeight());
        }
    }
}
