.class Lcom/otonoj1301/ytcar/media/PlaybackService$1;
.super Landroid/support/v4/media/session/MediaSessionCompat$Callback;
.source "PlaybackService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/otonoj1301/ytcar/media/PlaybackService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/media/PlaybackService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 75
    iput-object p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-direct {p0}, Landroid/support/v4/media/session/MediaSessionCompat$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onFastForward()V
    .locals 2

    .line 83
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    const-wide/16 v0, 0x2710

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seekRelative(J)V

    return-void
.end method

.method public onMediaButtonEvent(Landroid/content/Intent;)Z
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-static {v0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->-$$Nest$mhandleMediaButtonIntent(Lcom/otonoj1301/ytcar/media/PlaybackService;Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/support/v4/media/session/MediaSessionCompat$Callback;->onMediaButtonEvent(Landroid/content/Intent;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public onPause()V
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    return-void
.end method

.method public onPlay()V
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    return-void
.end method

.method public onPlayFromMediaId(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 0

    .line 88
    const-string p2, "youtube"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    const-string p1, "https://m.youtube.com/"

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->open(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onPlayFromSearch(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 2

    .line 91
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommandParser;->parse(Ljava/lang/String;)Lcom/otonoj1301/ytcar/core/VoiceCommand;

    move-result-object p2

    .line 92
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->type()Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    move-result-object v0

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->OPEN_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    if-ne v0, v1, :cond_0

    const-string p1, "https://m.youtube.com/"

    goto :goto_0

    .line 93
    :cond_0
    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->type()Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    move-result-object v0

    sget-object v1, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->SEARCH_YOUTUBE:Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    if-ne v0, v1, :cond_1

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->text()Ljava/lang/String;

    move-result-object p1

    :cond_1
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->youtubeSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 92
    :goto_0
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->open(Ljava/lang/String;)V

    return-void
.end method

.method public onPlayFromUri(Landroid/net/Uri;Landroid/os/Bundle;)V
    .locals 0

    .line 96
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->open(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onRewind()V
    .locals 2

    .line 84
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    const-wide/16 v0, -0x2710

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seekRelative(J)V

    return-void
.end method

.method public onSeekTo(J)V
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-virtual {p0, p1, p2}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seek(J)V

    return-void
.end method

.method public onSkipToNext()V
    .locals 1

    .line 85
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    const-string v0, "next"

    invoke-static {p0, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->-$$Nest$mskip(Lcom/otonoj1301/ytcar/media/PlaybackService;Ljava/lang/String;)V

    return-void
.end method

.method public onSkipToPrevious()V
    .locals 1

    .line 86
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    const-string v0, "previous"

    invoke-static {p0, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->-$$Nest$mskip(Lcom/otonoj1301/ytcar/media/PlaybackService;Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService$1;->this$0:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->stop()V

    return-void
.end method
