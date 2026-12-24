.class final Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;
.super Landroid/webkit/WebChromeClient;
.source "PlayerScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otonoj1301/ytcar/ui/PlayerScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ChromeClient"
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

    .line 1311
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    return-void
.end method


# virtual methods
.method public onHideCustomView()V
    .locals 3

    .line 1327
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v1

    if-eq v0, v1, :cond_0

    return-void

    .line 1331
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetuserFullView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetgestureNavigationFullView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isYoutube(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    .line 1332
    invoke-static {v0}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isFacebookReel(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    if-nez v0, :cond_3

    .line 1334
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v2, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputuserFullView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Z)V

    .line 1335
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-boolean v1, v2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restoreFullView:Z

    .line 1337
    :cond_3
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$mhideCustomView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    .line 1338
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$mcompact(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Z)V

    return-void
.end method

.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .locals 3

    .line 1342
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1343
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const-string v1, "android.webkit.resource.PROTECTED_MEDIA_ID"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v2

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1344
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getOrigin()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/otonoj1301/ytcar/core/NavigationRules;->sameOrigin(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1345
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    return-void

    .line 1346
    :cond_0
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    return-void
.end method

.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 1

    .line 1313
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetdestroyed(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1314
    :cond_0
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput p2, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->progress:I

    .line 1315
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v0

    if-ne p1, v0, :cond_1

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetloading(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/ProgressBar;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onShowCustomView(Landroid/view/View;Landroid/webkit/WebChromeClient$CustomViewCallback;)V
    .locals 2

    .line 1318
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetactive(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetcustomView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1319
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputcustomView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {v0, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fputcustomCallback(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/webkit/WebChromeClient$CustomViewCallback;)V

    .line 1320
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetfullscreen(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/FrameLayout;

    move-result-object p2

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1321
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetfullscreen(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/FrameLayout;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1322
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetfullscreen(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 1323
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$fgetweb(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setVisibility(I)V

    .line 1324
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;->this$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->-$$Nest$mcompact(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Z)V

    return-void

    .line 1318
    :cond_1
    :goto_0
    invoke-interface {p2}, Landroid/webkit/WebChromeClient$CustomViewCallback;->onCustomViewHidden()V

    return-void
.end method
