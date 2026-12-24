.class Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$7;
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

    .line 604
    iput-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$7;->val$targetRef:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$7;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 607
    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$7;->val$targetRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$SyncCallback;

    .line 608
    if-eqz v0, :cond_0

    .line 609
    iget-object v1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$7;->val$url:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$SyncCallback;->onSyncUrl(Ljava/lang/String;)V

    .line 611
    :cond_0
    return-void
.end method
