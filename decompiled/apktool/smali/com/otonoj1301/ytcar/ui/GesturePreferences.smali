.class public final Lcom/otonoj1301/ytcar/ui/GesturePreferences;
.super Ljava/lang/Object;
.source "GesturePreferences.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;,
        Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;
    }
.end annotation


# static fields
.field public static final ACTIONS:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

.field public static final BACK:Ljava/lang/String; = "back"

.field public static final BOOKMARK_NEXT:Ljava/lang/String; = "bookmark_next"

.field public static final BOOKMARK_PREVIOUS:Ljava/lang/String; = "bookmark_previous"

.field public static final DOWN:I = 0x1

.field public static final FORWARD_OR_NEXT:Ljava/lang/String; = "forward_or_next"

.field public static final FULL_VIEW_ENTER:Ljava/lang/String; = "full_view_enter"

.field public static final FULL_VIEW_EXIT:Ljava/lang/String; = "full_view_exit"

.field public static final FULL_VIEW_TOGGLE:Ljava/lang/String; = "full_view_toggle"

.field public static final GESTURES:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

.field public static final LEFT:I = 0x2

.field public static final NONE:Ljava/lang/String; = "none"

.field public static final PLAY_PAUSE:Ljava/lang/String; = "play_pause"

.field public static final RELOAD:Ljava/lang/String; = "reload"

.field public static final RIGHT:I = 0x3

.field public static final SCROLL_TOP:Ljava/lang/String; = "scroll_top"

.field public static final SCRUB:Ljava/lang/String; = "scrub"

.field public static final SHOW_SITES:Ljava/lang/String; = "show_tabs"

.field private static final STORE:Ljava/lang/String; = "gesture_settings"

.field public static final TAP:I = -0x1

.field public static final UP:I = 0x0

.field public static final VIDEO_NEXT:Ljava/lang/String; = "video_next"

.field public static final VIDEO_PREVIOUS:Ljava/lang/String; = "video_previous"

.field public static final VOICE_SEARCH:Ljava/lang/String; = "voice_search"


# direct methods
.method static constructor <clinit>()V
    .locals 30

    const/16 v0, 0x10

    .line 38
    new-array v0, v0, [Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v2, "none"

    sget v3, Lcom/otonoj1301/ytcar/R$string;->gesture_action_none:I

    invoke-direct {v1, v2, v3}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v3, "play_pause"

    sget v4, Lcom/otonoj1301/ytcar/R$string;->gesture_action_play_pause:I

    invoke-direct {v1, v3, v4}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v4, "video_previous"

    sget v5, Lcom/otonoj1301/ytcar/R$string;->gesture_action_video_previous:I

    invoke-direct {v1, v4, v5}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/4 v4, 0x2

    aput-object v1, v0, v4

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v5, "video_next"

    sget v6, Lcom/otonoj1301/ytcar/R$string;->gesture_action_video_next:I

    invoke-direct {v1, v5, v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/4 v5, 0x3

    aput-object v1, v0, v5

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v6, "full_view_enter"

    sget v7, Lcom/otonoj1301/ytcar/R$string;->gesture_action_full_view_enter:I

    invoke-direct {v1, v6, v7}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/4 v6, 0x4

    aput-object v1, v0, v6

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v7, "full_view_exit"

    sget v8, Lcom/otonoj1301/ytcar/R$string;->gesture_action_full_view_exit:I

    invoke-direct {v1, v7, v8}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/4 v7, 0x5

    aput-object v1, v0, v7

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v8, "full_view_toggle"

    sget v9, Lcom/otonoj1301/ytcar/R$string;->gesture_action_full_view_toggle:I

    invoke-direct {v1, v8, v9}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/4 v8, 0x6

    aput-object v1, v0, v8

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v9, "bookmark_previous"

    sget v10, Lcom/otonoj1301/ytcar/R$string;->gesture_action_bookmark_previous:I

    invoke-direct {v1, v9, v10}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/4 v9, 0x7

    aput-object v1, v0, v9

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v10, "bookmark_next"

    sget v11, Lcom/otonoj1301/ytcar/R$string;->gesture_action_bookmark_next:I

    invoke-direct {v1, v10, v11}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/16 v10, 0x8

    aput-object v1, v0, v10

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v11, "voice_search"

    sget v12, Lcom/otonoj1301/ytcar/R$string;->gesture_action_voice_search:I

    invoke-direct {v1, v11, v12}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/16 v11, 0x9

    aput-object v1, v0, v11

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v12, "back"

    sget v13, Lcom/otonoj1301/ytcar/R$string;->gesture_action_back:I

    invoke-direct {v1, v12, v13}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/16 v12, 0xa

    aput-object v1, v0, v12

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v13, "forward_or_next"

    sget v14, Lcom/otonoj1301/ytcar/R$string;->gesture_action_forward_or_next:I

    invoke-direct {v1, v13, v14}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/16 v13, 0xb

    aput-object v1, v0, v13

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v14, "scrub"

    sget v15, Lcom/otonoj1301/ytcar/R$string;->gesture_action_scrub:I

    invoke-direct {v1, v14, v15}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/16 v14, 0xc

    aput-object v1, v0, v14

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v15, "reload"

    move/from16 v16, v2

    sget v2, Lcom/otonoj1301/ytcar/R$string;->gesture_action_reload:I

    invoke-direct {v1, v15, v2}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v15, "scroll_top"

    move/from16 v17, v2

    sget v2, Lcom/otonoj1301/ytcar/R$string;->gesture_action_scroll_top:I

    invoke-direct {v1, v15, v2}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    const-string v15, "show_tabs"

    move/from16 v18, v3

    sget v3, Lcom/otonoj1301/ytcar/R$string;->gesture_action_show_sites:I

    invoke-direct {v1, v15, v3}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;-><init>(Ljava/lang/String;I)V

    const/16 v3, 0xf

    aput-object v1, v0, v3

    sput-object v0, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->ACTIONS:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    .line 57
    new-array v0, v2, [Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    new-instance v19, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v21, Lcom/otonoj1301/ytcar/R$string;->gesture_tap_single:I

    const/16 v23, 0x0

    const/16 v24, -0x1

    const-string v20, "tap_single"

    const-string v22, "play_pause"

    invoke-direct/range {v19 .. v24}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v19, v0, v16

    new-instance v20, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v22, Lcom/otonoj1301/ytcar/R$string;->gesture_tap_double:I

    const/16 v24, 0x0

    const/16 v25, -0x1

    const-string v21, "tap_double"

    const-string v23, "voice_search"

    invoke-direct/range {v20 .. v25}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v20, v0, v18

    new-instance v21, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v23, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_1_up:I

    const/16 v25, 0x1

    const/16 v26, 0x0

    const-string v22, "swipe_1_up"

    const-string v24, "full_view_enter"

    invoke-direct/range {v21 .. v26}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v21, v0, v4

    new-instance v22, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v24, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_1_down:I

    const/16 v26, 0x1

    const/16 v27, 0x1

    const-string v23, "swipe_1_down"

    const-string v25, "full_view_exit"

    invoke-direct/range {v22 .. v27}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v22, v0, v5

    new-instance v23, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v25, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_1_left:I

    const/16 v28, 0x2

    const-string v24, "swipe_1_left"

    const-string v26, "scrub"

    invoke-direct/range {v23 .. v28}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v23, v0, v6

    new-instance v24, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v26, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_1_right:I

    const/16 v28, 0x1

    const/16 v29, 0x3

    const-string v25, "swipe_1_right"

    const-string v27, "scrub"

    invoke-direct/range {v24 .. v29}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v24, v0, v7

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v3, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_2_up:I

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v2, "swipe_2_up"

    const-string v4, "full_view_enter"

    invoke-direct/range {v1 .. v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v1, v0, v8

    new-instance v2, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v4, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_2_down:I

    const/4 v6, 0x2

    const/4 v7, 0x1

    const-string v3, "swipe_2_down"

    const-string v5, "full_view_exit"

    invoke-direct/range {v2 .. v7}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v2, v0, v9

    new-instance v3, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v5, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_2_left:I

    const/4 v7, 0x2

    const/4 v8, 0x2

    const-string v4, "swipe_2_left"

    const-string v6, "video_previous"

    invoke-direct/range {v3 .. v8}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v3, v0, v10

    new-instance v4, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v6, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_2_right:I

    const/4 v9, 0x3

    const-string v5, "swipe_2_right"

    const-string v7, "forward_or_next"

    invoke-direct/range {v4 .. v9}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v4, v0, v11

    new-instance v5, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v7, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_3_up:I

    const/4 v10, 0x0

    const-string v6, "swipe_3_up"

    const-string v8, "none"

    invoke-direct/range {v5 .. v10}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v5, v0, v12

    new-instance v6, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v8, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_3_down:I

    const/4 v10, 0x3

    const/4 v11, 0x1

    const-string v7, "swipe_3_down"

    const-string v9, "none"

    invoke-direct/range {v6 .. v11}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v6, v0, v13

    new-instance v7, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v9, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_3_left:I

    const/4 v11, 0x3

    const/4 v12, 0x2

    const-string v8, "swipe_3_left"

    const-string v10, "none"

    invoke-direct/range {v7 .. v12}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v7, v0, v14

    new-instance v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    sget v3, Lcom/otonoj1301/ytcar/R$string;->gesture_swipe_3_right:I

    const/4 v5, 0x3

    const/4 v6, 0x3

    const-string v2, "swipe_3_right"

    const-string v4, "none"

    invoke-direct/range {v1 .. v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    aput-object v1, v0, v17

    sput-object v0, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->GESTURES:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static action(Landroid/content/Context;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)Ljava/lang/String;
    .locals 2

    .line 81
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->defaultAction()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 82
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->actionIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->defaultAction()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static actionIndex(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 91
    :goto_0
    sget-object v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->ACTIONS:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 92
    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->id()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static reset(Landroid/content/Context;)V
    .locals 0

    .line 97
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;Ljava/lang/String;)V
    .locals 1

    .line 86
    invoke-static {p2}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->actionIndex(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->defaultAction()Ljava/lang/String;

    move-result-object p2

    .line 87
    :cond_0
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static store(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 77
    const-string v0, "gesture_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
