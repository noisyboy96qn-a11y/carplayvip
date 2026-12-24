.class Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;
.super Ljava/lang/Object;
.source "PlayerScreen.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/ui/PlayerScreen;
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

    .line 131
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3

    .line 133
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetdestroyed(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    check-cast p2, Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;->service()Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/media/PlaybackService;)V

    .line 135
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgethost(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/UiHost;

    move-result-object p2

    invoke-interface {p2}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetactive(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 136
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {p1, p2}, Lcom/otonoj1301/ytcar/media/PlaybackService;->attach(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V

    .line 137
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v0

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v1

    iget-boolean v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canNext:Z

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v2

    iget-boolean v2, v2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canPrevious:Z

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/otonoj1301/ytcar/media/PlaybackService;->refreshSession(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Lcom/otonoj1301/ytcar/media/PlayerSnapshot;ZZ)V

    .line 139
    :cond_1
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetpendingUrl(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetpendingUrl(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputpendingUrl(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 141
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/media/PlaybackService;)V

    return-void
.end method
