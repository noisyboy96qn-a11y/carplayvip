.class final Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;
.super Ljava/lang/Object;
.source "PlayerScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/ui/PlayerScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BrowserTab"
.end annotation


# instance fields
.field acceptedUrl:Ljava/lang/String;

.field advertisement:Z

.field audioMuted:Z

.field canNext:Z

.field canPrevious:Z

.field currentPageUrl:Ljava/lang/String;

.field failure:Ljava/lang/String;

.field final key:Ljava/lang/String;

.field lastSaved:J

.field loading:Z

.field pageToken:Ljava/lang/String;

.field playOnReturn:Z

.field progress:I

.field final restore:Lcom/otonoj1301/ytcar/core/PositionRestore;

.field restoreFullView:Z

.field resumeAttempt:J

.field resumeAudibleSince:J

.field resumePlaying:Ljava/lang/Boolean;

.field resumeUrl:Ljava/lang/String;

.field siteUrl:Ljava/lang/String;

.field snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

.field final synthetic this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

.field videoId:Ljava/lang/String;

.field final web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

.field webPaused:Z


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 235
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 223
    iput-wide v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAttempt:J

    .line 224
    iput-wide v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAudibleSince:J

    .line 227
    new-instance v0, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgethost(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/UiHost;

    move-result-object v1

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    .line 228
    new-instance v0, Lcom/otonoj1301/ytcar/core/PositionRestore;

    invoke-direct {v0}, Lcom/otonoj1301/ytcar/core/PositionRestore;-><init>()V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restore:Lcom/otonoj1301/ytcar/core/PositionRestore;

    .line 230
    invoke-static {}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->idle()Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object v0

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 235
    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->key:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$mconfigureWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    return-void
.end method
