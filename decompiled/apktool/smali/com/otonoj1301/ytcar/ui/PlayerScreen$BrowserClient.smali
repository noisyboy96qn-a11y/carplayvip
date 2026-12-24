.class final Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;
.super Landroid/webkit/WebViewClient;
.source "PlayerScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/ui/PlayerScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BrowserClient"
.end annotation


# instance fields
.field private final tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

.field final synthetic this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;


# direct methods
.method constructor <init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V
    .locals 0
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

    .line 1244
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 5

    .line 1266
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetdestroyed(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {p2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1267
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p2, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    .line 1268
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    .line 1269
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p2, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    .line 1270
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetactive(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result p2

    if-eqz p2, :cond_1

    move p2, v1

    goto :goto_0

    :cond_1
    move p2, v2

    .line 1271
    :goto_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->getWidth()I

    move-result v0

    if-lez v0, :cond_2

    invoke-virtual {p1}, Landroid/webkit/WebView;->getWidth()I

    move-result v0

    .line 1272
    invoke-virtual {p1}, Landroid/webkit/WebView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgethost(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/UiHost;

    move-result-object v4

    invoke-interface {v4}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v4

    .line 1271
    invoke-static {v0, v3, v4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->cssViewportWidth(IFZ)I

    move-result v0

    goto :goto_1

    :cond_2
    move v0, v2

    .line 1273
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "window.__YTCarViewportWidth="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ";\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetfacebookLayoutScript(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nwindow.__YTCarQuality = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgethost(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/UiHost;

    move-result-object v4

    .line 1275
    invoke-interface {v4}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->videoQuality(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ";\nwindow.__YTCarPageId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v4, v4, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    .line 1276
    invoke-static {v4}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ";\nwindow.__YTCarBackground = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    xor-int/lit8 v4, p2, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetbridgeScript(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nwindow.YTCarPlayer && window.YTCarPlayer.setBackground("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    xor-int/lit8 v0, p2, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ");\nwindow.YTCarPlayer && window.YTCarPlayer.setHostVisible("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_3

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetvisible(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v1

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ");\nwindow.YTCarPlayer && window.YTCarPlayer.setFullView("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetcompact(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result p2

    if-eqz p2, :cond_4

    goto :goto_3

    :cond_4
    move v1, v2

    :goto_3
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ");"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 1273
    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1282
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/CookieManager;->flush()V

    .line 1285
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetbackupManager(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/app/backup/BackupManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/backup/BackupManager;->dataChanged()V

    .line 1286
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-boolean v2, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->loading:Z

    .line 1287
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object p2

    if-ne p1, p2, :cond_5

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$mupdateTabs(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetloading(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/ProgressBar;

    move-result-object p0

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_5
    :goto_4
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1249
    iget-object p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetdestroyed(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_0

    .line 1250
    :cond_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-static {p2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isFacebook(Ljava/lang/String;)Z

    move-result p3

    const/4 v0, 0x1

    xor-int/2addr p3, v0

    invoke-virtual {p1, p3}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 1251
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const/4 p3, 0x0

    iput-object p3, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p3, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    .line 1252
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p3, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->videoId:Ljava/lang/String;

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p2, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    .line 1253
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-static {}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->idle()Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object p2

    iput-object p2, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 1254
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canPrevious:Z

    iput-boolean p2, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canNext:Z

    .line 1255
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-boolean v0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->loading:Z

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p3, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->failure:Ljava/lang/String;

    .line 1256
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object p3

    if-eq p1, p3, :cond_1

    :goto_0
    return-void

    .line 1257
    :cond_1
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputenteringFullView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Z)V

    .line 1258
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetfullViewRequest(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)I

    move-result p3

    add-int/2addr p3, v0

    invoke-static {p1, p3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputfullViewRequest(Lcom/otonoj1301/ytcar/ui/PlayerScreen;I)V

    .line 1259
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$mupdateTabs(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    .line 1260
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    iget-object p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p3, p3, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-static {p1, p3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$mupdateSnapshot(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    .line 1261
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    iget-object p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {p1, p3}, Lcom/otonoj1301/ytcar/media/PlaybackService;->resetForNavigation(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V

    .line 1262
    :cond_2
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetloading(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/ProgressBar;

    move-result-object p1

    iget-object p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetcompact(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result p3

    const/16 v0, 0x8

    if-eqz p3, :cond_3

    move p2, v0

    :cond_3
    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1263
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgeterror(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 2

    .line 1290
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetdestroyed(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 1291
    :cond_0
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p2, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    .line 1292
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->loading:Z

    .line 1293
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-static {}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->idle()Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object v0

    iput-object v0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 1294
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Kh\u00f4ng t\u1ea3i \u0111\u01b0\u1ee3c trang. Ki\u1ec3m tra k\u1ebft n\u1ed1i v\u00e0 ch\u1ea1m t\u1ea3i l\u1ea1i.\n\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/webkit/WebResourceError;->getDescription()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->failure:Ljava/lang/String;

    .line 1295
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object p3

    if-eq p1, p3, :cond_1

    goto :goto_0

    .line 1296
    :cond_1
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetloading(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1297
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgeterror(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p3, p3, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->failure:Ljava/lang/String;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1298
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgeterror(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1299
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p2, p2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-static {p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$mupdateSnapshot(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    .line 1300
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {p1, p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->resetForNavigation(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 0

    .line 1303
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    const-string p2, "WebView \u0111\u00e3 d\u1eebng. M\u1edf l\u1ea1i YTCar \u0111\u1ec3 ti\u1ebfp t\u1ee5c."

    invoke-static {p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$mshowStatus(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;)V

    .line 1304
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;

    move-result-object p1

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-virtual {p1, p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->detach(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 1

    invoke-static {p2}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->shouldInterceptAd(Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 1246
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
