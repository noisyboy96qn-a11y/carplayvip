.class Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;
.super Ljava/lang/Object;
.source "MediaButtonHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->onVoiceRmsChanged(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$halo:Landroid/view/View;

.field final synthetic val$rmsdB:F


# direct methods
.method constructor <init>(Landroid/view/View;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 702
    iput-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;->val$halo:Landroid/view/View;

    iput p2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;->val$rmsdB:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 705
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfgetvoiceActionRef()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfgetvoiceActionRef()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 706
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    .line 707
    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;->val$halo:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 708
    return-void

    .line 710
    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;->val$halo:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_2

    .line 711
    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;->val$halo:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 713
    :cond_2
    iget v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;->val$rmsdB:F

    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 714
    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, v0

    const v2, 0x3f8a3d71    # 1.08f

    add-float/2addr v1, v2

    .line 715
    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v2

    const/high16 v2, 0x3e800000    # 0.25f

    add-float/2addr v0, v2

    .line 716
    iget-object v2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;->val$halo:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 717
    iget-object v2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$8;->val$halo:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x55

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 718
    return-void
.end method
