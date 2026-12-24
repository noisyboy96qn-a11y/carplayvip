.class Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3$1;
.super Ljava/lang/Object;
.source "MediaButtonHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$valView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 205
    iput-object p2, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3$1;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3$1;->val$valView:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3$1;->this$0:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 208
    if-ltz p2, :cond_0

    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfgetCAR_MIC_KEYS()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-ge p2, v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3$1;->val$activity:Landroid/app/Activity;

    const-string v1, "media_button_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfgetCAR_MIC_KEYS()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, p2

    .line 210
    const-string v2, "car_mic_mode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 211
    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3$1;->val$valView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 212
    iget-object v0, p0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$3$1;->val$valView:Landroid/widget/TextView;

    invoke-static {}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->-$$Nest$sfgetCAR_MIC_LABELS()[Ljava/lang/String;

    move-result-object v1

    aget-object p2, v1, p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 215
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 216
    return-void
.end method
