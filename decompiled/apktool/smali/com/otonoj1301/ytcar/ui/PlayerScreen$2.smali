.class Lcom/otonoj1301/ytcar/ui/PlayerScreen$2;
.super Ljava/lang/Object;
.source "PlayerScreen.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/ui/PlayerScreen;->wireControls()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 465
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$2;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 468
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$2;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetchangingInput(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$2;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$msetPageInput(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
