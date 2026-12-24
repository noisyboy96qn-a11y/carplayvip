.class Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$5;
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
.field final synthetic val$service:Lcom/otonoj1301/ytcar/media/PlaybackService;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/media/PlaybackService;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 425
    iput-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$5;->val$service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 428
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfgetpendingSingleAction()Ljava/lang/String;

    move-result-object v0

    .line 429
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfputclickCount(I)V

    .line 430
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfputpendingButtonKey(Ljava/lang/String;)V

    .line 431
    invoke-static {v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfputpendingSingleAction(Ljava/lang/String;)V

    .line 432
    if-eqz v0, :cond_0

    .line 433
    iget-object v1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$5;->val$service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-virtual {v1, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->dispatchCustomMediaAction(Ljava/lang/String;)V

    .line 435
    :cond_0
    return-void
.end method
