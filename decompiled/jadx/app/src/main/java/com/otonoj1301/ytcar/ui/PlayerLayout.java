package com.otonoj1301.ytcar.ui;

import android.content.Context;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.LinearLayout;
import java.lang.reflect.Array;
import java.util.Arrays;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes.dex */
public final class PlayerLayout extends LinearLayout {
    private static final long VOICE_DOUBLE_TAP_TIMEOUT_MS = 300;
    private Runnable bookmarkNext;
    private Runnable bookmarkPrevious;
    private boolean configuredGestureMappings;
    private boolean consumingVoiceDismissTouch;
    private boolean deferVoiceSingleTap;
    private final Runnable deliverSingleTap;
    private Runnable dismissEmptyVoice;
    private BooleanSupplier dismissEmptyVoiceOnTouch;
    private Runnable enterFullView;
    private boolean exitDelivered;
    private boolean fullscreen;
    private Runnable fullscreenExit;
    private View fullscreenGestureExclusion;
    private final Runnable[][] gestureMappings;
    private Consumer<Boolean> interaction;
    private long lastVoiceTapTime;
    private float lastVoiceTapX;
    private float lastVoiceTapY;
    private Runnable leaveFullView;
    private final Handler main;
    private Predicate<KeyEvent> mediaKeys;
    private Runnable mediaNext;
    private Runnable mediaPrevious;
    private float multiStartX;
    private float multiStartY;
    private boolean multiSwipeCandidate;
    private boolean multiSwipeConsumed;
    private int multiSwipeFingers;
    private boolean pendingSingleTap;
    private Runnable pendingSwipeGesture;
    private float pendingTapX;
    private float pendingTapY;
    private ScrubListener scrubListener;
    private boolean scrubbing;
    private Runnable singleTapAction;
    private float startX;
    private float startY;
    private boolean swipeCandidate;
    private boolean swipeConsumed;
    private boolean voiceCandidate;
    private boolean voiceConsumed;
    private long voiceDownTime;
    private View voiceGestureTarget;
    private Runnable voiceSearch;
    private boolean voiceSecondTap;
    private float voiceStartX;
    private float voiceStartY;

    public interface ScrubListener {
        void finish(boolean z);

        void move(float f);

        boolean start(int i);
    }

    public PlayerLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.gestureMappings = (Runnable[][]) Array.newInstance((Class<?>) Runnable.class, 4, 4);
        this.main = new Handler(Looper.getMainLooper());
        this.deliverSingleTap = new Runnable() { // from class: com.otonoj1301.ytcar.ui.PlayerLayout$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.deliverPendingSingleTap();
            }
        };
        this.lastVoiceTapTime = -1L;
    }

    public void setInteractionListener(Consumer<Boolean> consumer) {
        this.interaction = consumer;
    }

    public void setMediaKeyListener(Predicate<KeyEvent> predicate) {
        this.mediaKeys = predicate;
    }

    public void setVoiceSearchGesture(Runnable runnable) {
        setVoiceSearchGesture(null, runnable);
    }

    public void setVoiceSearchGesture(View view, Runnable runnable) {
        this.voiceGestureTarget = view;
        this.voiceSearch = runnable;
    }

    public void setEmptyVoiceTouchDismiss(BooleanSupplier booleanSupplier, Runnable runnable) {
        this.dismissEmptyVoiceOnTouch = booleanSupplier;
        this.dismissEmptyVoice = runnable;
    }

    public void setFullscreenGestureExclusion(View view) {
        this.fullscreenGestureExclusion = view;
    }

    public void setMultiFingerGestures(Runnable runnable, Runnable runnable2, Runnable runnable3, Runnable runnable4, Runnable runnable5, Runnable runnable6) {
        this.enterFullView = runnable;
        this.leaveFullView = runnable2;
        this.mediaNext = runnable3;
        this.mediaPrevious = runnable4;
        this.bookmarkNext = runnable5;
        this.bookmarkPrevious = runnable6;
    }

    public void clearGestureMappings() {
        this.configuredGestureMappings = true;
        for (Runnable[] runnableArr : this.gestureMappings) {
            Arrays.fill(runnableArr, (Object) null);
        }
    }

    public void setSwipeGesture(int i, int i2, Runnable runnable) {
        if (i < 1 || i > 3 || i2 < 0 || i2 > 3) {
            return;
        }
        this.configuredGestureMappings = true;
        this.gestureMappings[i][i2] = runnable;
    }

    public void setTapGestures(Runnable runnable, Runnable runnable2) {
        this.singleTapAction = runnable;
        this.voiceSearch = runnable2;
    }

    public void setScrubListener(ScrubListener scrubListener) {
        this.scrubListener = scrubListener;
    }

    private boolean dismissEmptyVoiceOnTouch(MotionEvent motionEvent) {
        BooleanSupplier booleanSupplier;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0 && (booleanSupplier = this.dismissEmptyVoiceOnTouch) != null && booleanSupplier.getAsBoolean()) {
            cancelPendingSingleTap();
            this.lastVoiceTapTime = -1L;
            this.voiceCandidate = false;
            this.voiceConsumed = false;
            this.consumingVoiceDismissTouch = true;
            Runnable runnable = this.dismissEmptyVoice;
            if (runnable != null) {
                runnable.run();
            }
        }
        if (!this.consumingVoiceDismissTouch) {
            return false;
        }
        if (actionMasked == 1 || actionMasked == 3) {
            this.consumingVoiceDismissTouch = false;
        }
        return true;
    }

    private boolean insideVoiceTarget(MotionEvent motionEvent) {
        View view = this.voiceGestureTarget;
        if (view == null) {
            return true;
        }
        if (view.getVisibility() != 0) {
            return false;
        }
        Rect rect = new Rect();
        this.voiceGestureTarget.getDrawingRect(rect);
        offsetDescendantRectToMyCoords(this.voiceGestureTarget, rect);
        return rect.contains(Math.round(motionEvent.getX()), Math.round(motionEvent.getY()));
    }

    private boolean insideFullscreenGestureExclusion(MotionEvent motionEvent) {
        View view = this.fullscreenGestureExclusion;
        if (view == null || view.getVisibility() != 0) {
            return false;
        }
        Rect rect = new Rect();
        if (!this.fullscreenGestureExclusion.getGlobalVisibleRect(rect)) {
            return false;
        }
        int[] iArr = new int[2];
        getLocationOnScreen(iArr);
        return rect.contains(iArr[0] + Math.round(motionEvent.getX()), iArr[1] + Math.round(motionEvent.getY()));
    }

    /* JADX WARN: Code restructure failed: missing block: B:13:0x001f, code lost:
    
        r5 = true;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean trackVoiceDoubleTap(MotionEvent motionEvent) {
        boolean z;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            if (this.voiceSearch != null) {
                z = this.fullscreen ? false : false;
            }
            this.voiceCandidate = z;
            this.voiceConsumed = false;
            this.voiceSecondTap = false;
            if (!z) {
                this.lastVoiceTapTime = -1L;
                return false;
            }
            this.voiceDownTime = motionEvent.getEventTime();
            this.voiceStartX = motionEvent.getX();
            this.voiceStartY = motionEvent.getY();
            if (this.voiceCandidate && this.lastVoiceTapTime >= 0) {
                long eventTime = motionEvent.getEventTime() - this.lastVoiceTapTime;
                float f = getResources().getDisplayMetrics().density * 64.0f;
                if (eventTime <= Math.max(ViewConfiguration.getDoubleTapTimeout(), VOICE_DOUBLE_TAP_TIMEOUT_MS) && Math.hypot(motionEvent.getX() - this.lastVoiceTapX, motionEvent.getY() - this.lastVoiceTapY) <= f) {
                    cancelPendingSingleTap();
                    this.voiceSecondTap = true;
                    this.voiceConsumed = true;
                    this.lastVoiceTapTime = -1L;
                    this.swipeCandidate = false;
                    return false;
                }
                deliverPendingSingleTap();
                this.lastVoiceTapTime = -1L;
            }
        }
        if (!this.voiceCandidate) {
            return false;
        }
        if (actionMasked == 3 || motionEvent.getPointerCount() != 1 || this.swipeConsumed) {
            this.voiceCandidate = false;
            this.voiceSecondTap = false;
            this.voiceConsumed = false;
            this.lastVoiceTapTime = -1L;
            return false;
        }
        if (Math.hypot(motionEvent.getX() - this.voiceStartX, motionEvent.getY() - this.voiceStartY) > getResources().getDisplayMetrics().density * 32.0f) {
            this.voiceCandidate = false;
            this.lastVoiceTapTime = -1L;
            return false;
        }
        if (actionMasked != 1) {
            return false;
        }
        this.voiceCandidate = false;
        if (motionEvent.getEventTime() - this.voiceDownTime > ViewConfiguration.getLongPressTimeout()) {
            this.voiceSecondTap = false;
            this.voiceConsumed = false;
            this.lastVoiceTapTime = -1L;
            return false;
        }
        if (this.voiceSecondTap) {
            this.voiceSecondTap = false;
            return true;
        }
        this.lastVoiceTapTime = motionEvent.getEventTime();
        this.lastVoiceTapX = motionEvent.getX();
        this.lastVoiceTapY = motionEvent.getY();
        this.deferVoiceSingleTap = true;
        return false;
    }

    private void scheduleSingleTap(MotionEvent motionEvent) {
        cancelPendingSingleTap();
        this.pendingSingleTap = true;
        this.pendingTapX = motionEvent.getX();
        this.pendingTapY = motionEvent.getY();
        this.main.postDelayed(this.deliverSingleTap, VOICE_DOUBLE_TAP_TIMEOUT_MS);
    }

    private void cancelPendingSingleTap() {
        this.main.removeCallbacks(this.deliverSingleTap);
        this.pendingSingleTap = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void deliverPendingSingleTap() {
        Runnable runnable;
        if (this.pendingSingleTap) {
            this.pendingSingleTap = false;
            this.main.removeCallbacks(this.deliverSingleTap);
            if (this.fullscreen && (runnable = this.singleTapAction) != null) {
                runnable.run();
                return;
            }
            long jUptimeMillis = SystemClock.uptimeMillis();
            MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 0, this.pendingTapX, this.pendingTapY, 0);
            MotionEvent motionEventObtain2 = MotionEvent.obtain(jUptimeMillis, 10 + jUptimeMillis, 1, this.pendingTapX, this.pendingTapY, 0);
            super.dispatchTouchEvent(motionEventObtain);
            super.dispatchTouchEvent(motionEventObtain2);
            motionEventObtain.recycle();
            motionEventObtain2.recycle();
        }
    }

    public void setFullscreenGesture(boolean z, Runnable runnable) {
        if (!z && this.scrubbing) {
            this.scrubbing = false;
            this.swipeConsumed = false;
            this.scrubListener.finish(true);
        }
        this.fullscreen = z;
        this.fullscreenExit = runnable;
        if (z) {
            return;
        }
        this.swipeCandidate = false;
    }

    private void trackSwipe(MotionEvent motionEvent) {
        ScrubListener scrubListener;
        int actionMasked = motionEvent.getActionMasked();
        if (this.scrubbing) {
            if (motionEvent.getPointerCount() == 1 && actionMasked != 3 && actionMasked != 0) {
                if (actionMasked == 2 || actionMasked == 1) {
                    this.scrubListener.move((motionEvent.getX() - this.startX) / Math.max(1, getWidth()));
                    return;
                }
                return;
            }
            this.scrubbing = false;
            this.swipeCandidate = false;
            this.swipeConsumed = false;
            this.scrubListener.finish(true);
        }
        if (actionMasked == 0) {
            this.exitDelivered = false;
            this.swipeConsumed = false;
            this.pendingSwipeGesture = null;
            this.startX = motionEvent.getX();
            this.startY = motionEvent.getY();
            this.swipeCandidate = this.fullscreen && !insideFullscreenGestureExclusion(motionEvent);
        } else if (motionEvent.getPointerCount() != 1 || actionMasked == 3) {
            this.swipeCandidate = false;
        }
        if (this.swipeCandidate && actionMasked == 2) {
            float x = motionEvent.getX() - this.startX;
            float y = motionEvent.getY() - this.startY;
            if (Math.hypot(x, y) >= Math.min(getResources().getDisplayMetrics().density * 72.0f, Math.min(getWidth(), getHeight()) / 4.0f)) {
                int iDirection = direction(x, y);
                if ((iDirection == 2 || iDirection == 3) && (scrubListener = this.scrubListener) != null && scrubListener.start(iDirection)) {
                    this.exitDelivered = true;
                    this.swipeConsumed = true;
                    this.scrubbing = true;
                    this.pendingSwipeGesture = null;
                    cancelPendingSingleTap();
                    this.voiceCandidate = false;
                    this.lastVoiceTapTime = -1L;
                    this.scrubListener.move(x / Math.max(1, getWidth()));
                    return;
                }
                Runnable runnable = this.configuredGestureMappings ? this.gestureMappings[1][iDirection] : this.fullscreenExit;
                this.pendingSwipeGesture = runnable;
                this.swipeConsumed = runnable != null;
            }
        }
    }

    private int direction(float f, float f2) {
        if (Math.abs(f) >= Math.abs(f2)) {
            return f < 0.0f ? 2 : 3;
        }
        return f2 < 0.0f ? 0 : 1;
    }

    private float centroidX(MotionEvent motionEvent) {
        float x = 0.0f;
        for (int i = 0; i < motionEvent.getPointerCount(); i++) {
            x += motionEvent.getX(i);
        }
        return x / motionEvent.getPointerCount();
    }

    private float centroidY(MotionEvent motionEvent) {
        float y = 0.0f;
        for (int i = 0; i < motionEvent.getPointerCount(); i++) {
            y += motionEvent.getY(i);
        }
        return y / motionEvent.getPointerCount();
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0100  */
    private boolean trackMultiFingerSwipe(MotionEvent motionEvent) {
        Runnable runnable;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.multiSwipeConsumed = false;
            this.multiSwipeCandidate = false;
            this.multiSwipeFingers = 0;
        } else if (actionMasked == 5) {
            int pointerCount = motionEvent.getPointerCount();
            if (pointerCount == 2 || pointerCount == 3) {
                this.multiSwipeCandidate = true;
                this.multiSwipeConsumed = false;
                this.multiSwipeFingers = pointerCount;
                this.multiStartX = centroidX(motionEvent);
                this.multiStartY = centroidY(motionEvent);
                cancelPendingSingleTap();
                this.lastVoiceTapTime = -1L;
            } else {
                this.multiSwipeCandidate = false;
            }
        }
        if (this.multiSwipeCandidate && !this.multiSwipeConsumed && actionMasked == 2 && motionEvent.getPointerCount() == this.multiSwipeFingers) {
            float fCentroidX = centroidX(motionEvent) - this.multiStartX;
            float fCentroidY = centroidY(motionEvent) - this.multiStartY;
            float fMax = Math.max(1.0f, Math.min(getResources().getDisplayMetrics().density * 72.0f, Math.min(getWidth(), getHeight()) / 4.0f));
            if (this.configuredGestureMappings) {
                if (Math.max(Math.abs(fCentroidX), Math.abs(fCentroidY)) >= fMax) {
                    runnable = this.gestureMappings[this.multiSwipeFingers][direction(fCentroidX, fCentroidY)];
                } else {
                    runnable = null;
                }
            } else if (this.multiSwipeFingers == 2) {
                if (Math.abs(fCentroidX) >= Math.abs(fCentroidY) && Math.abs(fCentroidX) >= fMax) {
                    runnable = fCentroidX > 0.0f ? this.mediaPrevious : this.mediaNext;
                } else if (Math.abs(fCentroidY) <= Math.abs(fCentroidX) || Math.abs(fCentroidY) < fMax) {
                    runnable = null;
                } else {
                    runnable = fCentroidY < 0.0f ? this.enterFullView : this.leaveFullView;
                }
            } else if (Math.abs(fCentroidX) < Math.abs(fCentroidY) || Math.abs(fCentroidX) < fMax) {
                runnable = null;
            } else {
                runnable = fCentroidX > 0.0f ? this.bookmarkPrevious : this.bookmarkNext;
            }
            if (runnable != null) {
                this.multiSwipeConsumed = true;
                this.swipeCandidate = false;
                this.voiceCandidate = false;
                runnable.run();
            }
        }
        boolean z = this.multiSwipeConsumed;
        if (actionMasked == 6 && !z) {
            this.multiSwipeCandidate = false;
        }
        if (actionMasked != 1 && actionMasked != 3) {
            return z;
        }
        this.multiSwipeCandidate = false;
        this.multiSwipeConsumed = false;
        this.multiSwipeFingers = 0;
        return z;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.voiceConsumed) {
            return true;
        }
        boolean zTrackMultiFingerSwipe = trackMultiFingerSwipe(motionEvent);
        trackSwipe(motionEvent);
        return zTrackMultiFingerSwipe || this.swipeConsumed || super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.voiceConsumed) {
            return true;
        }
        boolean zTrackMultiFingerSwipe = trackMultiFingerSwipe(motionEvent);
        trackSwipe(motionEvent);
        if (zTrackMultiFingerSwipe) {
            return true;
        }
        if (this.scrubbing) {
            if (motionEvent.getActionMasked() == 1) {
                this.scrubbing = false;
                this.swipeCandidate = false;
                this.swipeConsumed = false;
                this.scrubListener.finish(false);
            }
            return true;
        }
        if (!this.swipeConsumed) {
            return this.swipeCandidate || super.onTouchEvent(motionEvent);
        }
        if (!this.exitDelivered) {
            this.exitDelivered = true;
            Runnable runnable = this.pendingSwipeGesture;
            if (runnable != null) {
                runnable.run();
            }
        }
        if (motionEvent.getActionMasked() == 1 || motionEvent.getActionMasked() == 3) {
            this.swipeCandidate = false;
            this.swipeConsumed = false;
        }
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestDisallowInterceptTouchEvent(boolean z) {
        super.requestDisallowInterceptTouchEvent(z && !((this.fullscreen && this.swipeCandidate) || this.multiSwipeCandidate));
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        boolean zDispatchTouchEvent;
        Runnable runnable;
        if (dismissEmptyVoiceOnTouch(motionEvent)) {
            return true;
        }
        boolean z = this.multiSwipeCandidate || trackMultiFingerSwipe(motionEvent);
        if (motionEvent.getActionMasked() == 5 && motionEvent.getPointerCount() >= 2) {
            super.requestDisallowInterceptTouchEvent(false);
        }
        boolean zTrackVoiceDoubleTap = trackVoiceDoubleTap(motionEvent);
        boolean z2 = this.deferVoiceSingleTap;
        this.deferVoiceSingleTap = false;
        boolean z3 = this.voiceCandidate;
        boolean z4 = this.voiceConsumed;
        if (zTrackVoiceDoubleTap) {
            super.requestDisallowInterceptTouchEvent(false);
        }
        if (this.interaction != null) {
            int actionMasked = motionEvent.getActionMasked();
            this.interaction.accept(Boolean.valueOf((actionMasked == 1 || actionMasked == 3) ? false : true));
        }
        if (z2) {
            MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
            motionEventObtain.setAction(3);
            zDispatchTouchEvent = super.dispatchTouchEvent(motionEventObtain);
            motionEventObtain.recycle();
            scheduleSingleTap(motionEvent);
        } else {
            zDispatchTouchEvent = super.dispatchTouchEvent(motionEvent);
        }
        if (zTrackVoiceDoubleTap && (runnable = this.voiceSearch) != null) {
            runnable.run();
        }
        if (motionEvent.getActionMasked() == 1 || motionEvent.getActionMasked() == 3) {
            this.voiceConsumed = false;
        }
        return zDispatchTouchEvent || z2 || z4 || z3 || z;
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        Consumer<Boolean> consumer = this.interaction;
        if (consumer != null) {
            consumer.accept(Boolean.valueOf(keyEvent.getAction() == 0));
        }
        Predicate<KeyEvent> predicate = this.mediaKeys;
        if (predicate == null || !predicate.test(keyEvent)) {
            return super.dispatchKeyEvent(keyEvent);
        }
        return true;
    }
}
