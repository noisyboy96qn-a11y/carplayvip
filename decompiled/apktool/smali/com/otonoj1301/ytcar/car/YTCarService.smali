.class public final Lcom/otonoj1301/ytcar/car/YTCarService;
.super Lcom/google/android/apps/auto/sdk/CarActivityService;
.source "YTCarService.java"


# instance fields
.field private greetingTone:Landroid/media/ToneGenerator;

.field private playbackBound:Z

.field private final playbackConnection:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/CarActivityService;-><init>()V

    .line 18
    new-instance v0, Lcom/otonoj1301/ytcar/car/YTCarService$1;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/car/YTCarService$1;-><init>(Lcom/otonoj1301/ytcar/car/YTCarService;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->playbackConnection:Landroid/content/ServiceConnection;

    return-void
.end method


# virtual methods
.method public getCarActivity()Ljava/lang/Class;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/google/android/apps/auto/sdk/CarActivity;",
            ">;"
        }
    .end annotation

    .line 53
    const-class p0, Lcom/otonoj1301/ytcar/car/YTCarActivity;

    return-object p0
.end method

.method public onCreate()V
    .locals 3

    .line 24
    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/CarActivityService;->onCreate()V

    .line 28
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.ltdat.ytcar.CONNECT_PLAYER"

    .line 29
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->playbackConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    .line 28
    invoke-virtual {p0, v0, v1, v2}, Lcom/otonoj1301/ytcar/car/YTCarService;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->playbackBound:Z

    .line 31
    :try_start_0
    new-instance v0, Landroid/media/ToneGenerator;

    const/4 v1, 0x5

    const/16 v2, 0x50

    invoke-direct {v0, v1, v2}, Landroid/media/ToneGenerator;-><init>(II)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->greetingTone:Landroid/media/ToneGenerator;

    const/16 v1, 0x19

    const/16 v2, 0x1c2

    .line 32
    invoke-virtual {v0, v1, v2}, Landroid/media/ToneGenerator;->startTone(II)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 34
    :catch_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->greetingTone:Landroid/media/ToneGenerator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/ToneGenerator;->release()V

    :cond_0
    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->greetingTone:Landroid/media/ToneGenerator;

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->playbackBound:Z

    if-eqz v0, :cond_0

    .line 41
    :try_start_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->playbackConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/car/YTCarService;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->playbackBound:Z

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->greetingTone:Landroid/media/ToneGenerator;

    if-eqz v0, :cond_1

    .line 46
    invoke-virtual {v0}, Landroid/media/ToneGenerator;->stopTone()V

    .line 47
    iget-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->greetingTone:Landroid/media/ToneGenerator;

    invoke-virtual {v0}, Landroid/media/ToneGenerator;->release()V

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/otonoj1301/ytcar/car/YTCarService;->greetingTone:Landroid/media/ToneGenerator;

    .line 50
    :cond_1
    invoke-super {p0}, Lcom/google/android/apps/auto/sdk/CarActivityService;->onDestroy()V

    return-void
.end method
