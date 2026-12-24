.class Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$4;
.super Ljava/lang/Object;
.source "MediaButtonHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->handleMediaKey(Lcom/otonoj1301/ytcar/media/PlaybackService;Landroid/view/KeyEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$longAction:Ljava/lang/String;

.field final synthetic val$service:Lcom/otonoj1301/ytcar/media/PlaybackService;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/media/PlaybackService;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 373
    iput-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$4;->val$service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$4;->val$longAction:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 376
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfputlongPressHandled(Z)V

    .line 377
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfputclickCount(I)V

    .line 378
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfputpendingButtonKey(Ljava/lang/String;)V

    .line 379
    invoke-static {v0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfputpendingSingleAction(Ljava/lang/String;)V

    .line 380
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$smcancelSingleClick()V

    .line 381
    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$4;->val$service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$4;->val$longAction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->dispatchCustomMediaAction(Ljava/lang/String;)V

    .line 382
    return-void
.end method
