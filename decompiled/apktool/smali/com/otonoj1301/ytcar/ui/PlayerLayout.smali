.class public final Lcom/otonoj1301/ytcar/ui/PlayerLayout;
.super Landroid/widget/LinearLayout;
.source "PlayerLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;
    }
.end annotation


# static fields
.field private static final VOICE_DOUBLE_TAP_TIMEOUT_MS:J = 0x12cL


# instance fields
.field private bookmarkNext:Ljava/lang/Runnable;

.field private bookmarkPrevious:Ljava/lang/Runnable;

.field private configuredGestureMappings:Z

.field private consumingVoiceDismissTouch:Z

.field private deferVoiceSingleTap:Z

.field private final deliverSingleTap:Ljava/lang/Runnable;

.field private dismissEmptyVoice:Ljava/lang/Runnable;

.field private dismissEmptyVoiceOnTouch:Ljava/util/function/BooleanSupplier;

.field private enterFullView:Ljava/lang/Runnable;

.field private exitDelivered:Z

.field private fullscreen:Z

.field private fullscreenExit:Ljava/lang/Runnable;

.field private fullscreenGestureExclusion:Landroid/view/View;

.field private final gestureMappings:[[Ljava/lang/Runnable;

.field private interaction:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private lastVoiceTapTime:J

.field private lastVoiceTapX:F

.field private lastVoiceTapY:F

.field private leaveFullView:Ljava/lang/Runnable;

.field private final main:Landroid/os/Handler;

.field private mediaKeys:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Landroid/view/KeyEvent;",
            ">;"
        }
    .end annotation
.end field

.field private mediaNext:Ljava/lang/Runnable;

.field private mediaPrevious:Ljava/lang/Runnable;

.field private multiStartX:F

.field private multiStartY:F

.field private multiSwipeCandidate:Z

.field private multiSwipeConsumed:Z

.field private multiSwipeFingers:I

.field private pendingSingleTap:Z

.field private pendingSwipeGesture:Ljava/lang/Runnable;

.field private pendingTapX:F

.field private pendingTapY:F

.field private scrubListener:Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;

.field private scrubbing:Z

.field private singleTapAction:Ljava/lang/Runnable;

.field private startX:F

.field private startY:F

.field private swipeCandidate:Z

.field private swipeConsumed:Z

.field private voiceCandidate:Z

.field private voiceConsumed:Z

.field private voiceDownTime:J

.field private voiceGestureTarget:Landroid/view/View;

.field private voiceSearch:Ljava/lang/Runnable;

.field private voiceSecondTap:Z

.field private voiceStartX:F

.field private voiceStartY:F


# direct methods
.method public static synthetic $r8$lambda$9g-0hV90nQUV6kDHafZz5Ie2Ju4(Lcom/otonoj1301/ytcar/ui/PlayerLayout;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->deliverPendingSingleTap()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 58
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x2

    .line 26
    new-array p1, p1, [I

    const/4 p2, 0x1

    const/4 v0, 0x4

    aput v0, p1, p2

    const/4 p2, 0x0

    aput v0, p1, p2

    const-class p2, Ljava/lang/Runnable;

    invoke-static {p2, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->gestureMappings:[[Ljava/lang/Runnable;

    .line 52
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->main:Landroid/os/Handler;

    .line 53
    new-instance p1, Lcom/otonoj1301/ytcar/ui/PlayerLayout$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout$$ExternalSyntheticLambda0;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerLayout;)V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->deliverSingleTap:Ljava/lang/Runnable;

    const-wide/16 p1, -0x1

    .line 54
    iput-wide p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    return-void
.end method

.method private cancelPendingSingleTap()V
    .locals 2

    .line 220
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->deliverSingleTap:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 221
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingSingleTap:Z

    return-void
.end method

.method private centroidX(Landroid/view/MotionEvent;)F
    .locals 2

    const/4 p0, 0x0

    const/4 v0, 0x0

    .line 305
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    add-float/2addr p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 306
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p0, p1

    return p0
.end method

.method private centroidY(Landroid/view/MotionEvent;)F
    .locals 2

    const/4 p0, 0x0

    const/4 v0, 0x0

    .line 311
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    add-float/2addr p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 312
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p0, p1

    return p0
.end method

.method private deliverPendingSingleTap()V
    .locals 9

    .line 225
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingSingleTap:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 226
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingSingleTap:Z

    .line 227
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->deliverSingleTap:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 228
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->fullscreen:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->singleTapAction:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 229
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 232
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 233
    iget v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingTapX:F

    iget v7, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingTapY:F

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-wide v3, v1

    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    const-wide/16 v3, 0xa

    add-long/2addr v3, v1

    .line 235
    iget v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingTapX:F

    iget v7, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingTapY:F

    const/4 v5, 0x1

    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v1

    .line 237
    invoke-super {p0, v0}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 238
    invoke-super {p0, v1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 239
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 240
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    return-void
.end method

.method private direction(FF)I
    .locals 1

    .line 298
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float p0, p0, v0

    const/4 v0, 0x0

    if-ltz p0, :cond_1

    cmpg-float p0, p1, v0

    if-gez p0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    const/4 p0, 0x3

    return p0

    :cond_1
    cmpg-float p0, p2, v0

    if-gez p0, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private dismissEmptyVoiceOnTouch(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 108
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 109
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->dismissEmptyVoiceOnTouch:Ljava/util/function/BooleanSupplier;

    if-eqz v2, :cond_0

    .line 110
    invoke-interface {v2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 111
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->cancelPendingSingleTap()V

    const-wide/16 v2, -0x1

    .line 112
    iput-wide v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    .line 113
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceCandidate:Z

    .line 114
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceConsumed:Z

    .line 115
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->consumingVoiceDismissTouch:Z

    .line 116
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->dismissEmptyVoice:Ljava/lang/Runnable;

    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 118
    :cond_0
    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->consumingVoiceDismissTouch:Z

    if-nez v2, :cond_1

    return v1

    :cond_1
    if-eq p1, v0, :cond_2

    const/4 v2, 0x3

    if-ne p1, v2, :cond_3

    .line 120
    :cond_2
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->consumingVoiceDismissTouch:Z

    :cond_3
    return v0
.end method

.method private insideFullscreenGestureExclusion(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 134
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->fullscreenGestureExclusion:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 135
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 137
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->fullscreenGestureExclusion:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x2

    .line 138
    new-array v2, v2, [I

    .line 139
    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getLocationOnScreen([I)V

    .line 140
    aget p0, v2, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr p0, v1

    const/4 v1, 0x1

    aget v1, v2, v1

    .line 141
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr v1, p1

    .line 140
    invoke-virtual {v0, p0, v1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method private insideVoiceTarget(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 125
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceGestureTarget:Landroid/view/View;

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 126
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 127
    :cond_1
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 128
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceGestureTarget:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 129
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceGestureTarget:Landroid/view/View;

    invoke-virtual {p0, v1, v0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 130
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p0, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p0

    return p0
.end method

.method private scheduleSingleTap(Landroid/view/MotionEvent;)V
    .locals 2

    .line 212
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->cancelPendingSingleTap()V

    const/4 v0, 0x1

    .line 213
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingSingleTap:Z

    .line 214
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingTapX:F

    .line 215
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingTapY:F

    .line 216
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->deliverSingleTap:Ljava/lang/Runnable;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private trackMultiFingerSwipe(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 316
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-nez v0, :cond_0

    .line 318
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeConsumed:Z

    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeCandidate:Z

    .line 319
    iput v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeFingers:I

    goto :goto_1

    :cond_0
    const/4 v5, 0x5

    if-ne v0, v5, :cond_3

    .line 321
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    if-eq v5, v3, :cond_2

    if-ne v5, v1, :cond_1

    goto :goto_0

    .line 331
    :cond_1
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeCandidate:Z

    goto :goto_1

    .line 323
    :cond_2
    :goto_0
    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeCandidate:Z

    .line 324
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeConsumed:Z

    .line 325
    iput v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeFingers:I

    .line 326
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->centroidX(Landroid/view/MotionEvent;)F

    move-result v5

    iput v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiStartX:F

    .line 327
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->centroidY(Landroid/view/MotionEvent;)F

    move-result v5

    iput v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiStartY:F

    .line 328
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->cancelPendingSingleTap()V

    const-wide/16 v5, -0x1

    .line 329
    iput-wide v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    .line 335
    :cond_3
    :goto_1
    iget-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeCandidate:Z

    if-eqz v5, :cond_b

    iget-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeConsumed:Z

    if-nez v5, :cond_b

    if-ne v0, v3, :cond_b

    .line 336
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    iget v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeFingers:I

    if-ne v5, v6, :cond_b

    .line 337
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->centroidX(Landroid/view/MotionEvent;)F

    move-result v5

    iget v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiStartX:F

    sub-float/2addr v5, v6

    .line 338
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->centroidY(Landroid/view/MotionEvent;)F

    move-result p1

    iget v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiStartY:F

    sub-float/2addr p1, v6

    .line 339
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x42900000    # 72.0f

    mul-float/2addr v6, v7

    .line 340
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getWidth()I

    move-result v7

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getHeight()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x40800000    # 4.0f

    div-float/2addr v7, v8

    .line 339
    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 342
    iget-boolean v7, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->configuredGestureMappings:Z

    if-eqz v7, :cond_4

    .line 343
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->max(FF)F

    move-result v3

    cmpl-float v3, v3, v6

    if-ltz v3, :cond_a

    .line 344
    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->gestureMappings:[[Ljava/lang/Runnable;

    iget v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeFingers:I

    aget-object v3, v3, v6

    invoke-direct {p0, v5, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->direction(FF)I

    move-result p1

    aget-object p1, v3, p1

    goto :goto_2

    .line 345
    :cond_4
    iget v7, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeFingers:I

    const/4 v8, 0x0

    if-ne v7, v3, :cond_8

    .line 346
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpl-float v3, v3, v7

    if-ltz v3, :cond_6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v6

    if-ltz v3, :cond_6

    cmpl-float p1, v5, v8

    if-lez p1, :cond_5

    .line 347
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->mediaPrevious:Ljava/lang/Runnable;

    goto :goto_2

    :cond_5
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->mediaNext:Ljava/lang/Runnable;

    goto :goto_2

    .line 348
    :cond_6
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v3, v3, v5

    if-lez v3, :cond_a

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v6

    if-ltz v3, :cond_a

    cmpg-float p1, p1, v8

    if-gez p1, :cond_7

    .line 349
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->enterFullView:Ljava/lang/Runnable;

    goto :goto_2

    :cond_7
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->leaveFullView:Ljava/lang/Runnable;

    goto :goto_2

    .line 350
    :cond_8
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, v3, p1

    if-ltz p1, :cond_a

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v6

    if-ltz p1, :cond_a

    cmpl-float p1, v5, v8

    if-lez p1, :cond_9

    .line 351
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->bookmarkPrevious:Ljava/lang/Runnable;

    goto :goto_2

    :cond_9
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->bookmarkNext:Ljava/lang/Runnable;

    goto :goto_2

    :cond_a
    const/4 p1, 0x0

    :goto_2
    if-eqz p1, :cond_b

    .line 354
    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeConsumed:Z

    .line 355
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    .line 356
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceCandidate:Z

    .line 357
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 361
    :cond_b
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeConsumed:Z

    const/4 v3, 0x6

    if-ne v0, v3, :cond_c

    if-nez p1, :cond_c

    .line 363
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeCandidate:Z

    :cond_c
    if-eq v0, v2, :cond_e

    if-ne v0, v1, :cond_d

    goto :goto_3

    :cond_d
    return p1

    .line 365
    :cond_e
    :goto_3
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeCandidate:Z

    .line 366
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeConsumed:Z

    .line 367
    iput v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeFingers:I

    return p1
.end method

.method private trackSwipe(Landroid/view/MotionEvent;)V
    .locals 11

    .line 253
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 254
    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubbing:Z

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_3

    .line 255
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-ne v1, v5, :cond_2

    if-eq v0, v3, :cond_2

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-eq v0, v2, :cond_1

    if-ne v0, v5, :cond_c

    .line 262
    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubListener:Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->startX:F

    sub-float/2addr p1, v1

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getWidth()I

    move-result p0

    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p1, p0

    invoke-interface {v0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;->move(F)V

    return-void

    .line 257
    :cond_2
    :goto_0
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubbing:Z

    .line 258
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeConsumed:Z

    .line 259
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubListener:Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;

    invoke-interface {v1, v5}, Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;->finish(Z)V

    :cond_3
    const/4 v1, 0x0

    if-nez v0, :cond_5

    .line 267
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->exitDelivered:Z

    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeConsumed:Z

    .line 268
    iput-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingSwipeGesture:Ljava/lang/Runnable;

    .line 269
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    iput v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->startX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    iput v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->startY:F

    .line 271
    iget-boolean v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->fullscreen:Z

    if-eqz v6, :cond_4

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->insideFullscreenGestureExclusion(Landroid/view/MotionEvent;)Z

    move-result v6

    if-nez v6, :cond_4

    move v6, v5

    goto :goto_1

    :cond_4
    move v6, v4

    :goto_1
    iput-boolean v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    goto :goto_2

    .line 272
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v6

    if-ne v6, v5, :cond_6

    if-ne v0, v3, :cond_7

    :cond_6
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    .line 273
    :cond_7
    :goto_2
    iget-boolean v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    if-eqz v6, :cond_c

    if-ne v0, v2, :cond_c

    .line 274
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->startX:F

    sub-float/2addr v0, v6

    .line 275
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->startY:F

    sub-float/2addr p1, v6

    .line 276
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x42900000    # 72.0f

    mul-float/2addr v6, v7

    .line 277
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getWidth()I

    move-result v7

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getHeight()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x40800000    # 4.0f

    div-float/2addr v7, v8

    .line 276
    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    float-to-double v7, v0

    float-to-double v9, p1

    .line 278
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    float-to-double v9, v6

    cmpl-double v6, v7, v9

    if-ltz v6, :cond_c

    .line 279
    invoke-direct {p0, v0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->direction(FF)I

    move-result p1

    if-eq p1, v2, :cond_8

    if-ne p1, v3, :cond_9

    .line 280
    :cond_8
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubListener:Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;

    if-eqz v2, :cond_9

    .line 281
    invoke-interface {v2, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;->start(I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 282
    iput-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->exitDelivered:Z

    iput-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeConsumed:Z

    iput-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubbing:Z

    .line 283
    iput-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingSwipeGesture:Ljava/lang/Runnable;

    .line 284
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->cancelPendingSingleTap()V

    .line 285
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceCandidate:Z

    const-wide/16 v1, -0x1

    .line 286
    iput-wide v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    .line 287
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubListener:Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getWidth()I

    move-result p0

    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v0, p0

    invoke-interface {p1, v0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;->move(F)V

    return-void

    .line 290
    :cond_9
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->configuredGestureMappings:Z

    if-eqz v0, :cond_a

    .line 291
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->gestureMappings:[[Ljava/lang/Runnable;

    aget-object v0, v0, v5

    aget-object p1, v0, p1

    goto :goto_3

    :cond_a
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->fullscreenExit:Ljava/lang/Runnable;

    :goto_3
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingSwipeGesture:Ljava/lang/Runnable;

    if-eqz p1, :cond_b

    move v4, v5

    .line 292
    :cond_b
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeConsumed:Z

    :cond_c
    return-void
.end method

.method private trackVoiceDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 145
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const-wide/16 v1, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_4

    .line 149
    iget-object v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceSearch:Ljava/lang/Runnable;

    if-eqz v5, :cond_1

    iget-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->fullscreen:Z

    if-eqz v5, :cond_0

    .line 150
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->insideFullscreenGestureExclusion(Landroid/view/MotionEvent;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->insideVoiceTarget(Landroid/view/MotionEvent;)Z

    move-result v5

    if-eqz v5, :cond_1

    :goto_0
    move v5, v3

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    iput-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceCandidate:Z

    .line 151
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceConsumed:Z

    .line 152
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceSecondTap:Z

    if-nez v5, :cond_2

    .line 154
    iput-wide v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    return v4

    .line 157
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceDownTime:J

    .line 158
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    iput v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceStartX:F

    .line 159
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    iput v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceStartY:F

    .line 160
    iget-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceCandidate:Z

    if-eqz v5, :cond_4

    iget-wide v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-ltz v5, :cond_4

    .line 161
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    sub-long/2addr v5, v7

    .line 162
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x42800000    # 64.0f

    mul-float/2addr v7, v8

    .line 163
    invoke-static {}, Landroid/view/ViewConfiguration;->getDoubleTapTimeout()I

    move-result v8

    int-to-long v8, v8

    const-wide/16 v10, 0x12c

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    cmp-long v5, v5, v8

    if-gtz v5, :cond_3

    .line 165
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    iget v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapX:F

    sub-float/2addr v5, v6

    float-to-double v5, v5

    .line 166
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    iget v9, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapY:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    .line 165
    invoke-static {v5, v6, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    float-to-double v7, v7

    cmpg-double v5, v5, v7

    if-gtz v5, :cond_3

    .line 167
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->cancelPendingSingleTap()V

    .line 168
    iput-boolean v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceSecondTap:Z

    .line 169
    iput-boolean v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceConsumed:Z

    .line 170
    iput-wide v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    .line 171
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    return v4

    .line 174
    :cond_3
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->deliverPendingSingleTap()V

    .line 175
    iput-wide v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    .line 178
    :cond_4
    iget-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceCandidate:Z

    if-nez v5, :cond_5

    return v4

    :cond_5
    const/4 v5, 0x3

    if-eq v0, v5, :cond_b

    .line 179
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    if-ne v5, v3, :cond_b

    iget-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeConsumed:Z

    if-eqz v5, :cond_6

    goto :goto_2

    .line 186
    :cond_6
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v6, 0x42000000    # 32.0f

    mul-float/2addr v5, v6

    .line 187
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    iget v7, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceStartX:F

    sub-float/2addr v6, v7

    float-to-double v6, v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    iget v9, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceStartY:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    float-to-double v8, v5

    cmpl-double v5, v6, v8

    if-lez v5, :cond_7

    .line 188
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceCandidate:Z

    .line 189
    iput-wide v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    return v4

    :cond_7
    if-eq v0, v3, :cond_8

    return v4

    .line 193
    :cond_8
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceCandidate:Z

    .line 194
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceDownTime:J

    sub-long/2addr v5, v7

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v0

    int-to-long v7, v0

    cmp-long v0, v5, v7

    if-lez v0, :cond_9

    .line 195
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceSecondTap:Z

    .line 196
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceConsumed:Z

    .line 197
    iput-wide v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    return v4

    .line 200
    :cond_9
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceSecondTap:Z

    if-eqz v0, :cond_a

    .line 201
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceSecondTap:Z

    return v3

    .line 204
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    .line 205
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapX:F

    .line 206
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapY:F

    .line 207
    iput-boolean v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->deferVoiceSingleTap:Z

    return v4

    .line 180
    :cond_b
    :goto_2
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceCandidate:Z

    .line 181
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceSecondTap:Z

    .line 182
    iput-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceConsumed:Z

    .line 183
    iput-wide v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->lastVoiceTapTime:J

    return v4
.end method


# virtual methods
.method public clearGestureMappings()V
    .locals 4

    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->configuredGestureMappings:Z

    .line 90
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->gestureMappings:[[Ljava/lang/Runnable;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p0, v1

    const/4 v3, 0x0

    .line 91
    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 442
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->interaction:Ljava/util/function/Consumer;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 443
    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->mediaKeys:Ljava/util/function/Predicate;

    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 444
    :cond_2
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 410
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->dismissEmptyVoiceOnTouch(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 411
    :cond_0
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->trackMultiFingerSwipe(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 412
    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeCandidate:Z

    const/4 v3, 0x0

    if-nez v2, :cond_2

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v3

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v1

    .line 413
    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v4, 0x5

    if-ne v2, v4, :cond_3

    .line 414
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    const/4 v4, 0x2

    if-lt v2, v4, :cond_3

    .line 415
    invoke-super {p0, v3}, Landroid/widget/LinearLayout;->requestDisallowInterceptTouchEvent(Z)V

    .line 416
    :cond_3
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->trackVoiceDoubleTap(Landroid/view/MotionEvent;)Z

    move-result v2

    .line 417
    iget-boolean v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->deferVoiceSingleTap:Z

    .line 418
    iput-boolean v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->deferVoiceSingleTap:Z

    .line 419
    iget-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceCandidate:Z

    .line 420
    iget-boolean v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceConsumed:Z

    if-eqz v2, :cond_4

    .line 422
    invoke-super {p0, v3}, Landroid/widget/LinearLayout;->requestDisallowInterceptTouchEvent(Z)V

    .line 423
    :cond_4
    iget-object v7, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->interaction:Ljava/util/function/Consumer;

    const/4 v8, 0x3

    if-eqz v7, :cond_6

    .line 424
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v7

    .line 425
    iget-object v9, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->interaction:Ljava/util/function/Consumer;

    if-eq v7, v1, :cond_5

    if-eq v7, v8, :cond_5

    move v7, v1

    goto :goto_2

    :cond_5
    move v7, v3

    :goto_2
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-interface {v9, v7}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_6
    if-eqz v4, :cond_7

    .line 429
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v7

    .line 430
    invoke-virtual {v7, v8}, Landroid/view/MotionEvent;->setAction(I)V

    .line 431
    invoke-super {p0, v7}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v9

    .line 432
    invoke-virtual {v7}, Landroid/view/MotionEvent;->recycle()V

    .line 433
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scheduleSingleTap(Landroid/view/MotionEvent;)V

    goto :goto_3

    .line 434
    :cond_7
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v9

    :goto_3
    if-eqz v2, :cond_8

    .line 435
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceSearch:Ljava/lang/Runnable;

    if-eqz v2, :cond_8

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 436
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-eq v2, v1, :cond_9

    .line 437
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v8, :cond_a

    :cond_9
    iput-boolean v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceConsumed:Z

    :cond_a
    if-nez v9, :cond_c

    if-nez v4, :cond_c

    if-nez v6, :cond_c

    if-nez v5, :cond_c

    if-eqz v0, :cond_b

    goto :goto_4

    :cond_b
    return v3

    :cond_c
    :goto_4
    return v1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 373
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceConsumed:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 374
    :cond_0
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->trackMultiFingerSwipe(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 375
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->trackSwipe(Landroid/view/MotionEvent;)V

    if-nez v0, :cond_2

    .line 376
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeConsumed:Z

    if-nez v0, :cond_2

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 379
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceConsumed:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 380
    :cond_0
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->trackMultiFingerSwipe(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 381
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->trackSwipe(Landroid/view/MotionEvent;)V

    if-eqz v0, :cond_1

    return v1

    .line 383
    :cond_1
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubbing:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 384
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_2

    .line 385
    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubbing:Z

    .line 386
    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeConsumed:Z

    .line 387
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubListener:Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;

    invoke-interface {p0, v2}, Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;->finish(Z)V

    :cond_2
    return v1

    .line 391
    :cond_3
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeConsumed:Z

    if-eqz v0, :cond_7

    .line 392
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->exitDelivered:Z

    if-nez v0, :cond_4

    .line 393
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->exitDelivered:Z

    .line 394
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->pendingSwipeGesture:Ljava/lang/Runnable;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 396
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v0, v1, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_6

    .line 397
    :cond_5
    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeConsumed:Z

    :cond_6
    return v1

    .line 400
    :cond_7
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    if-nez v0, :cond_9

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_8

    goto :goto_0

    :cond_8
    return v2

    :cond_9
    :goto_0
    return v1
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
    .locals 0

    if-eqz p1, :cond_1

    .line 404
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->fullscreen:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    if-nez p1, :cond_1

    :cond_0
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->multiSwipeCandidate:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method

.method public setEmptyVoiceTouchDismiss(Ljava/util/function/BooleanSupplier;Ljava/lang/Runnable;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->dismissEmptyVoiceOnTouch:Ljava/util/function/BooleanSupplier;

    .line 70
    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->dismissEmptyVoice:Ljava/lang/Runnable;

    return-void
.end method

.method public setFullscreenGesture(ZLjava/lang/Runnable;)V
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 243
    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubbing:Z

    if-eqz v1, :cond_0

    .line 244
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubbing:Z

    .line 245
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeConsumed:Z

    .line 246
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubListener:Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;->finish(Z)V

    .line 248
    :cond_0
    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->fullscreen:Z

    .line 249
    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->fullscreenExit:Ljava/lang/Runnable;

    if-nez p1, :cond_1

    .line 250
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->swipeCandidate:Z

    :cond_1
    return-void
.end method

.method public setFullscreenGestureExclusion(Landroid/view/View;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->fullscreenGestureExclusion:Landroid/view/View;

    return-void
.end method

.method public setInteractionListener(Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->interaction:Ljava/util/function/Consumer;

    return-void
.end method

.method public setMediaKeyListener(Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Landroid/view/KeyEvent;",
            ">;)V"
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->mediaKeys:Ljava/util/function/Predicate;

    return-void
.end method

.method public setMultiFingerGestures(Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->enterFullView:Ljava/lang/Runnable;

    .line 81
    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->leaveFullView:Ljava/lang/Runnable;

    .line 82
    iput-object p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->mediaNext:Ljava/lang/Runnable;

    .line 83
    iput-object p4, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->mediaPrevious:Ljava/lang/Runnable;

    .line 84
    iput-object p5, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->bookmarkNext:Ljava/lang/Runnable;

    .line 85
    iput-object p6, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->bookmarkPrevious:Ljava/lang/Runnable;

    return-void
.end method

.method public setScrubListener(Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->scrubListener:Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;

    return-void
.end method

.method public setSwipeGesture(IILjava/lang/Runnable;)V
    .locals 2

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/4 v1, 0x3

    if-gt p1, v1, :cond_1

    if-ltz p2, :cond_1

    if-le p2, v1, :cond_0

    goto :goto_0

    .line 96
    :cond_0
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->configuredGestureMappings:Z

    .line 97
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->gestureMappings:[[Ljava/lang/Runnable;

    aget-object p0, p0, p1

    aput-object p3, p0, p2

    :cond_1
    :goto_0
    return-void
.end method

.method public setTapGestures(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->singleTapAction:Ljava/lang/Runnable;

    .line 102
    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceSearch:Ljava/lang/Runnable;

    return-void
.end method

.method public setVoiceSearchGesture(Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceGestureTarget:Landroid/view/View;

    .line 66
    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->voiceSearch:Ljava/lang/Runnable;

    return-void
.end method

.method public setVoiceSearchGesture(Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x0

    .line 62
    invoke-virtual {p0, v0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->setVoiceSearchGesture(Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method
