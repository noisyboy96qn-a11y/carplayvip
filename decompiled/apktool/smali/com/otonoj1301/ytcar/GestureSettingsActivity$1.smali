.class Lcom/otonoj1301/ytcar/GestureSettingsActivity$1;
.super Ljava/lang/Object;
.source "GestureSettingsActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/GestureSettingsActivity;->renderGestures()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/GestureSettingsActivity;

.field final synthetic val$gesture:Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/GestureSettingsActivity;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)V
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

    .line 75
    iput-object p2, p0, Lcom/otonoj1301/ytcar/GestureSettingsActivity$1;->val$gesture:Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/GestureSettingsActivity$1;->this$0:Lcom/otonoj1301/ytcar/GestureSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 78
    sget-object p1, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->ACTIONS:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;

    aget-object p1, p1, p3

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Action;->id()Ljava/lang/String;

    move-result-object p1

    .line 79
    iget-object p2, p0, Lcom/otonoj1301/ytcar/GestureSettingsActivity$1;->this$0:Lcom/otonoj1301/ytcar/GestureSettingsActivity;

    iget-object p3, p0, Lcom/otonoj1301/ytcar/GestureSettingsActivity$1;->val$gesture:Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    invoke-static {p2, p3}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->action(Landroid/content/Context;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 81
    :cond_0
    iget-object p2, p0, Lcom/otonoj1301/ytcar/GestureSettingsActivity$1;->this$0:Lcom/otonoj1301/ytcar/GestureSettingsActivity;

    iget-object p3, p0, Lcom/otonoj1301/ytcar/GestureSettingsActivity$1;->val$gesture:Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    invoke-static {p2, p3, p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->setAction(Landroid/content/Context;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;Ljava/lang/String;)V

    .line 82
    new-instance p1, Landroid/app/backup/BackupManager;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/GestureSettingsActivity$1;->this$0:Lcom/otonoj1301/ytcar/GestureSettingsActivity;

    invoke-direct {p1, p0}, Landroid/app/backup/BackupManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/app/backup/BackupManager;->dataChanged()V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
