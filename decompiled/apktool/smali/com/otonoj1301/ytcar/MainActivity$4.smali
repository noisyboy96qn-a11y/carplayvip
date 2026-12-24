.class Lcom/otonoj1301/ytcar/MainActivity$4;
.super Landroidx/activity/OnBackPressedCallback;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/MainActivity;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/MainActivity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 281
    iput-object p1, p0, Lcom/otonoj1301/ytcar/MainActivity$4;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 2

    .line 283
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity$4;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/MainActivity;->-$$Nest$fgetcurrentPage(Lcom/otonoj1301/ytcar/MainActivity;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity$4;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->phone_player_container:I

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 284
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity$4;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/MainActivity;->-$$Nest$fgetscreen(Lcom/otonoj1301/ytcar/MainActivity;)Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity$4;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/MainActivity;->-$$Nest$fgetscreen(Lcom/otonoj1301/ytcar/MainActivity;)Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    move-result-object v0

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->back()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 285
    :cond_0
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity$4;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/MainActivity;->-$$Nest$mshowScreenPreview(Lcom/otonoj1301/ytcar/MainActivity;)V

    return-void

    .line 288
    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/MainActivity$4;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/MainActivity;->-$$Nest$fgetcurrentPage(Lcom/otonoj1301/ytcar/MainActivity;)I

    move-result v0

    .line 289
    iget-object p0, p0, Lcom/otonoj1301/ytcar/MainActivity$4;->this$0:Lcom/otonoj1301/ytcar/MainActivity;

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    .line 288
    invoke-static {p0}, Lcom/otonoj1301/ytcar/MainActivity;->-$$Nest$mshowHome(Lcom/otonoj1301/ytcar/MainActivity;)V

    return-void

    .line 289
    :cond_2
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/MainActivity;->finish()V

    return-void
.end method
