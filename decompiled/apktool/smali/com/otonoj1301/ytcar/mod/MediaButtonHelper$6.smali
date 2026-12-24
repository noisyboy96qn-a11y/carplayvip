.class Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$6;
.super Ljava/lang/Object;
.source "MediaButtonHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->saveSyncUrl(Landroid/content/Context;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$targetRef:Ljava/lang/ref/WeakReference;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/ref/WeakReference;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 579
    iput-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$6;->val$targetRef:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$6;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 582
    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$6;->val$targetRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$SyncCallback;

    .line 583
    if-eqz v0, :cond_0

    .line 584
    iget-object v1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$6;->val$url:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$SyncCallback;->onSyncUrl(Ljava/lang/String;)V

    .line 586
    :cond_0
    return-void
.end method
