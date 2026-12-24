.class Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;
.super Ljava/lang/Object;
.source "MediaButtonSettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->showActionDialog(Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

.field final synthetic val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

.field final synthetic val$pressType:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;)V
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

    .line 232
    iput-object p2, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;->val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    iput-object p3, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;->val$pressType:Ljava/lang/String;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 235
    if-ltz p2, :cond_0

    sget-object v0, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->ACTIONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    array-length v0, v0

    if-ge p2, v0, :cond_0

    .line 236
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;->val$button:Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;->val$pressType:Ljava/lang/String;

    sget-object v3, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->ACTIONS:[Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;

    aget-object p2, v3, p2

    iget-object p2, p2, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ActionDef;->id:Ljava/lang/String;

    invoke-static {v0, v1, v2, p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->setAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$ButtonDef;Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    new-instance p2, Landroid/app/backup/BackupManager;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-direct {p2, v0}, Landroid/app/backup/BackupManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2}, Landroid/app/backup/BackupManager;->dataChanged()V

    .line 243
    iget-object p2, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$6;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-static {p2}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->-$$Nest$mrenderButtons(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)V

    .line 245
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 246
    return-void
.end method
