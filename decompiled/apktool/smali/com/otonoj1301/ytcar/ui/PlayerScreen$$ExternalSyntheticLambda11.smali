.class public final synthetic Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/webkit/WebViewCompat$WebMessageListener;


# instance fields
.field public final synthetic f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

.field public final synthetic f$1:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

.field public final synthetic f$2:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;


# direct methods
.method public synthetic constructor <init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Lcom/otonoj1301/ytcar/ui/PlaybackWebView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda11;->f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    iput-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda11;->f$1:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda11;->f$2:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    return-void
.end method


# virtual methods
.method public final onPostMessage(Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;ZLandroidx/webkit/JavaScriptReplyProxy;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda11;->f$0:Lcom/otonoj1301/ytcar/ui/PlayerScreen;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda11;->f$1:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda11;->f$2:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    move-object v7, p5

    invoke-static/range {v0 .. v7}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->$r8$lambda$RHtRn1Hy6Sw1EGbM2KdmLE1olOw(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Lcom/otonoj1301/ytcar/ui/PlaybackWebView;Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;ZLandroidx/webkit/JavaScriptReplyProxy;)V

    return-void
.end method
