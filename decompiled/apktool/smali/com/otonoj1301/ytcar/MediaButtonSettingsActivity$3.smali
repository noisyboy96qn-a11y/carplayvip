.class Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;
.super Ljava/lang/Object;
.source "MediaButtonSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->renderButtons()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

.field final synthetic val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 119
    iput-object p2, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;->val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 122
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->-$$Nest$fgetexpandedKeys(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;->val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 123
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->-$$Nest$fgetexpandedKeys(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;->val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 125
    :cond_0
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->-$$Nest$fgetexpandedKeys(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;->val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;->key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 127
    :goto_0
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$3;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->-$$Nest$mrenderButtons(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)V

    .line 128
    return-void
.end method
