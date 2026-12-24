.class public final Lcom/otonoj1301/ytcar/ui/PlaybackWebView;
.super Landroid/webkit/WebView;
.source "PlaybackWebView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/ui/PlaybackWebView$WidthChangedListener;
    }
.end annotation


# instance fields
.field private keepPlayback:Z

.field private widthChangedListener:Lcom/otonoj1301/ytcar/ui/PlaybackWebView$WidthChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 10
    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback:Z

    return-void
.end method


# virtual methods
.method public keepPlayback(Z)V
    .locals 0

    .line 14
    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback:Z

    return-void
.end method

.method public keepsPlayback()Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback:Z

    return p0
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 19
    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebView;->onSizeChanged(IIII)V

    .line 20
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->widthChangedListener:Lcom/otonoj1301/ytcar/ui/PlaybackWebView$WidthChangedListener;

    if-eqz p0, :cond_0

    if-lez p1, :cond_0

    if-eq p1, p3, :cond_0

    .line 21
    invoke-interface {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView$WidthChangedListener;->onWidthChanged(I)V

    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 1

    .line 24
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback:Z

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/webkit/WebView;->onWindowVisibilityChanged(I)V

    return-void

    :cond_0
    const/16 v0, 0x8

    if-eq p1, v0, :cond_1

    const/4 p1, 0x0

    .line 25
    invoke-super {p0, p1}, Landroid/webkit/WebView;->onWindowVisibilityChanged(I)V

    :cond_1
    return-void
.end method

.method public releasePlayback()V
    .locals 1

    const/4 v0, 0x0

    .line 16
    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback(Z)V

    return-void
.end method

.method setWidthChangedListener(Lcom/otonoj1301/ytcar/ui/PlaybackWebView$WidthChangedListener;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->widthChangedListener:Lcom/otonoj1301/ytcar/ui/PlaybackWebView$WidthChangedListener;

    return-void
.end method
