.class Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$2;
.super Ljava/lang/Object;
.source "MediaButtonSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$2;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 49
    iget-object p1, p0, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity$2;->this$0:Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/MediaButtonSettingsActivity;->finish()V

    .line 50
    return-void
.end method
