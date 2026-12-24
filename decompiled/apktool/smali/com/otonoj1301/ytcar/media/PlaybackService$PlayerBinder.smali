.class public final Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;
.super Landroid/os/Binder;
.source "PlaybackService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/media/PlaybackService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "PlayerBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;


# direct methods
.method public constructor <init>(Lcom/otonoj1301/ytcar/media/PlaybackService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 49
    iput-object p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public service()Lcom/otonoj1301/ytcar/media/PlaybackService;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    return-object p0
.end method
