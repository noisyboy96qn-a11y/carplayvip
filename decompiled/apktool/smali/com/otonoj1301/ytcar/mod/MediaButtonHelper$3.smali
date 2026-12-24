.class Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;
.super Ljava/lang/Object;
.source "MediaButtonHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->bindCarMicSetting(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$valView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 196
    iput-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;->val$valView:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 199
    iget-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->getCarMicMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$smcarMicIndex(Ljava/lang/String;)I

    move-result p1

    .line 200
    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Theme.YTCar.DialogAlert"

    const-string v3, "style"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 201
    if-eqz v0, :cond_0

    .line 202
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    goto :goto_0

    .line 203
    :cond_0
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;->val$activity:Landroid/app/Activity;

    const v2, 0x10302d1

    invoke-direct {v1, v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 204
    :goto_0
    const-string v0, "Micro khi tr\u00ean xe"

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 205
    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfgetCAR_MIC_LABELS()[Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3$1;

    iget-object v3, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;->val$activity:Landroid/app/Activity;

    iget-object v4, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;->val$valView:Landroid/widget/TextView;

    invoke-direct {v2, p0, v3, v4}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3$1;-><init>(Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v1, v0, p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 218
    const-string p1, "Hu\u1ef7"

    const/4 v0, 0x0

    invoke-virtual {v1, p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 219
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 220
    return-void
.end method
