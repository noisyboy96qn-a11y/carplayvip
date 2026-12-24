.class Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$4;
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

    .line 154
    iput-object p2, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$4;->val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$4;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 157
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$4;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$4;->val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    invoke-static {p1, v0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->resetButton(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;)V

    .line 158
    new-instance p1, Landroid/app/backup/BackupManager;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$4;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-direct {p1, v0}, Landroid/app/backup/BackupManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/app/backup/BackupManager;->dataChanged()V

    .line 159
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$4;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->-$$Nest$mrenderButtons(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)V

    .line 160
    return-void
.end method
