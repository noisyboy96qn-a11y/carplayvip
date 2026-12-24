.class Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;
.super Ljava/lang/Object;
.source "MediaButtonSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->addPressRow(Landroid/widget/LinearLayout;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;IIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

.field final synthetic val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

.field final synthetic val$pressLabel:Ljava/lang/String;

.field final synthetic val$pressType:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 204
    iput-object p2, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;->val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    iput-object p3, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;->val$pressType:Ljava/lang/String;

    iput-object p4, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;->val$pressLabel:Ljava/lang/String;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 207
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;->val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;->val$pressType:Ljava/lang/String;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$5;->val$pressLabel:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->-$$Nest$mshowActionDialog(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    return-void
.end method
