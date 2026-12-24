.class public final Lcom/otonoj1301/ytcar/ui/ControlFade;
.super Ljava/lang/Object;
.source "ControlFade.java"


# instance fields
.field private active:Z

.field private final controls:Landroid/view/View;

.field private final fade:Ljava/lang/Runnable;

.field private final main:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$TOTrh6CSoyZzNmDeD72893sobpQ(Lcom/otonoj1301/ytcar/ui/ControlFade;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/ControlFade;->lambda$new$0(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->main:Landroid/os/Handler;

    .line 14
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->controls:Landroid/view/View;

    .line 15
    new-instance v0, Lcom/otonoj1301/ytcar/ui/ControlFade$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/otonoj1301/ytcar/ui/ControlFade$$ExternalSyntheticLambda0;-><init>(Lcom/otonoj1301/ytcar/ui/ControlFade;Landroid/view/View;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->fade:Ljava/lang/Runnable;

    return-void
.end method

.method private synthetic lambda$new$0(Landroid/view/View;)V
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->active:Z

    if-eqz p0, :cond_0

    const/high16 p0, 0x3e800000    # 0.25f

    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void
.end method


# virtual methods
.method public pause()V
    .locals 1

    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->active:Z

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->fade:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public resume()V
    .locals 1

    const/4 v0, 0x1

    .line 17
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->active:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/ui/ControlFade;->touch(Z)V

    return-void
.end method

.method public touch(Z)V
    .locals 2

    .line 20
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->fade:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 21
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->controls:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 22
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->active:Z

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/ControlFade;->fade:Ljava/lang/Runnable;

    const-wide/16 v0, 0x1388

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
