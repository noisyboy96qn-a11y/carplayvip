.class public final Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;
.super Ljava/lang/Object;
.source "MediaButtonHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;,
        Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;,
        Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$SyncCallback;
    }
.end annotation


# static fields
.field public static final ACTIONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

.field public static final ACTION_NONE:Ljava/lang/String; = "none"

.field public static final BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

.field private static final CAR_MIC_KEYS:[Ljava/lang/String;

.field private static final CAR_MIC_LABELS:[Ljava/lang/String;

.field private static final DOUBLE_PRESS_TIMEOUT_MS:J = 0x140L

.field private static final LONG_PRESS_TIMEOUT_MS:J = 0x226L

.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final PREFS:Ljava/lang/String; = "media_button_settings"

.field public static final PRESS_DOUBLE:Ljava/lang/String; = "double"

.field public static final PRESS_LONG:Ljava/lang/String; = "long"

.field public static final PRESS_SINGLE:Ljava/lang/String; = "single"

.field private static activeButtonKey:Ljava/lang/String;

.field private static carMicScoActive:Z

.field private static carSyncRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$SyncCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static clickCount:I

.field private static lastCarVid:Ljava/lang/String;

.field private static lastPhoneVid:Ljava/lang/String;

.field private static longPressHandled:Z

.field private static longPressRunnable:Ljava/lang/Runnable;

.field private static pendingButtonKey:Ljava/lang/String;

.field private static pendingSingleAction:Ljava/lang/String;

.field private static phoneRegisterTime:J

.field private static phoneSyncRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$SyncCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static singleClickRunnable:Ljava/lang/Runnable;

.field private static voiceActionRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static voiceHaloRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetCAR_MIC_KEYS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->CAR_MIC_KEYS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetCAR_MIC_LABELS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->CAR_MIC_LABELS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetpendingSingleAction()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingSingleAction:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetvoiceActionRef()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->voiceActionRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputclickCount(I)V
    .locals 0

    sput p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputlongPressHandled(Z)V
    .locals 0

    sput-boolean p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressHandled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputpendingButtonKey(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputpendingSingleAction(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingSingleAction:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$smcancelSingleClick()V
    .locals 0

    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelSingleClick()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcarMicIndex(Ljava/lang/String;)I
    .locals 0

    invoke-static {p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carMicIndex(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 25

    .line 74
    const/16 v0, 0xa

    new-array v1, v0, [Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    const-string v3, "play_pause"

    const-string v4, "Ph\u00e1t / T\u1ea1m d\u1eebng"

    invoke-direct {v2, v3, v4}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    const-string v4, "play"

    const-string v5, "Ph\u00e1t"

    invoke-direct {v2, v4, v5}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x1

    aput-object v2, v1, v4

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    const-string v5, "pause"

    const-string v6, "T\u1ea1m d\u1eebng"

    invoke-direct {v2, v5, v6}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x2

    aput-object v2, v1, v5

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    const-string v6, "stop"

    const-string v7, "D\u1eebng h\u1eb3n"

    invoke-direct {v2, v6, v7}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x3

    aput-object v2, v1, v6

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    const-string v7, "next"

    const-string v8, "Video ti\u1ebfp theo"

    invoke-direct {v2, v7, v8}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x4

    aput-object v2, v1, v7

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    const-string v8, "previous"

    const-string v9, "Video tr\u01b0\u1edbc"

    invoke-direct {v2, v8, v9}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x5

    aput-object v2, v1, v8

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    const-string v9, "rewind"

    const-string v10, "Tua l\u00f9i 10 gi\u00e2y"

    invoke-direct {v2, v9, v10}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x6

    aput-object v2, v1, v9

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    const-string v10, "fast_forward"

    const-string v11, "Tua t\u1edbi 10 gi\u00e2y"

    invoke-direct {v2, v10, v11}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x7

    aput-object v2, v1, v10

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    const-string v11, "voice_search"

    const-string v12, "T\u00ecm b\u1eb1ng gi\u1ecdng n\u00f3i"

    invoke-direct {v2, v11, v12}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v11, 0x8

    aput-object v2, v1, v11

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    const-string v12, "none"

    const-string v13, "Kh\u00f4ng l\u00e0m g\u00ec"

    invoke-direct {v2, v12, v13}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v12, 0x9

    aput-object v2, v1, v12

    sput-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->ACTIONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    .line 87
    new-array v0, v0, [Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    new-instance v13, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const-string v17, "none"

    const-string v18, "none"

    const-string v14, "next"

    const-string v15, "Next (b\u00e0i ti\u1ebfp)"

    const-string v16, "next"

    invoke-direct/range {v13 .. v18}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v13, v0, v3

    new-instance v14, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const-string v18, "none"

    const-string v19, "voice_search"

    const-string v15, "previous"

    const-string v16, "Previous (b\u00e0i tr\u01b0\u1edbc)"

    const-string v17, "previous"

    invoke-direct/range {v14 .. v19}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v14, v0, v4

    new-instance v15, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const-string v19, "none"

    const-string v20, "none"

    const-string v16, "play_pause"

    const-string v17, "Play / Pause"

    const-string v18, "play_pause"

    invoke-direct/range {v15 .. v20}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v15, v0, v5

    new-instance v16, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const-string v20, "none"

    const-string v21, "none"

    const-string v17, "play"

    const-string v18, "Play"

    const-string v19, "play"

    invoke-direct/range {v16 .. v21}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v16, v0, v6

    new-instance v17, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const-string v21, "none"

    const-string v22, "none"

    const-string v18, "pause"

    const-string v19, "Pause"

    const-string v20, "pause"

    invoke-direct/range {v17 .. v22}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v17, v0, v7

    new-instance v18, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const-string v22, "none"

    const-string v23, "none"

    const-string v19, "stop"

    const-string v20, "Stop"

    const-string v21, "stop"

    invoke-direct/range {v18 .. v23}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v18, v0, v8

    new-instance v19, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const-string v23, "none"

    const-string v24, "none"

    const-string v20, "rewind"

    const-string v21, "Rewind (tua l\u00f9i)"

    const-string v22, "rewind"

    invoke-direct/range {v19 .. v24}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v19, v0, v9

    new-instance v13, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const-string v17, "none"

    const-string v18, "none"

    const-string v14, "fast_forward"

    const-string v15, "Fast forward (tua t\u1edbi)"

    const-string v16, "fast_forward"

    invoke-direct/range {v13 .. v18}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v13, v0, v10

    new-instance v4, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const-string v8, "none"

    const-string v9, "none"

    const-string v5, "headsethook"

    const-string v6, "N\u00fat tai nghe"

    const-string v7, "play_pause"

    invoke-direct/range {v4 .. v9}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v4, v0, v11

    new-instance v5, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const-string v9, "none"

    const-string v10, "none"

    const-string v6, "search"

    const-string v7, "Ph\u00edm t\u00ecm ki\u1ebfm"

    const-string v8, "voice_search"

    invoke-direct/range {v5 .. v10}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v5, v0, v12

    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    .line 100
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->MAIN_HANDLER:Landroid/os/Handler;

    .line 101
    const/4 v0, 0x0

    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->activeButtonKey:Ljava/lang/String;

    .line 102
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    .line 103
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingSingleAction:Ljava/lang/String;

    .line 104
    sput v3, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    .line 105
    sput-boolean v3, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressHandled:Z

    .line 106
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->singleClickRunnable:Ljava/lang/Runnable;

    .line 107
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressRunnable:Ljava/lang/Runnable;

    .line 162
    const-string v1, "car"

    const-string v2, "phone"

    const-string v4, "auto"

    filled-new-array {v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->CAR_MIC_KEYS:[Ljava/lang/String;

    .line 163
    const-string v1, "Micro xe"

    const-string v2, "Micro \u0111i\u1ec7n tho\u1ea1i / tai nghe"

    const-string v4, "T\u1ef1 \u0111\u1ed9ng (\u01b0u ti\u00ean micro xe)"

    filled-new-array {v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->CAR_MIC_LABELS:[Ljava/lang/String;

    .line 225
    sput-boolean v3, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carMicScoActive:Z

    .line 546
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carSyncRef:Ljava/lang/ref/WeakReference;

    .line 547
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->phoneSyncRef:Ljava/lang/ref/WeakReference;

    .line 548
    const-string v1, ""

    sput-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->lastPhoneVid:Ljava/lang/String;

    .line 549
    sput-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->lastCarVid:Ljava/lang/String;

    .line 550
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->phoneRegisterTime:J

    .line 676
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->voiceHaloRef:Ljava/lang/ref/WeakReference;

    .line 677
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->voiceActionRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static actionIndex(Ljava/lang/String;)I
    .locals 2

    .line 302
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->ACTIONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 303
    sget-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->ACTIONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;->id:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 304
    return v0

    .line 302
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 307
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static actionLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 311
    invoke-static {p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->actionIndex(Ljava/lang/String;)I

    move-result p0

    .line 312
    if-ltz p0, :cond_0

    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->ACTIONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    aget-object p0, v0, p0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;->label:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, "Kh\u00f4ng l\u00e0m g\u00ec"

    :goto_0
    return-object p0
.end method

.method public static applyImmersive(Landroid/view/Window;Z)V
    .locals 3

    .line 503
    if-nez p0, :cond_0

    .line 504
    return-void

    .line 507
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 508
    const/16 v1, 0x1e

    const/16 v2, 0x400

    if-eqz p1, :cond_2

    .line 509
    invoke-virtual {p0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 510
    const/16 p1, 0x1706

    invoke-virtual {v0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 518
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v1, :cond_3

    .line 519
    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    .line 520
    if-eqz p0, :cond_1

    .line 521
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-interface {p0, p1}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 522
    const/4 p1, 0x2

    invoke-interface {p0, p1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 524
    :cond_1
    goto :goto_0

    .line 526
    :cond_2
    invoke-virtual {p0, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 527
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 528
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v1, :cond_3

    .line 529
    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    .line 530
    if-eqz p0, :cond_3

    .line 531
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-interface {p0, p1}, Landroid/view/WindowInsetsController;->show(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 535
    :catchall_0
    move-exception p0

    :cond_3
    :goto_0
    nop

    .line 536
    return-void
.end method

.method private static bindCarMicSetting(Landroid/app/Activity;)V
    .locals 5

    .line 187
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "car_mic_settings_open"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 188
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "car_mic_settings_value"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 189
    if-nez v0, :cond_0

    return-void

    .line 190
    :cond_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 191
    if-eqz v1, :cond_1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 192
    :goto_0
    if-eqz v1, :cond_2

    .line 193
    sget-object v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->CAR_MIC_LABELS:[Ljava/lang/String;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getCarMicMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carMicIndex(Ljava/lang/String;)I

    move-result v3

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    :cond_2
    if-eqz v0, :cond_3

    .line 196
    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;

    invoke-direct {v2, p0, v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 223
    :cond_3
    return-void
.end method

.method public static bindSettingsEntry(Landroid/app/Activity;)V
    .locals 4

    .line 112
    if-nez p0, :cond_0

    .line 113
    return-void

    .line 115
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "media_button_settings_open"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 116
    if-nez v0, :cond_1

    .line 117
    return-void

    .line 119
    :cond_1
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 120
    if-eqz v0, :cond_2

    .line 121
    new-instance v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$1;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->bindCarMicSetting(Landroid/app/Activity;)V

    .line 160
    return-void
.end method

.method private static buttonForKeyCode(I)Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;
    .locals 1

    .line 316
    sparse-switch p0, :sswitch_data_0

    .line 340
    const/4 p0, 0x0

    return-object p0

    .line 326
    :sswitch_0
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const/4 v0, 0x4

    aget-object p0, p0, v0

    return-object p0

    .line 324
    :sswitch_1
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const/4 v0, 0x3

    aget-object p0, p0, v0

    return-object p0

    .line 332
    :sswitch_2
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const/4 v0, 0x7

    aget-object p0, p0, v0

    return-object p0

    .line 330
    :sswitch_3
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const/4 v0, 0x6

    aget-object p0, p0, v0

    return-object p0

    .line 320
    :sswitch_4
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const/4 v0, 0x1

    aget-object p0, p0, v0

    return-object p0

    .line 318
    :sswitch_5
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    return-object p0

    .line 328
    :sswitch_6
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const/4 v0, 0x5

    aget-object p0, p0, v0

    return-object p0

    .line 322
    :sswitch_7
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const/4 v0, 0x2

    aget-object p0, p0, v0

    return-object p0

    .line 338
    :sswitch_8
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const/16 v0, 0x9

    aget-object p0, p0, v0

    return-object p0

    .line 334
    :sswitch_9
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->BUTTONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    const/16 v0, 0x8

    aget-object p0, p0, v0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4f -> :sswitch_9
        0x54 -> :sswitch_8
        0x55 -> :sswitch_7
        0x56 -> :sswitch_6
        0x57 -> :sswitch_5
        0x58 -> :sswitch_4
        0x59 -> :sswitch_3
        0x5a -> :sswitch_2
        0x7e -> :sswitch_1
        0x7f -> :sswitch_0
        0xdb -> :sswitch_8
        0xe7 -> :sswitch_8
    .end sparse-switch
.end method

.method private static cancelAllTimers()V
    .locals 2

    .line 465
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelLongPress()V

    .line 466
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelSingleClick()V

    .line 467
    const/4 v0, 0x0

    sput v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    .line 468
    const/4 v1, 0x0

    sput-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->activeButtonKey:Ljava/lang/String;

    .line 469
    sput-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    .line 470
    sput-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingSingleAction:Ljava/lang/String;

    .line 471
    sput-boolean v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressHandled:Z

    .line 472
    return-void
.end method

.method private static cancelLongPress()V
    .locals 2

    .line 475
    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 476
    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 477
    const/4 v0, 0x0

    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressRunnable:Ljava/lang/Runnable;

    .line 479
    :cond_0
    return-void
.end method

.method private static cancelSingleClick()V
    .locals 2

    .line 482
    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->singleClickRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 483
    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->singleClickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 484
    const/4 v0, 0x0

    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->singleClickRunnable:Ljava/lang/Runnable;

    .line 486
    :cond_0
    return-void
.end method

.method private static carMicIndex(Ljava/lang/String;)I
    .locals 3

    .line 180
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->CAR_MIC_KEYS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 181
    sget-object v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->CAR_MIC_KEYS:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    .line 180
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 183
    :cond_1
    return v0
.end method

.method public static checkSyncUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 618
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 619
    return-object v0

    .line 621
    :cond_0
    const-string v1, "ytcar_sync"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 622
    const-string v1, "pending"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1

    .line 623
    return-object v0

    .line 625
    :cond_1
    const-string v3, "url"

    invoke-interface {p0, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 626
    const-string v4, "vid"

    invoke-interface {p0, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 627
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 628
    if-eqz v3, :cond_4

    if-nez v4, :cond_2

    goto :goto_0

    .line 631
    :cond_2
    invoke-static {p1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->extractVideoId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 632
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 633
    return-object v3

    .line 635
    :cond_3
    return-object v0

    .line 629
    :cond_4
    :goto_0
    return-object v0
.end method

.method public static cropSquareArtwork(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 5

    .line 649
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 650
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 651
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 652
    if-lez v0, :cond_5

    if-gtz v1, :cond_1

    goto :goto_1

    .line 653
    :cond_1
    nop

    .line 654
    nop

    .line 655
    mul-int/lit8 v2, v1, 0x10

    mul-int/lit8 v3, v0, 0xa

    const/4 v4, 0x0

    if-le v2, v3, :cond_2

    .line 656
    int-to-float v2, v1

    const/high16 v3, 0x3e000000    # 0.125f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 657
    mul-int/lit8 v3, v2, 0x2

    sub-int v3, v1, v3

    if-lez v3, :cond_2

    .line 658
    nop

    .line 659
    move v1, v3

    goto :goto_0

    .line 662
    :cond_2
    move v2, v4

    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 663
    sub-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x2

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 664
    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v2, v1

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 665
    invoke-static {p0, v0, v1, v3, v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 666
    if-lez p1, :cond_4

    if-eq v3, p1, :cond_4

    .line 667
    const/4 v0, 0x1

    invoke-static {p0, p1, p1, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 668
    if-eq p1, p0, :cond_3

    .line 669
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 671
    :cond_3
    return-object p1

    .line 673
    :cond_4
    return-object p0

    .line 652
    :cond_5
    :goto_1
    return-object p0
.end method

.method private static extractVideoId(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 639
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 640
    :cond_0
    const-string v1, "v="

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 641
    if-gez v1, :cond_1

    return-object v0

    .line 642
    :cond_1
    add-int/lit8 v1, v1, 0x2

    .line 643
    const/16 v2, 0x26

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 644
    if-gez v2, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 645
    :cond_2
    if-le v2, v1, :cond_3

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_3
    return-object v0
.end method

.method private static flushPendingSingleClick(Lcom/otonoj1301/ytcar/media/PlaybackService;)V
    .locals 3

    .line 451
    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->singleClickRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 452
    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->singleClickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 453
    const/4 v0, 0x0

    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->singleClickRunnable:Ljava/lang/Runnable;

    .line 454
    sget-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingSingleAction:Ljava/lang/String;

    .line 455
    const/4 v2, 0x0

    sput v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    .line 456
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    .line 457
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingSingleAction:Ljava/lang/String;

    .line 458
    if-eqz v1, :cond_0

    .line 459
    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->dispatchCustomMediaAction(Ljava/lang/String;)V

    .line 462
    :cond_0
    return-void
.end method

.method public static getAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 281
    const-string v0, "media_button_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 282
    iget-object v0, p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->prefKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->defaultFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 283
    invoke-static {p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->actionIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->defaultFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static getCarMicMode(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    .line 170
    const-string v0, "auto"

    if-nez p0, :cond_0

    return-object v0

    .line 171
    :cond_0
    const-string v1, "media_button_settings"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 172
    const-string v1, "car_mic_mode"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 173
    sget-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->CAR_MIC_KEYS:[Ljava/lang/String;

    array-length v3, v1

    :goto_0
    if-ge v2, v3, :cond_2

    aget-object v4, v1, v2

    .line 174
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object p0

    .line 173
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 176
    :cond_2
    return-object v0
.end method

.method public static handleMediaKey(Lcom/otonoj1301/ytcar/media/PlaybackService;Landroid/view/KeyEvent;)Z
    .locals 10

    .line 345
    const/4 v0, 0x0

    if-eqz p0, :cond_d

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 348
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-static {v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->buttonForKeyCode(I)Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    move-result-object v1

    .line 349
    if-nez v1, :cond_1

    .line 350
    return v0

    .line 352
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 353
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelAllTimers()V

    .line 354
    return v3

    .line 357
    :cond_2
    const-string v2, "single"

    invoke-static {p0, v1, v2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 358
    const-string v4, "double"

    invoke-static {p0, v1, v4}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 359
    const-string v5, "long"

    invoke-static {p0, v1, v5}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 360
    const-string v6, "none"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 361
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 363
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v8

    .line 364
    const/4 v9, 0x0

    if-nez v8, :cond_7

    .line 365
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_4

    .line 366
    sget-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    if-eqz p1, :cond_3

    sget-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    iget-object v2, v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 367
    invoke-static {p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->flushPendingSingleClick(Lcom/otonoj1301/ytcar/media/PlaybackService;)V

    .line 369
    :cond_3
    iget-object p1, v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    sput-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->activeButtonKey:Ljava/lang/String;

    .line 370
    sput-boolean v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressHandled:Z

    .line 371
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelLongPress()V

    .line 372
    if-nez v6, :cond_6

    .line 373
    new-instance p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$4;

    invoke-direct {p1, p0, v5}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$4;-><init>(Lcom/otonoj1301/ytcar/media/PlaybackService;Ljava/lang/String;)V

    sput-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressRunnable:Ljava/lang/Runnable;

    .line 384
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0x226

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 386
    :cond_4
    if-nez v6, :cond_6

    sget-boolean v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressHandled:Z

    if-nez v1, :cond_6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lt p1, v3, :cond_6

    .line 387
    :cond_5
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelLongPress()V

    .line 388
    sput-boolean v3, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressHandled:Z

    .line 389
    sput v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    .line 390
    sput-object v9, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    .line 391
    sput-object v9, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingSingleAction:Ljava/lang/String;

    .line 392
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelSingleClick()V

    .line 393
    invoke-virtual {p0, v5}, Lcom/otonoj1301/ytcar/media/PlaybackService;->dispatchCustomMediaAction(Ljava/lang/String;)V

    .line 395
    :cond_6
    :goto_0
    return v3

    .line 398
    :cond_7
    if-ne v8, v3, :cond_c

    .line 399
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelLongPress()V

    .line 400
    sget-boolean p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressHandled:Z

    if-eqz p1, :cond_8

    iget-object p1, v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    sget-object v5, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->activeButtonKey:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 401
    sput-boolean v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressHandled:Z

    .line 402
    return v3

    .line 404
    :cond_8
    sput-boolean v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->longPressHandled:Z

    .line 406
    if-eqz v7, :cond_9

    .line 407
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelSingleClick()V

    .line 408
    sput v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    .line 409
    sput-object v9, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    .line 410
    sput-object v9, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingSingleAction:Ljava/lang/String;

    .line 411
    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/media/PlaybackService;->dispatchCustomMediaAction(Ljava/lang/String;)V

    .line 412
    return v3

    .line 415
    :cond_9
    iget-object p1, v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    sget-object v5, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 416
    invoke-static {p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->flushPendingSingleClick(Lcom/otonoj1301/ytcar/media/PlaybackService;)V

    .line 417
    iget-object p1, v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    sput-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    .line 418
    sput v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    .line 421
    :cond_a
    sget p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    add-int/2addr p1, v3

    sput p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    .line 422
    sget p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    if-ne p1, v3, :cond_b

    .line 423
    sput-object v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingSingleAction:Ljava/lang/String;

    .line 424
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelSingleClick()V

    .line 425
    new-instance p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$5;

    invoke-direct {p1, p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$5;-><init>(Lcom/otonoj1301/ytcar/media/PlaybackService;)V

    sput-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->singleClickRunnable:Ljava/lang/Runnable;

    .line 437
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->singleClickRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0x140

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 439
    :cond_b
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->cancelSingleClick()V

    .line 440
    sput v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->clickCount:I

    .line 441
    sput-object v9, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingButtonKey:Ljava/lang/String;

    .line 442
    sput-object v9, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->pendingSingleAction:Ljava/lang/String;

    .line 443
    invoke-virtual {p0, v4}, Lcom/otonoj1301/ytcar/media/PlaybackService;->dispatchCustomMediaAction(Ljava/lang/String;)V

    .line 445
    :goto_1
    return v3

    .line 447
    :cond_c
    return v3

    .line 346
    :cond_d
    :goto_2
    return v0
.end method

.method public static onVoiceRmsChanged(F)V
    .locals 3

    .line 699
    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->voiceHaloRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    return-void

    .line 700
    :cond_0
    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->voiceHaloRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 701
    if-nez v0, :cond_1

    return-void

    .line 702
    :cond_1
    sget-object v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;

    invoke-direct {v2, v0, p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;-><init>(Landroid/view/View;F)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 720
    return-void
.end method

.method public static prefKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static prepareCarMicForVoice(Landroid/content/Context;Z)V
    .locals 4

    .line 228
    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto :goto_4

    .line 230
    :cond_0
    :try_start_0
    const-string p1, "audio"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    .line 231
    if-nez p1, :cond_1

    return-void

    .line 232
    :cond_1
    invoke-static {p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getCarMicMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 233
    const-string v1, "phone"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 234
    invoke-static {p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->releaseCarMicAfterVoice(Landroid/content/Context;)V

    .line 235
    return-void

    .line 237
    :cond_2
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    const/4 v1, 0x1

    if-lt p0, v0, :cond_7

    .line 238
    invoke-virtual {p1}, Landroid/media/AudioManager;->getAvailableCommunicationDevices()Ljava/util/List;

    move-result-object p0

    .line 239
    nop

    .line 240
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioDeviceInfo;

    .line 241
    invoke-virtual {v0}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v2

    .line 242
    const/4 v3, 0x7

    if-eq v2, v3, :cond_4

    const/16 v3, 0x1a

    if-ne v2, v3, :cond_3

    goto :goto_1

    .line 246
    :cond_3
    goto :goto_0

    .line 243
    :cond_4
    :goto_1
    nop

    .line 244
    goto :goto_2

    .line 240
    :cond_5
    const/4 v0, 0x0

    .line 247
    :goto_2
    if-eqz v0, :cond_6

    .line 248
    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setCommunicationDevice(Landroid/media/AudioDeviceInfo;)Z

    .line 249
    sput-boolean v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carMicScoActive:Z

    .line 251
    :cond_6
    goto :goto_3

    .line 252
    :cond_7
    invoke-virtual {p1}, Landroid/media/AudioManager;->isBluetoothScoAvailableOffCall()Z

    move-result p0

    if-eqz p0, :cond_8

    .line 253
    invoke-virtual {p1}, Landroid/media/AudioManager;->startBluetoothSco()V

    .line 254
    invoke-virtual {p1, v1}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    .line 255
    sput-boolean v1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carMicScoActive:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 258
    :catchall_0
    move-exception p0

    :cond_8
    :goto_3
    nop

    .line 259
    return-void

    .line 228
    :cond_9
    :goto_4
    return-void
.end method

.method public static registerSync(ZLcom/otonoj1301/ytcar/mod/MediaButtonHelper$SyncCallback;)V
    .locals 0

    .line 553
    if-eqz p0, :cond_0

    .line 554
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carSyncRef:Ljava/lang/ref/WeakReference;

    goto :goto_0

    .line 556
    :cond_0
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->phoneSyncRef:Ljava/lang/ref/WeakReference;

    .line 557
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->phoneRegisterTime:J

    .line 559
    :goto_0
    return-void
.end method

.method public static registerVoiceHaloFromRoot(Landroid/view/View;)V
    .locals 5

    .line 680
    if-nez p0, :cond_0

    return-void

    .line 681
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 682
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "voice_halo"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 683
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "voice_action"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 684
    if-eqz v1, :cond_1

    .line 685
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 686
    if-eqz v1, :cond_1

    .line 687
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->voiceHaloRef:Ljava/lang/ref/WeakReference;

    .line 690
    :cond_1
    if-eqz v0, :cond_2

    .line 691
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 692
    if-eqz p0, :cond_2

    .line 693
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->voiceActionRef:Ljava/lang/ref/WeakReference;

    .line 696
    :cond_2
    return-void
.end method

.method public static releaseCarMicAfterVoice(Landroid/content/Context;)V
    .locals 3

    .line 262
    if-eqz p0, :cond_3

    sget-boolean v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carMicScoActive:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 263
    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carMicScoActive:Z

    .line 265
    :try_start_0
    const-string v1, "audio"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 266
    if-nez p0, :cond_1

    return-void

    .line 267
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_2

    .line 268
    invoke-virtual {p0}, Landroid/media/AudioManager;->clearCommunicationDevice()V

    goto :goto_0

    .line 270
    :cond_2
    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    .line 271
    invoke-virtual {p0}, Landroid/media/AudioManager;->stopBluetoothSco()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 273
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 274
    return-void

    .line 262
    :cond_3
    :goto_1
    return-void
.end method

.method public static resetButton(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;)V
    .locals 2

    .line 294
    const-string v0, "media_button_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    iget-object v0, p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    .line 295
    const-string v1, "single"

    invoke-static {v0, v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->prefKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    iget-object v0, p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    .line 296
    const-string v1, "double"

    invoke-static {v0, v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->prefKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    iget-object p1, p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    .line 297
    const-string v0, "long"

    invoke-static {p1, v0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->prefKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 298
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 299
    return-void
.end method

.method public static saveSyncUrl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 539
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->saveSyncUrl(Landroid/content/Context;ZLjava/lang/String;)V

    .line 540
    return-void
.end method

.method public static saveSyncUrl(Landroid/content/Context;ZLjava/lang/String;)V
    .locals 9

    .line 562
    if-eqz p0, :cond_8

    if-eqz p2, :cond_8

    const-string v0, "youtube.com/watch"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 565
    :cond_0
    invoke-static {p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->extractVideoId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 566
    if-nez v0, :cond_1

    .line 567
    return-void

    .line 569
    :cond_1
    const-string v1, "ytcar_sync"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 570
    const-string v1, "pending"

    const-string v3, "url"

    const-string v4, "vid"

    if-eqz p1, :cond_4

    .line 571
    sget-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->lastCarVid:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 572
    return-void

    .line 574
    :cond_2
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->lastCarVid:Ljava/lang/String;

    .line 575
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->lastPhoneVid:Ljava/lang/String;

    .line 576
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 577
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->phoneSyncRef:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_3

    .line 578
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->phoneSyncRef:Ljava/lang/ref/WeakReference;

    .line 579
    sget-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$6;

    invoke-direct {v0, p0, p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$6;-><init>(Ljava/lang/ref/WeakReference;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 589
    :cond_3
    return-void

    .line 591
    :cond_4
    sget-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->lastPhoneVid:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 592
    return-void

    .line 594
    :cond_5
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->lastPhoneVid:Ljava/lang/String;

    .line 595
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->phoneRegisterTime:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0xfa0

    cmp-long p1, v5, v7

    if-gez p1, :cond_6

    .line 596
    return-void

    .line 598
    :cond_6
    sput-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->lastCarVid:Ljava/lang/String;

    .line 599
    const-string p1, ""

    invoke-interface {p0, v4, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 600
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 601
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 p1, 0x1

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 602
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carSyncRef:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_7

    .line 603
    sget-object p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->carSyncRef:Ljava/lang/ref/WeakReference;

    .line 604
    sget-object p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$7;

    invoke-direct {v0, p0, p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$7;-><init>(Ljava/lang/ref/WeakReference;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 615
    :cond_7
    return-void

    .line 563
    :cond_8
    :goto_0
    return-void
.end method

.method public static setAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 287
    invoke-static {p3}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->actionIndex(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    .line 288
    invoke-virtual {p1, p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->defaultFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 290
    :cond_0
    const-string v0, "media_button_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    iget-object p1, p1, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->prefKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 291
    return-void
.end method

.method public static shouldInterceptAd(Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 3

    .line 489
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-interface {p0}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 492
    :cond_0
    invoke-interface {p0}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 493
    const-string v1, "doubleclick.net"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 494
    const-string v1, "googlesyndication.com"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 495
    const-string v1, "googleadservices.com"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 496
    const-string v1, "adservice.google."

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    .line 499
    :cond_1
    return-object v0

    .line 497
    :cond_2
    :goto_0
    new-instance p0, Landroid/webkit/WebResourceResponse;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    const/4 v1, 0x0

    new-array v1, v1, [B

    invoke-direct {v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/plain"

    const-string v2, "utf-8"

    invoke-direct {p0, v1, v2, v0}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p0

    .line 490
    :cond_3
    :goto_1
    return-object v0
.end method
