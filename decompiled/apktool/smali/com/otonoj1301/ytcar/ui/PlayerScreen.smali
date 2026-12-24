.class public final Lcom/otonoj1301/ytcar/ui/PlayerScreen;
.super Ljava/lang/Object;
.source "PlayerScreen.java"

# interfaces
.implements Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;
.implements Lcom/otonoj1301/ytcar/mod/MediaButtonHelper$SyncCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;,
        Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;,
        Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;
    }
.end annotation


# instance fields
.field private active:Z

.field private final backupManager:Landroid/app/backup/BackupManager;

.field private final bookmarkFavicons:Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

.field private final bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

.field private bound:Z

.field private final bridgeScript:Ljava/lang/String;

.field private changingInput:Z

.field private compact:Z

.field private final connection:Landroid/content/ServiceConnection;

.field private customCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

.field private customView:Landroid/view/View;

.field private destroyed:Z

.field private enteringFullView:Z

.field private final error:Landroid/widget/TextView;

.field private final facebookLayoutScript:Ljava/lang/String;

.field private feedback:Landroid/widget/Toast;

.field private final firstQrImage:Landroid/widget/ImageView;

.field private final firstQrImagePanel:Landroid/view/View;

.field private firstQrReturnFullView:Z

.field private firstQrReturnPageToken:Ljava/lang/String;

.field private firstQrReturnTab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

.field private final fullViewPlayback:Landroid/widget/ImageButton;

.field private fullViewPlaybackHasState:Z

.field private fullViewPlaybackPlaying:Z

.field private fullViewRequest:I

.field private final fullscreen:Landroid/widget/FrameLayout;

.field private gestureNavigationFullView:Z

.field private final hideFullViewPlayback:Ljava/lang/Runnable;

.field private final hideStatusMessage:Ljava/lang/Runnable;

.field private final host:Lcom/otonoj1301/ytcar/ui/UiHost;

.field private final loading:Landroid/widget/ProgressBar;

.field private final main:Landroid/os/Handler;

.field private nextWebTabId:I

.field private pendingUrl:Ljava/lang/String;

.field private final playbackPreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private final playbackPreferences:Landroid/content/SharedPreferences;

.field private restoringPlayback:Z

.field private final root:Landroid/view/View;

.field private scrubDuration:J

.field private scrubPageToken:Ljava/lang/String;

.field private scrubStart:J

.field private scrubTab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

.field private scrubTarget:J

.field private service:Lcom/otonoj1301/ytcar/media/PlaybackService;

.field private final statusMessage:Landroid/widget/TextView;

.field private final statusPanel:Landroid/view/View;

.field private switchingTabs:Z

.field private tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

.field private final tabs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;",
            ">;"
        }
    .end annotation
.end field

.field private userFullView:Z

.field private final viewState:Lcom/otonoj1301/ytcar/ui/ViewStateStore;

.field private visible:Z

.field private final voice:Lcom/otonoj1301/ytcar/voice/VoiceController;

.field private final voiceAction:Landroid/widget/ImageButton;

.field private final voiceActionHint:Landroid/widget/TextView;

.field private final voiceListeningLabel:Landroid/widget/TextView;

.field private final voiceWaveform:Landroid/view/View;

.field private web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

.field private final webInput:Landroid/widget/EditText;


# direct methods
.method public static synthetic $r8$lambda$0PKq5dw7t7Jij0hAHhTRzqr0uTg(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/util/List;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$showBookmarks$0(Ljava/util/List;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic $r8$lambda$2mrvqA61KQEruRpAcbwyvbEhZm0(Lcom/otonoj1301/ytcar/ui/PlayerScreen;ILcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$toggleFullView$0(ILcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3ORqnQehv7BOVL6whCrySIwAIbc(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->exitFullscreen()V

    return-void
.end method

.method public static synthetic $r8$lambda$9KkOZpP5OvMZUsJPM4SA0MhPpgM(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$10(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Dgc8dsv2MJ38FMUHmWLrpQAcX_w(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->syncVideoQuality()V

    return-void
.end method

.method public static synthetic $r8$lambda$GaXGHeOism5D3bhWIq5OL2FcpPQ(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$editor$0(Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Iu4fDK2RrzbPzw9jtEESiqG2VcY(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$6()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$MNhdyIiwv-V2zFPwHeqktT-mrlQ(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$bindQuickLink$0(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PL3c2mrFkGR00l9claWjP5ADqlY(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$9(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QLCn9KntUGFhMYrFOgBfViNDeHA(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$new$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$RHtRn1Hy6Sw1EGbM2KdmLE1olOw(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Lcom/otonoj1301/ytcar/ui/PlaybackWebView;Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;ZLandroidx/webkit/JavaScriptReplyProxy;)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$configureWeb$1(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Lcom/otonoj1301/ytcar/ui/PlaybackWebView;Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;ZLandroidx/webkit/JavaScriptReplyProxy;)V

    return-void
.end method

.method public static synthetic $r8$lambda$S0Q7Ty7RoTiJEo0OOZAb7KWWEmE(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$4(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TURhI3FT_nauCcczhkl6PVZND3o(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$7(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ta2QAUU-eeAOW4mqrTITk_ITnpo(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$12(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ThX6w6tymgt8MY1PMy1lpoIu9Jc(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$configureWeb$0(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$TwS9VbCR-9deNdOLbbfrT_nzHuU(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$13(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UEXAj3k0e1q9MGURMh6ilezACIc(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->finishOrCancelVoiceSearch()V

    return-void
.end method

.method public static synthetic $r8$lambda$VepKdbxXgXYSf8L7w9lL-HgUDMY(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Xa4KKl7_Xz1w2sk-JFR5JGM2t_g(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$5(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XoDJj6g6QROm5VfFuNREGC8xIeY(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/UiHost;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$new$1(Lcom/otonoj1301/ytcar/ui/UiHost;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZBzuON66Jh3cyOzZr247myqqodA(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showStatus(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_6wkU8cI73a1N0OY-eXW_lfOkjI(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$15(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$h4-cqOCig30nzbagA1kmCTrFJBc(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$11(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jC6tqcmpjQOvrG1vqGmF3LDhymk(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$8(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jmvkqiDVbBRKZz_1Dz4vWRDEcBM(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$14(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$kmNFiV6lVBhzoDgzCJ2HbGih8VA(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/UiHost;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$new$0(Lcom/otonoj1301/ytcar/ui/UiHost;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lYdGIELBrks7NyQRq_WahBZS0fI(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$o4LqbiDwhAzm3LvLsCEGbGM0FqU(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$command$0(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$par1ZA8MGxFs2NpGskg3jkkuGI8(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$q4iBToZ5kDpBU4y6uycrAqGtQ6I(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$configureGestureMappings$0(Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r1tN9zW0OKKTRJcOAMNhvp0bY6k(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$new$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$sYRqtg0QisexTLHvUDZ_jdPbUHM(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->lambda$wireControls$0(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetactive(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->active:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetbackupManager(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/app/backup/BackupManager;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->backupManager:Landroid/app/backup/BackupManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbookmarkFavicons(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bookmarkFavicons:Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbridgeScript(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bridgeScript:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetchangingInput(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->changingInput:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcompact(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcustomView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdestroyed(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgeterror(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->error:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfacebookLayoutScript(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->facebookLayoutScript:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfullViewRequest(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)I
    .locals 0

    iget p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewRequest:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetfullscreen(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullscreen:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetgestureNavigationFullView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->gestureNavigationFullView:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/UiHost;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetloading(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/widget/ProgressBar;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->loading:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpendingUrl(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pendingUrl:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetroot(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrubDuration(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)J
    .locals 2

    iget-wide v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->scrubDuration:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetscrubPageToken(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->scrubPageToken:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrubStart(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)J
    .locals 2

    iget-wide v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->scrubStart:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetscrubTab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->scrubTab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrubTarget(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)J
    .locals 2

    iget-wide v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->scrubTarget:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/media/PlaybackService;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetuserFullView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetvisible(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->visible:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetweb(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)Lcom/otonoj1301/ytcar/ui/PlaybackWebView;
    .locals 0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcustomCallback(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/webkit/WebChromeClient$CustomViewCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcustomView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputenteringFullView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputfullViewRequest(Lcom/otonoj1301/ytcar/ui/PlayerScreen;I)V
    .locals 0

    iput p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewRequest:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpendingUrl(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pendingUrl:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputscrubDuration(Lcom/otonoj1301/ytcar/ui/PlayerScreen;J)V
    .locals 0

    iput-wide p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->scrubDuration:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputscrubPageToken(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->scrubPageToken:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputscrubStart(Lcom/otonoj1301/ytcar/ui/PlayerScreen;J)V
    .locals 0

    iput-wide p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->scrubStart:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputscrubTab(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V
    .locals 0

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->scrubTab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputscrubTarget(Lcom/otonoj1301/ytcar/ui/PlayerScreen;J)V
    .locals 0

    iput-wide p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->scrubTarget:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputservice(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/media/PlaybackService;)V
    .locals 0

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputuserFullView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcompact(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mconfigureWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->configureWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhideCustomView(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideCustomView()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPageInput(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->setPageInput(Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowStatus(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showStatus(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSnapshot(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTabs(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateTabs()V

    return-void
.end method

.method public constructor <init>(Lcom/otonoj1301/ytcar/ui/UiHost;)V
    .locals 8

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabs:Ljava/util/Map;

    .line 92
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->main:Landroid/os/Handler;

    .line 131
    new-instance v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$1;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->connection:Landroid/content/ServiceConnection;

    .line 146
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    .line 147
    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda37;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/UiHost;)V

    iput-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->playbackPreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 153
    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v2, v2, 0x2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 154
    invoke-static {v3}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V

    .line 155
    :cond_0
    new-instance v2, Lcom/otonoj1301/ytcar/ui/ViewStateStore;

    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v4

    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v5

    invoke-direct {v2, v4, v5}, Lcom/otonoj1301/ytcar/ui/ViewStateStore;-><init>(Landroid/content/Context;Z)V

    iput-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->viewState:Lcom/otonoj1301/ytcar/ui/ViewStateStore;

    .line 156
    new-instance v4, Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    .line 157
    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->playbackPreferences:Landroid/content/SharedPreferences;

    .line 158
    invoke-interface {v4, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 159
    new-instance v1, Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bookmarkFavicons:Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

    .line 160
    new-instance v1, Landroid/app/backup/BackupManager;

    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/app/backup/BackupManager;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->backupManager:Landroid/app/backup/BackupManager;

    .line 161
    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/ui/ViewStateStore;->read()Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;

    move-result-object v1

    .line 162
    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v4, Lcom/otonoj1301/ytcar/R$layout;->player:I

    new-instance v5, Landroid/widget/FrameLayout;

    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    .line 163
    move-object v4, v2

    check-cast v4, Lcom/otonoj1301/ytcar/ui/PlayerLayout;

    new-instance v5, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda38;

    invoke-direct {v5, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda38;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v4, v5}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->setMediaKeyListener(Ljava/util/function/Predicate;)V

    .line 164
    sget v4, Lcom/otonoj1301/ytcar/R$id;->error_message:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->error:Landroid/widget/TextView;

    .line 165
    sget v4, Lcom/otonoj1301/ytcar/R$id;->status_panel:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->statusPanel:Landroid/view/View;

    .line 166
    sget v4, Lcom/otonoj1301/ytcar/R$id;->status_message:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->statusMessage:Landroid/widget/TextView;

    .line 167
    sget v4, Lcom/otonoj1301/ytcar/R$id;->voice_action:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageButton;

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceAction:Landroid/widget/ImageButton;

    .line 168
    sget v4, Lcom/otonoj1301/ytcar/R$id;->voice_listening_label:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceListeningLabel:Landroid/widget/TextView;

    .line 169
    sget v4, Lcom/otonoj1301/ytcar/R$id;->voice_action_hint:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceActionHint:Landroid/widget/TextView;

    .line 170
    sget v4, Lcom/otonoj1301/ytcar/R$id;->voice_waveform:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceWaveform:Landroid/view/View;

    .line 171
    sget v4, Lcom/otonoj1301/ytcar/R$id;->loading:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ProgressBar;

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->loading:Landroid/widget/ProgressBar;

    .line 172
    sget v4, Lcom/otonoj1301/ytcar/R$id;->fullscreen_container:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout;

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullscreen:Landroid/widget/FrameLayout;

    .line 173
    sget v4, Lcom/otonoj1301/ytcar/R$id;->first_qr_image_panel:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrImagePanel:Landroid/view/View;

    .line 174
    sget v4, Lcom/otonoj1301/ytcar/R$id;->first_qr_image:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrImage:Landroid/widget/ImageView;

    .line 175
    sget v4, Lcom/otonoj1301/ytcar/R$id;->full_view_playback:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageButton;

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlayback:Landroid/widget/ImageButton;

    .line 176
    new-instance v4, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda3;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideFullViewPlayback:Ljava/lang/Runnable;

    .line 179
    new-instance v4, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda4;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideStatusMessage:Ljava/lang/Runnable;

    .line 183
    sget v4, Lcom/otonoj1301/ytcar/R$id;->web_input_container:I

    sget v5, Lcom/otonoj1301/ytcar/R$string;->input_hint:I

    invoke-direct {p0, v4, v5}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->editor(II)Landroid/widget/EditText;

    move-result-object v4

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->webInput:Landroid/widget/EditText;

    .line 184
    const-string v4, "player-bridge.js"

    invoke-direct {p0, v4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->readAsset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bridgeScript:Ljava/lang/String;

    .line 185
    const-string v4, "facebook-layout.js"

    invoke-direct {p0, v4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->readAsset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->facebookLayoutScript:Ljava/lang/String;

    .line 186
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabFor(Ljava/lang/String;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v4

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    .line 187
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    .line 188
    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->siteUrl:Ljava/lang/String;

    .line 189
    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v4, v4, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    .line 190
    invoke-virtual {v4, v6}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setVisibility(I)V

    .line 191
    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v4, v4, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restore:Lcom/otonoj1301/ytcar/core/PositionRestore;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->position()J

    move-result-wide v6

    invoke-virtual {v4, v5, v6, v7}, Lcom/otonoj1301/ytcar/core/PositionRestore;->arm(Ljava/lang/String;J)V

    .line 192
    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->playing()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iput-object v5, v4, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumePlaying:Ljava/lang/Boolean;

    .line 193
    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeUrl:Ljava/lang/String;

    .line 194
    new-instance v4, Lcom/otonoj1301/ytcar/voice/VoiceController;

    new-instance v5, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda5;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    new-instance v6, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda6;

    invoke-direct {v6, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda6;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-direct {v4, p1, v5, v6}, Lcom/otonoj1301/ytcar/voice/VoiceController;-><init>(Lcom/otonoj1301/ytcar/ui/UiHost;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)V

    iput-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voice:Lcom/otonoj1301/ytcar/voice/VoiceController;

    .line 208
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->wireControls()V

    .line 209
    invoke-static {}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->idle()Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    .line 210
    new-instance v2, Landroid/content/Intent;

    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v4

    const-class v5, Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-direct {v2, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "com.ltdat.ytcar.CONNECT_PLAYER"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 211
    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v2, v0, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bound:Z

    .line 212
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->url()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V

    .line 213
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/ViewStateStore$Saved;->fullView()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 214
    iput-boolean v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    .line 215
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-boolean v3, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restoreFullView:Z

    .line 216
    invoke-direct {p0, v3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact(Z)V

    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v0

    invoke-static {v0, p0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->registerSync(ZLcom/otonoj1301/ytcar/mod/MediaButtonHelper$SyncCallback;)V

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->registerVoiceHaloFromRoot(Landroid/view/View;)V

    return-void
.end method

.method private bindQuickLink(ILcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V
    .locals 1

    .line 952
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    const/4 v0, 0x0

    if-nez p2, :cond_0

    const/16 p0, 0x8

    .line 954
    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setVisibility(I)V

    const/4 p0, 0x0

    .line 955
    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setTag(Ljava/lang/Object;)V

    .line 956
    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 957
    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setSelected(Z)V

    return-void

    .line 960
    :cond_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 961
    sget v0, Lcom/otonoj1301/ytcar/R$drawable;->ic_bookmark_site:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 962
    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 963
    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setTag(Ljava/lang/Object;)V

    .line 964
    new-instance v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda9;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 965
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bookmarkFavicons:Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Lcom/otonoj1301/ytcar/ui/BookmarkFaviconLoader;->load(Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method private bookmarkEntries()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;",
            ">;"
        }
    .end annotation

    .line 1013
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1014
    new-instance v1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v2}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/otonoj1301/ytcar/R$string;->youtube:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "https://m.youtube.com/"

    invoke-direct {v1, v2, v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1016
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    .line 1017
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private closePageInput()V
    .locals 2

    .line 816
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->web_input_row:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->stopInput()V

    return-void
.end method

.method private compact(Z)V
    .locals 4

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->window()Landroid/view/Window;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->applyImmersive(Landroid/view/Window;Z)V

    :cond_0
    const/4 v0, 0x0

    .line 845
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez p1, :cond_1

    .line 846
    iget v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewRequest:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewRequest:I

    .line 847
    :cond_1
    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    .line 848
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1, p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->onFullViewChanged(Z)V

    .line 849
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v2, Lcom/otonoj1301/ytcar/R$id;->header:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    if-eqz p1, :cond_2

    move v3, v2

    goto :goto_0

    :cond_2
    move v3, v0

    :goto_0
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 850
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v3, Lcom/otonoj1301/ytcar/R$id;->full_view_touch:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz p1, :cond_3

    move v3, v0

    goto :goto_1

    :cond_3
    move v3, v2

    .line 851
    :goto_1
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_4

    .line 852
    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    .line 853
    :cond_4
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    check-cast v1, Lcom/otonoj1301/ytcar/ui/PlayerLayout;

    new-instance v3, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda35;

    invoke-direct {v3, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda35;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v1, p1, v3}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->setFullscreenGesture(ZLjava/lang/Runnable;)V

    if-eqz p1, :cond_5

    .line 855
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->closePageInput()V

    .line 856
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    .line 857
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->loading:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 859
    :cond_5
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v2, Lcom/otonoj1301/ytcar/R$id;->full_view:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    if-eqz p1, :cond_6

    .line 860
    sget v2, Lcom/otonoj1301/ytcar/R$drawable;->ic_fullscreen_exit:I

    goto :goto_2

    :cond_6
    sget v2, Lcom/otonoj1301/ytcar/R$drawable;->ic_fullscreen:I

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 861
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v2}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v2

    if-eqz p1, :cond_7

    sget v3, Lcom/otonoj1301/ytcar/R$string;->exit_fullscreen:I

    goto :goto_3

    :cond_7
    sget v3, Lcom/otonoj1301/ytcar/R$string;->full_view:I

    :goto_3
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 862
    invoke-virtual {v1, p1}, Landroid/widget/ImageButton;->setSelected(Z)V

    .line 863
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-direct {p0, v1, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->syncFullViewPlayback(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;Z)V

    .line 864
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlayback:Landroid/widget/ImageButton;

    invoke-virtual {v1}, Landroid/widget/ImageButton;->getVisibility()I

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlayback:Landroid/widget/ImageButton;

    invoke-virtual {v1}, Landroid/widget/ImageButton;->bringToFront()V

    .line 865
    .line 866
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.YTCarPlayer && window.YTCarPlayer.setFullView("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->javascript(Ljava/lang/String;)V

    .line 867
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v1

    if-nez v1, :cond_a

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->window()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    if-eqz p1, :cond_9

    const/16 v0, 0x1006

    :cond_9
    invoke-virtual {v1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 870
    :cond_a
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->saveView()V

    return-void
.end method

.method private configureGestureMappings()V
    .locals 10

    .line 480
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    check-cast v0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;

    .line 481
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->clearGestureMappings()V

    .line 482
    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$3;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->setScrubListener(Lcom/otonoj1301/ytcar/ui/PlayerLayout$ScrubListener;)V

    .line 512
    sget-object v1, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->GESTURES:[Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v4

    move-object v4, v3

    :goto_0
    if-ge v5, v2, :cond_3

    aget-object v6, v1, v5

    .line 513
    new-instance v7, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda15;

    invoke-direct {v7, p0, v6}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda15;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)V

    .line 514
    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->fingers()I

    move-result v8

    if-nez v8, :cond_1

    .line 515
    const-string v8, "tap_single"

    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    move-object v3, v7

    goto :goto_1

    .line 516
    :cond_0
    const-string v8, "tap_double"

    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->key()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    move-object v4, v7

    goto :goto_1

    .line 517
    :cond_1
    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->fingers()I

    move-result v8

    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->direction()I

    move-result v6

    invoke-virtual {v0, v8, v6, v7}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->setSwipeGesture(IILjava/lang/Runnable;)V

    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 519
    :cond_3
    invoke-virtual {v0, v3, v4}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->setTapGestures(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method private configureWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V
    .locals 5

    .line 288
    iget-object v0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    const/4 v1, 0x4

    .line 289
    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setVisibility(I)V

    const v1, -0xefede9

    .line 290
    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setBackgroundColor(I)V

    .line 291
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v2, Lcom/otonoj1301/ytcar/R$id;->browser_container:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 292
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 293
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 294
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 295
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 296
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 297
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/16 v4, 0x64

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 298
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 299
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 300
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 301
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 302
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 303
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 304
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 305
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1, v0, v2}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 306
    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;

    invoke-direct {v1, p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserClient;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 307
    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;

    invoke-direct {v1, p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$ChromeClient;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 308
    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda10;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setWidthChangedListener(Lcom/otonoj1301/ytcar/ui/PlaybackWebView$WidthChangedListener;)V

    .line 309
    const-string v1, "DOCUMENT_START_SCRIPT"

    invoke-static {v1}, Landroidx/webkit/WebViewFeature;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 310
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->facebookLayoutScript:Ljava/lang/String;

    const-string v2, "https://facebook.com"

    const-string v3, "https://*.facebook.com"

    .line 311
    invoke-static {v2, v3}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    .line 310
    invoke-static {v0, v1, v2}, Landroidx/webkit/WebViewCompat;->addDocumentStartJavaScript(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;)Landroidx/webkit/ScriptHandler;

    .line 313
    :cond_0
    const-string v1, "WEB_MESSAGE_LISTENER"

    invoke-static {v1}, Landroidx/webkit/WebViewFeature;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 314
    const-string v1, "*"

    invoke-static {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    new-instance v2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, p1, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda11;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Lcom/otonoj1301/ytcar/ui/PlaybackWebView;)V

    const-string p0, "YTCarBridge"

    invoke-static {v0, p0, v1, v2}, Landroidx/webkit/WebViewCompat;->addWebMessageListener(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;Landroidx/webkit/WebViewCompat$WebMessageListener;)V

    return-void

    .line 321
    :cond_1
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/otonoj1301/ytcar/R$string;->update_webview:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showStatus(Ljava/lang/String;)V

    return-void
.end method

.method static cssViewportWidth(IFZ)I
    .locals 0

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p0, p0

    const/high16 p2, 0x3f800000    # 1.0f

    .line 330
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    :goto_0
    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private dispatchYoutubeShortcut(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 22

    move-object/from16 v0, p1

    .line 669
    const-string v1, "next"

    move-object/from16 v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2a

    goto :goto_0

    :cond_0
    const/16 v1, 0x2c

    :goto_0
    move v8, v1

    .line 670
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 671
    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    .line 672
    new-instance v9, Landroid/view/KeyEvent;

    const/16 v20, 0x0

    const/16 v21, 0x101

    const/4 v14, 0x0

    const/16 v15, 0x3b

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v18, -0x1

    const/16 v19, 0x0

    move-wide v12, v3

    move-wide v10, v3

    invoke-direct/range {v9 .. v21}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    invoke-virtual {v0, v9}, Landroid/webkit/WebView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 675
    new-instance v2, Landroid/view/KeyEvent;

    const/4 v13, 0x0

    const/16 v14, 0x101

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, -0x1

    const/4 v12, 0x0

    move-wide v5, v3

    invoke-direct/range {v2 .. v14}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 678
    new-instance v2, Landroid/view/KeyEvent;

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v14}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 681
    new-instance v9, Landroid/view/KeyEvent;

    const/4 v14, 0x1

    const/16 v17, 0x0

    move-wide v12, v3

    move-wide v10, v3

    invoke-direct/range {v9 .. v21}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    invoke-virtual {v0, v9}, Landroid/webkit/WebView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    return-void
.end method

.method private dp(I)I
    .locals 0

    int-to-float p1, p1

    .line 416
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private editor(II)Landroid/widget/EditText;
    .locals 2

    .line 426
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->createEditor()Landroid/widget/EditText;

    move-result-object v0

    const/4 v1, 0x1

    .line 427
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 428
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(I)V

    const/high16 p2, 0x41600000    # 14.0f

    .line 429
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextSize(F)V

    const p2, -0xa0806

    .line 430
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextColor(I)V

    const p2, -0x5a5245

    .line 431
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 p2, 0x2

    .line 432
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 433
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p2, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 434
    new-instance p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda36;

    invoke-direct {p1, p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda36;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Landroid/widget/EditText;)V

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private existingPageTab(Ljava/lang/String;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;
    .locals 4

    .line 258
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->existingSiteTab(Ljava/lang/String;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 260
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    .line 261
    const-string v2, "youtube"

    iget-object v3, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-direct {p0, v1, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->sameSite(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private existingSiteTab(Ljava/lang/String;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;
    .locals 2

    .line 251
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isYoutube(Ljava/lang/String;)Z

    move-result v0

    .line 252
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabs:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 251
    const-string p1, "youtube"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    return-object p0

    .line 252
    :cond_0
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    .line 253
    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->siteUrl:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private exitFullscreen()V
    .locals 2

    const/4 v0, 0x0

    .line 1120
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->gestureNavigationFullView:Z

    .line 1121
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    .line 1122
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-boolean v0, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restoreFullView:Z

    .line 1123
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideCustomView()V

    .line 1124
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact(Z)V

    return-void
.end method

.method private finishOrCancelVoiceSearch()V
    .locals 2

    .line 766
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voice:Lcom/otonoj1301/ytcar/voice/VoiceController;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->submitPartialOrCancel()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 767
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideStatusMessage:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 768
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->statusPanel:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private hideCustomView()V
    .locals 3

    .line 1108
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 1109
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullscreen:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 1110
    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    .line 1111
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullscreen:Landroid/widget/FrameLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1112
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setVisibility(I)V

    .line 1113
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    .line 1114
    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    if-eqz v1, :cond_0

    .line 1115
    invoke-interface {v1}, Landroid/webkit/WebChromeClient$CustomViewCallback;->onCustomViewHidden()V

    :cond_0
    return-void
.end method

.method private hideFirstQrImage()V
    .locals 2

    .line 1088
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrImagePanel:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1089
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrImage:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1090
    iput-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrReturnTab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    .line 1091
    iput-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrReturnPageToken:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1092
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrReturnFullView:Z

    return-void
.end method

.method private javascript(Ljava/lang/String;)V
    .locals 1

    .line 690
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$bindQuickLink$0(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Landroid/view/View;)V
    .locals 0

    .line 964
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->selectSite(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$command$0(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 1

    .line 659
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-ne v0, p1, :cond_2

    iget-object v0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 660
    :cond_0
    const-string p2, "true"

    invoke-virtual {p2, p6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-direct {p0, p1, p3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->dispatchYoutubeShortcut(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void

    .line 661
    :cond_1
    invoke-direct {p0, p3, p4, p5}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->sendCommand(Ljava/lang/String;J)V

    :cond_2
    :goto_0
    return-void
.end method

.method private synthetic lambda$configureGestureMappings$0(Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)V
    .locals 0

    .line 513
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->performGesture(Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)V

    return-void
.end method

.method private synthetic lambda$configureWeb$0(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;I)V
    .locals 0

    .line 308
    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->syncFacebookViewport(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;I)V

    return-void
.end method

.method private synthetic lambda$configureWeb$1(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Lcom/otonoj1301/ytcar/ui/PlaybackWebView;Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;ZLandroidx/webkit/JavaScriptReplyProxy;)V
    .locals 0

    .line 316
    iget-boolean p3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez p3, :cond_1

    if-eqz p6, :cond_1

    iget-object p3, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    if-eqz p3, :cond_1

    iget-object p3, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    if-eqz p3, :cond_1

    .line 317
    invoke-virtual {p5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p3

    iget-object p5, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    invoke-static {p3, p5}, Lcom/otonoj1301/ytcar/core/NavigationRules;->sameOrigin(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_1

    iget-object p3, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    .line 318
    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getUrl()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->sameOrigin(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 319
    :cond_0
    invoke-virtual {p4}, Landroidx/webkit/WebMessageCompat;->getData()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->receive(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic lambda$editor$0(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    .line 434
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0, p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->startInput(Landroid/widget/EditText;)V

    return-void
.end method

.method private synthetic lambda$new$0(Lcom/otonoj1301/ytcar/ui/UiHost;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 148
    const-string p2, "video_quality"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->main:Landroid/os/Handler;

    new-instance p2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda12;

    invoke-direct {p2, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda12;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 149
    :cond_0
    const-string p2, "first_qr_image"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->main:Landroid/os/Handler;

    new-instance p3, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda13;

    invoke-direct {p3, p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda13;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/UiHost;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method private synthetic lambda$new$1(Lcom/otonoj1301/ytcar/ui/UiHost;)V
    .locals 0

    .line 150
    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->firstQrImage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideFirstQrImage()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$new$2()V
    .locals 1

    .line 177
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlaybackPlaying:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlayback:Landroid/widget/ImageButton;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$new$3()V
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->statusPanel:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 181
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceAction:Landroid/widget/ImageButton;

    invoke-virtual {p0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    return-void
.end method

.method private synthetic lambda$showBookmarks$0(Ljava/util/List;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 1006
    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const/4 p2, 0x0

    .line 1007
    invoke-direct {p0, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    .line 1008
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->selectSite(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$toggleFullView$0(ILcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 919
    iget-boolean p4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez p4, :cond_0

    iget-boolean p4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-eqz p4, :cond_0

    iget p4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewRequest:I

    if-ne p1, p4, :cond_0

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-ne p1, p2, :cond_0

    iget-object p1, p2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    .line 920
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact(Z)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$wireControls$0(Landroid/view/View;)V
    .locals 0

    .line 439
    const-string p1, "https://m.youtube.com/"

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->selectSite(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$wireControls$1(Landroid/view/View;)V
    .locals 1

    .line 440
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v0, Lcom/otonoj1301/ytcar/R$id;->bookmark_panel:I

    .line 441
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 440
    :goto_0
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    return-void
.end method

.method private synthetic lambda$wireControls$10(Landroid/view/View;)V
    .locals 0

    .line 463
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->toggleFullViewPlayback()V

    return-void
.end method

.method private synthetic lambda$wireControls$11(Landroid/view/View;)V
    .locals 0

    .line 464
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->toggleFullViewPlayback()V

    return-void
.end method

.method private synthetic lambda$wireControls$12(Landroid/view/View;)V
    .locals 0

    .line 470
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->submitPageInput()V

    return-void
.end method

.method private synthetic lambda$wireControls$13(Landroid/view/View;)V
    .locals 0

    .line 471
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->closePageInput()V

    return-void
.end method

.method private synthetic lambda$wireControls$14(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 472
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->submitPageInput()V

    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$wireControls$15(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/16 p1, 0x42

    if-ne p2, p1, :cond_0

    .line 474
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->submitPageInput()V

    return p2

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$wireControls$2(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 442
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    return-void
.end method

.method private synthetic lambda$wireControls$3(Landroid/view/View;)V
    .locals 0

    .line 443
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->returnFromFirstQrImage()V

    return-void
.end method

.method private synthetic lambda$wireControls$4(Landroid/view/View;)V
    .locals 2

    .line 447
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getTitle()Ljava/lang/String;

    move-result-object p1

    .line 448
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->save(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    .line 452
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    if-eqz p1, :cond_0

    .line 449
    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/otonoj1301/ytcar/R$string;->bookmark_saved:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showStatus(Ljava/lang/String;)V

    .line 450
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->refreshBookmarks()V

    const/4 p1, 0x1

    .line 451
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    return-void

    .line 452
    :cond_0
    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/otonoj1301/ytcar/R$string;->bookmark_limit:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showStatus(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$wireControls$5(Landroid/view/View;)V
    .locals 0

    .line 454
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->startVoiceSearch()V

    return-void
.end method

.method private synthetic lambda$wireControls$6()Z
    .locals 1

    .line 457
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voice:Lcom/otonoj1301/ytcar/voice/VoiceController;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->isListening()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voice:Lcom/otonoj1301/ytcar/voice/VoiceController;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->partialText()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$wireControls$7(Landroid/view/View;)V
    .locals 0

    .line 459
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->finishOrCancelVoiceSearch()V

    return-void
.end method

.method private synthetic lambda$wireControls$8(Landroid/view/View;)V
    .locals 0

    .line 461
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->back()Z

    return-void
.end method

.method private synthetic lambda$wireControls$9(Landroid/view/View;)V
    .locals 0

    .line 462
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->toggleFullView()V

    return-void
.end method

.method private newWebTab()Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;
    .locals 2

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "web"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->nextWebTabId:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->nextWebTabId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 267
    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-direct {v1, p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;)V

    .line 268
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabs:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method private openUrl(Ljava/lang/String;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V
    .locals 3

    .line 590
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v0, :cond_4

    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 591
    :cond_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideFirstQrImage()V

    .line 592
    invoke-direct {p0, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->selectTab(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    .line 593
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p1, p2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    .line 594
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p2, p2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->siteUrl:Ljava/lang/String;

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p1, p2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->siteUrl:Ljava/lang/String;

    .line 596
    :cond_1
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getUrl()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 597
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p2, p2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restore:Lcom/otonoj1301/ytcar/core/PositionRestore;

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/core/PositionRestore;->cancel()V

    .line 598
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object v0, p2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumePlaying:Ljava/lang/Boolean;

    .line 600
    :cond_2
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->exitFullscreen()V

    const/4 p2, 0x0

    .line 601
    invoke-direct {p0, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    .line 602
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->closePageInput()V

    .line 603
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateTabs()V

    .line 604
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object v0, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    .line 605
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object v0, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    .line 606
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object v0, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->failure:Ljava/lang/String;

    .line 607
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->loading:Z

    .line 608
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-static {}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->idle()Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object v2

    iput-object v2, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 609
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-boolean p2, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canPrevious:Z

    iput-boolean p2, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canNext:Z

    .line 610
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p2, p2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-direct {p0, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    .line 611
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz p2, :cond_3

    invoke-virtual {p2, p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->resetForNavigation(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V

    .line 612
    :cond_3
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->error:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 613
    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p2}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p2

    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isFacebook(Ljava/lang/String;)Z

    move-result v0

    xor-int/2addr v0, v1

    invoke-virtual {p2, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 614
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->loadUrl(Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private pauseWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V
    .locals 0

    .line 349
    iget-boolean p0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->webPaused:Z

    if-eqz p0, :cond_0

    return-void

    .line 350
    :cond_0
    iget-object p0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->onPause()V

    const/4 p0, 0x1

    .line 351
    iput-boolean p0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->webPaused:Z

    return-void
.end method

.method private static pausedSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)Lcom/otonoj1301/ytcar/media/PlayerSnapshot;
    .locals 11

    .line 1203
    new-instance v0, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v1

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->ended()Z

    move-result v3

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position()J

    move-result-wide v4

    .line 1204
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration()J

    move-result-wide v6

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->speed()F

    move-result v8

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable()Z

    move-result v10

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v10}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;-><init>(ZZZJJFLjava/lang/String;Z)V

    return-object v0
.end method

.method private performGesture(Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)V
    .locals 3

    .line 523
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences;->action(Landroid/content/Context;Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;)Ljava/lang/String;

    move-result-object v0

    .line 524
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->fingers()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    .line 525
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->direction()I

    move-result v1

    if-eq v1, v2, :cond_0

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/GesturePreferences$Gesture;->direction()I

    move-result p1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_4

    .line 526
    :cond_0
    const-string p1, "back"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "forward_or_next"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 527
    :cond_1
    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz v1, :cond_4

    .line 528
    :cond_2
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->canGoBack()Z

    move-result v1

    if-nez v1, :cond_3

    return-void

    :cond_3
    const/4 v1, 0x1

    .line 529
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    .line 530
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->gestureNavigationFullView:Z

    .line 531
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-boolean v1, v2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restoreFullView:Z

    .line 532
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideCustomView()V

    .line 533
    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact(Z)V

    .line 534
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 535
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->goBack()V

    return-void

    .line 539
    :cond_4
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->performGestureAction(Ljava/lang/String;)V

    return-void
.end method

.method private performGestureAction(Ljava/lang/String;)V
    .locals 6

    .line 543
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "play_pause"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v3, 0xd

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "full_view_exit"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v3, 0xc

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "video_previous"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v3, 0xb

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "bookmark_next"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v3, 0xa

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "voice_search"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v3, 0x9

    goto/16 :goto_0

    :sswitch_5
    const-string v0, "scroll_top"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v3, 0x8

    goto/16 :goto_0

    :sswitch_6
    const-string v0, "back"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v3, 0x7

    goto :goto_0

    :sswitch_7
    const-string v0, "forward_or_next"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_0

    :cond_7
    const/4 v3, 0x6

    goto :goto_0

    :sswitch_8
    const-string v0, "full_view_enter"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_0

    :cond_8
    const/4 v3, 0x5

    goto :goto_0

    :sswitch_9
    const-string v0, "reload"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_0

    :cond_9
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_a
    const-string v0, "full_view_toggle"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_0

    :cond_a
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_b
    const-string v0, "bookmark_previous"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_0

    :cond_b
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_c
    const-string v0, "video_next"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_0

    :cond_c
    move v3, v1

    goto :goto_0

    :sswitch_d
    const-string v0, "show_tabs"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_0

    :cond_d
    move v3, v2

    :goto_0
    const-string p1, "next"

    const-wide/16 v4, 0x0

    packed-switch v3, :pswitch_data_0

    goto :goto_1

    .line 544
    :pswitch_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->toggleGesturePlayback()V

    return-void

    .line 551
    :pswitch_1
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-nez p1, :cond_e

    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez p1, :cond_e

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz p1, :cond_12

    :cond_e
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->exitFullscreen()V

    return-void

    .line 545
    :pswitch_2
    const-string p1, "previous"

    invoke-virtual {p0, p1, v4, v5}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->command(Ljava/lang/String;J)V

    return-void

    .line 555
    :pswitch_3
    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openAdjacentBookmark(Z)V

    return-void

    .line 556
    :pswitch_4
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->startVoiceSearch()V

    return-void

    .line 564
    :pswitch_5
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-nez p1, :cond_f

    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez p1, :cond_f

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz p1, :cond_10

    :cond_f
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->exitFullscreen()V

    .line 565
    :cond_10
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p1, v2, v2}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->scrollTo(II)V

    .line 566
    const-string p1, "window.scrollTo(0,0); document.querySelectorAll(\'*\').forEach(function(e){if(e.scrollTop>0)e.scrollTop=0;});"

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->javascript(Ljava/lang/String;)V

    return-void

    .line 557
    :pswitch_6
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->back()Z

    return-void

    .line 559
    :pswitch_7
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->canGoForward()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->goForward()V

    return-void

    .line 560
    :cond_11
    invoke-virtual {p0, p1, v4, v5}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->command(Ljava/lang/String;J)V

    return-void

    .line 548
    :pswitch_8
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-nez p1, :cond_12

    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez p1, :cond_12

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-nez p1, :cond_12

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->toggleFullView()V

    :cond_12
    :goto_1
    return-void

    .line 562
    :pswitch_9
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->reloadPage()V

    return-void

    .line 553
    :pswitch_a
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->toggleFullView()V

    return-void

    .line 554
    :pswitch_b
    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openAdjacentBookmark(Z)V

    return-void

    .line 546
    :pswitch_c
    invoke-virtual {p0, p1, v4, v5}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->command(Ljava/lang/String;J)V

    return-void

    .line 570
    :pswitch_d
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-nez p1, :cond_13

    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez p1, :cond_13

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz p1, :cond_14

    :cond_13
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->exitFullscreen()V

    .line 571
    :cond_14
    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x71729880 -> :sswitch_d
        -0x60713bc9 -> :sswitch_c
        -0x58c73c20 -> :sswitch_b
        -0x40f1b382 -> :sswitch_a
        -0x37b57e67 -> :sswitch_9
        -0x34785792 -> :sswitch_8
        -0x170aefab -> :sswitch_7
        0x2e04e7 -> :sswitch_6
        0x3f8a8e3 -> :sswitch_5
        0xae32555 -> :sswitch_4
        0x160b705c -> :sswitch_3
        0x54e8b23b -> :sswitch_2
        0x59258cc8 -> :sswitch_1
        0x7298dd2b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private readAsset(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 418
    :try_start_0
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v1, 0x1000

    .line 419
    :try_start_2
    new-array v1, v1, [B

    .line 420
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 421
    :cond_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 422
    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p0, :cond_1

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :cond_1
    return-object v1

    :catchall_0
    move-exception v1

    .line 418
    :try_start_5
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p0, :cond_2

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    :try_start_8
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception p0

    .line 422
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing asset "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private receive(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 695
    const-string v3, "canPrevious"

    const-string v4, "canNext"

    iget-boolean v5, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v5, :cond_11

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x4000

    if-le v5, v6, :cond_0

    goto/16 :goto_1

    .line 697
    :cond_0
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 698
    iget-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    if-eqz v2, :cond_11

    iget-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    const-string v6, "pageId"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_1

    .line 699
    :cond_1
    const-string v2, "kind"

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v6
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const v7, 0x5fb57ca

    const-string v8, "text"

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eq v6, v7, :cond_f

    const v7, 0x68ac491

    if-eq v6, v7, :cond_3

    const v3, 0x38eb0007

    if-eq v6, v3, :cond_2

    goto/16 :goto_1

    :cond_2
    :try_start_1
    const-string v3, "message"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 745
    iget-object v2, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-ne v1, v2, :cond_11

    iget-boolean v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->active:Z

    if-eqz v1, :cond_11

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showStatus(Ljava/lang/String;)V

    return-void

    .line 699
    :cond_3
    const-string v6, "state"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 701
    invoke-static {v5}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->fromJson(Lorg/json/JSONObject;)Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object v2

    .line 702
    iget-object v6, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v6

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v7

    if-eq v6, v7, :cond_4

    move v10, v9

    .line 703
    :cond_4
    const-string v6, "muted"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->audioMuted:Z

    .line 704
    iput-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 705
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canNext:Z

    .line 706
    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canPrevious:Z

    .line 707
    const-string v6, "url"

    iget-object v7, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 708
    iget-object v7, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->acceptedUrl:Ljava/lang/String;

    invoke-static {v6, v7}, Lcom/otonoj1301/ytcar/core/NavigationRules;->sameOrigin(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    iput-object v6, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    iget-object v7, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v7}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v7

    iget-object v8, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v8}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v8

    invoke-static {v7, v8, v6}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->saveSyncUrl(Landroid/content/Context;ZLjava/lang/String;)V

    if-nez v8, :cond_5

    const-string v7, "window.YTCarPlayer && window.YTCarPlayer.setBackground(true)"

    invoke-direct {v0, v1, v7}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    .line 709
    :cond_5
    iget-object v6, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-ne v1, v6, :cond_d

    iget-boolean v6, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->active:Z

    if-nez v6, :cond_6

    goto/16 :goto_0

    .line 716
    :cond_6
    const-string v6, "videoId"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 717
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    iget-object v7, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->videoId:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    .line 718
    iget-object v7, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->videoId:Ljava/lang/String;

    if-eqz v7, :cond_7

    iget-object v7, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz v7, :cond_7

    .line 719
    invoke-direct {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideCustomView()V

    .line 720
    invoke-direct {v0, v9}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact(Z)V

    .line 722
    :cond_7
    iput-object v6, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->videoId:Ljava/lang/String;

    .line 724
    :cond_8
    const-string v6, "advertisement"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->advertisement:Z

    .line 725
    iget-object v11, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restore:Lcom/otonoj1301/ytcar/core/PositionRestore;

    iget-object v12, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position()J

    move-result-wide v13

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration()J

    move-result-wide v15

    .line 726
    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable()Z

    move-result v17

    iget-boolean v6, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->advertisement:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v19

    move/from16 v18, v6

    .line 725
    invoke-virtual/range {v11 .. v20}, Lcom/otonoj1301/ytcar/core/PositionRestore;->next(Ljava/lang/String;JJZZJ)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v11, v6, v8

    if-ltz v11, :cond_9

    .line 728
    const-string v11, "seek"

    invoke-direct {v0, v11, v6, v7}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->sendCommand(Ljava/lang/String;J)V

    .line 729
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v7, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumePlaying:Ljava/lang/Boolean;

    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    const-string v6, "pause"

    invoke-direct {v0, v6, v8, v9}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->sendCommand(Ljava/lang/String;J)V

    .line 731
    :cond_9
    invoke-direct {v0, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    .line 732
    iget-boolean v6, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->visible:Z

    if-nez v6, :cond_a

    .line 733
    iget-object v6, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v7

    invoke-virtual {v6, v7}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback(Z)V

    .line 734
    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v6

    if-nez v6, :cond_a

    invoke-direct/range {p0 .. p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pauseWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    .line 736
    :cond_a
    iget-object v6, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz v6, :cond_b

    .line 737
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v6, v0, v4, v3}, Lcom/otonoj1301/ytcar/media/PlaybackService;->reportNavigation(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;ZZ)V

    .line 738
    iget-object v3, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-virtual {v3, v0, v2}, Lcom/otonoj1301/ytcar/media/PlaybackService;->report(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    .line 739
    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-boolean v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->advertisement:Z

    if-nez v2, :cond_b

    .line 740
    iget-object v2, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    iget-object v3, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    const-string v4, "artwork"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v0, v3, v4}, Lcom/otonoj1301/ytcar/media/PlaybackService;->reportArtwork(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Ljava/lang/String;Ljava/lang/String;)V

    .line 742
    :cond_b
    invoke-direct {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->restorePlayback()V

    if-nez v10, :cond_c

    .line 743
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->lastSaved:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    cmp-long v1, v2, v4

    if-ltz v1, :cond_11

    :cond_c
    invoke-direct {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->saveView()V

    return-void

    .line 711
    :cond_d
    :goto_0
    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v3

    if-eqz v3, :cond_e

    const-string v3, "window.YTCarPlayer && window.YTCarPlayer.setBackground(true)"

    invoke-direct {v0, v1, v3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    .line 713
    :cond_e
    invoke-static {v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pausedSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object v0

    iput-object v0, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    return-void

    .line 699
    :cond_f
    const-string v3, "input"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 747
    iget-object v2, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-ne v1, v2, :cond_11

    iget-boolean v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->active:Z

    if-eqz v1, :cond_11

    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v1

    if-eqz v1, :cond_11

    iget-boolean v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->visible:Z

    if-eqz v1, :cond_11

    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v2, Lcom/otonoj1301/ytcar/R$id;->bookmark_panel:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_10

    goto :goto_1

    .line 748
    :cond_10
    iput-boolean v9, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->changingInput:Z

    .line 749
    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->webInput:Landroid/widget/EditText;

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 750
    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->webInput:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 751
    iput-boolean v10, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->changingInput:Z

    .line 752
    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v2, Lcom/otonoj1301/ytcar/R$id;->web_input_row:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v10}, Landroid/view/View;->setVisibility(I)V

    .line 753
    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->webInput:Landroid/widget/EditText;

    invoke-interface {v1, v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->startInput(Landroid/widget/EditText;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 756
    const-string v1, "YTCar"

    const-string v2, "Invalid player message"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_11
    :goto_1
    return-void
.end method

.method private receive(Ljava/lang/String;)V
    .locals 1

    .line 692
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-direct {p0, v0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->receive(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    return-void
.end method

.method private reloadPage()V
    .locals 4

    .line 874
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->saveView()V

    .line 875
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->advertisement:Z

    if-nez v0, :cond_0

    .line 876
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restore:Lcom/otonoj1301/ytcar/core/PositionRestore;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v2, v2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/otonoj1301/ytcar/core/PositionRestore;->arm(Ljava/lang/String;J)V

    .line 877
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumePlaying:Ljava/lang/Boolean;

    .line 878
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    iput-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeUrl:Ljava/lang/String;

    .line 879
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const-wide/16 v1, -0x1

    iput-wide v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAttempt:J

    .line 880
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-wide v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAudibleSince:J

    .line 882
    :cond_0
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->reload()V

    return-void
.end method

.method private restorePlayback()V
    .locals 11

    .line 886
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumePlaying:Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->advertisement:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 887
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 888
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 887
    iput-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumePlaying:Ljava/lang/Boolean;

    return-void

    .line 888
    :cond_1
    iget-object v0, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumePlaying:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 889
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 890
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v1

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v1, v0, :cond_3

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->audioMuted:Z

    if-nez v1, :cond_3

    :cond_2
    move v1, v5

    goto :goto_0

    :cond_3
    move v1, v6

    .line 891
    :goto_0
    iget-object v7, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-wide v7, v7, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAttempt:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-ltz v7, :cond_6

    if-eqz v1, :cond_6

    .line 892
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-wide v5, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAudibleSince:J

    cmp-long v1, v5, v9

    if-gez v1, :cond_4

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-wide v3, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAudibleSince:J

    .line 893
    :cond_4
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restore:Lcom/otonoj1301/ytcar/core/PositionRestore;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/PositionRestore;->pending()Z

    move-result v1

    if-nez v1, :cond_9

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-wide v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAudibleSince:J

    sub-long/2addr v3, v0

    const-wide/16 v0, 0x7d0

    cmp-long v0, v3, v0

    if-ltz v0, :cond_9

    .line 894
    :cond_5
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumePlaying:Ljava/lang/Boolean;

    return-void

    .line 897
    :cond_6
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const-wide/16 v7, -0x1

    iput-wide v7, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAudibleSince:J

    .line 898
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-wide v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAttempt:J

    cmp-long v1, v1, v9

    if-ltz v1, :cond_7

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-wide v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAttempt:J

    sub-long v1, v3, v1

    const-wide/16 v7, 0x5dc

    cmp-long v1, v1, v7

    if-gez v1, :cond_7

    goto :goto_2

    .line 899
    :cond_7
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-wide v3, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumeAttempt:J

    .line 900
    iput-boolean v5, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->restoringPlayback:Z

    .line 902
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz v0, :cond_8

    :try_start_0
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    goto :goto_1

    :cond_8
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 903
    :goto_1
    iput-boolean v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->restoringPlayback:Z

    return-void

    :catchall_0
    move-exception v0

    iput-boolean v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->restoringPlayback:Z

    throw v0

    :cond_9
    :goto_2
    return-void
.end method

.method private resumeWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V
    .locals 0

    .line 355
    iget-boolean p0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->webPaused:Z

    if-nez p0, :cond_0

    return-void

    .line 356
    :cond_0
    iget-object p0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->onResume()V

    const/4 p0, 0x0

    .line 357
    iput-boolean p0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->webPaused:Z

    return-void
.end method

.method private returnFromFirstQrImage()V
    .locals 3

    .line 1096
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrReturnTab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    .line 1097
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrReturnPageToken:Ljava/lang/String;

    .line 1098
    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrReturnFullView:Z

    .line 1099
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideFirstQrImage()V

    if-eqz v2, :cond_1

    .line 1100
    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-ne v2, v0, :cond_1

    if-eqz v1, :cond_1

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    .line 1101
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 1102
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    .line 1103
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-boolean v0, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restoreFullView:Z

    .line 1104
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method private sameSite(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)Z
    .locals 1

    .line 247
    iget-object v0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->siteUrl:Ljava/lang/String;

    invoke-direct {p0, v0, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->sameSite(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->sameSite(Ljava/lang/String;Ljava/lang/String;)Z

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

.method private sameSite(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    if-eqz p1, :cond_4

    if-nez p2, :cond_0

    goto :goto_0

    .line 240
    :cond_0
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isYoutube(Ljava/lang/String;)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    invoke-static {p2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isYoutube(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    .line 241
    :cond_1
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isVtvgo(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isVtvgo(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    .line 242
    :cond_2
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isTv360(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {p2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isTv360(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v0

    .line 243
    :cond_3
    invoke-static {p1, p2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->sameOrigin(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_4
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private saveView()V
    .locals 7

    .line 1234
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->switchingTabs:Z

    if-eqz v0, :cond_0

    goto :goto_2

    .line 1235
    :cond_0
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->active:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restore:Lcom/otonoj1301/ytcar/core/PositionRestore;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/core/PositionRestore;->pending()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->advertisement:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 1236
    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumePlaying:Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    goto :goto_2

    .line 1237
    :cond_2
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->viewState:Lcom/otonoj1301/ytcar/ui/ViewStateStore;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v2, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position()J

    move-result-wide v3

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v0, 0x1

    :goto_1
    move v5, v0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 1238
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v6

    .line 1237
    invoke-virtual/range {v1 .. v6}, Lcom/otonoj1301/ytcar/ui/ViewStateStore;->write(Ljava/lang/String;JZZ)V

    .line 1239
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->lastSaved:J

    :cond_5
    :goto_2
    return-void
.end method

.method private selectQuickLink(ILjava/lang/String;)V
    .locals 1

    .line 933
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 934
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    .line 936
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 935
    check-cast p1, Ljava/lang/String;

    .line 936
    invoke-static {p1, p2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->sameOrigin(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 935
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method private selectSite(Ljava/lang/String;)V
    .locals 2

    .line 404
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 405
    :cond_0
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->existingSiteTab(Ljava/lang/String;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v0

    if-nez v0, :cond_1

    .line 406
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->newWebTab()Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    return-void

    .line 407
    :cond_1
    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    if-nez v1, :cond_2

    invoke-direct {p0, p1, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    return-void

    .line 408
    :cond_2
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-ne v0, v1, :cond_3

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V

    return-void

    .line 410
    :cond_3
    iput-object p1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->siteUrl:Ljava/lang/String;

    .line 411
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->selectTab(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    return-void
.end method

.method private selectTab(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V
    .locals 4

    .line 361
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-ne v0, p1, :cond_0

    goto/16 :goto_3

    .line 362
    :cond_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->saveView()V

    .line 363
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    iput-boolean v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restoreFullView:Z

    .line 364
    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->switchingTabs:Z

    .line 365
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->suspendFullscreenForTabSwitch()V

    .line 366
    iput-boolean v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->switchingTabs:Z

    .line 367
    invoke-direct {p0, v3}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    .line 368
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->closePageInput()V

    .line 369
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v1

    iput-boolean v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->playOnReturn:Z

    .line 370
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const-string v1, "window.YTCarPlayer && window.YTCarPlayer.setBackground(true)"

    invoke-direct {p0, v0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    .line 371
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-static {v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pausedSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object v1

    iput-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 372
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v0, v3}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback(Z)V

    .line 373
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pauseWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    .line 374
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setVisibility(I)V

    .line 375
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    .line 376
    iget-object p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    .line 377
    invoke-virtual {p1, v2}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback(Z)V

    .line 378
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p1, v3}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setVisibility(I)V

    .line 379
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->resumeWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    .line 380
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->playOnReturn:Z

    .line 381
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-boolean v3, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->playOnReturn:Z

    .line 382
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-eqz p1, :cond_2

    .line 383
    const-string p1, "window.YTCarPlayer && (window.YTCarPlayer.setBackground(false),window.YTCarPlayer.command(\"play\",0))"

    goto :goto_1

    .line 385
    :cond_2
    const-string p1, "window.YTCarPlayer && window.YTCarPlayer.setBackground(false)"

    .line 382
    :goto_1
    invoke-direct {p0, v0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    .line 386
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->loading:Landroid/widget/ProgressBar;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->progress:I

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 387
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->loading:Landroid/widget/ProgressBar;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->loading:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_3

    move v0, v3

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 388
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->error:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->failure:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->error:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->failure:Ljava/lang/String;

    if-nez v0, :cond_4

    move v3, v1

    :cond_4
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 390
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateTabs()V

    .line 391
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    .line 392
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restoreFullView:Z

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    if-eqz p1, :cond_5

    .line 393
    iput-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    .line 394
    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact(Z)V

    .line 396
    :cond_5
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz p1, :cond_6

    .line 397
    invoke-virtual {p1, p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->resetForNavigation(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V

    .line 398
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canNext:Z

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canPrevious:Z

    invoke-virtual {p1, p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->reportNavigation(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;ZZ)V

    .line 399
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {p1, p0, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->report(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    :cond_6
    :goto_3
    return-void
.end method

.method private sendCommand(Ljava/lang/String;J)V
    .locals 2

    .line 687
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.YTCarPlayer && window.YTCarPlayer.command("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->javascript(Ljava/lang/String;)V

    return-void
.end method

.method private setPageInput(Ljava/lang/String;Z)V
    .locals 2

    .line 813
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.YTCarPlayer && window.YTCarPlayer.setInput("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->javascript(Ljava/lang/String;)V

    return-void
.end method

.method private showBookmarks(Z)V
    .locals 5

    if-eqz p1, :cond_0

    .line 969
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideFirstQrImage()V

    .line 970
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->bookmark_panel:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v2

    .line 971
    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 972
    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v4, Lcom/otonoj1301/ytcar/R$id;->bookmarks:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/view/View;->setSelected(Z)V

    .line 973
    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v4, Lcom/otonoj1301/ytcar/R$id;->bookmark_qr_image:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    const/4 v4, 0x0

    .line 974
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-nez p1, :cond_2

    return-void

    .line 976
    :cond_2
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->firstQrImage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 978
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 979
    :catch_0
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 981
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v4, Lcom/otonoj1301/ytcar/R$id;->bookmark_qr_empty:I

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 982
    invoke-virtual {v3}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    move v1, v2

    .line 981
    :goto_2
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 983
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->closePageInput()V

    .line 984
    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 985
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v0, Lcom/otonoj1301/ytcar/R$id;->bookmark_list:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/GridView;

    .line 986
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bookmarkEntries()Ljava/util/List;

    move-result-object v0

    .line 987
    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;

    invoke-direct {v1, p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$4;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/util/List;)V

    invoke-virtual {p1, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1005
    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda34;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/util/List;)V

    invoke-virtual {p1, v1}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private showFirstQrImage()Z
    .locals 3

    .line 1068
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->firstQrImage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1071
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrImage:Landroid/widget/ImageView;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1075
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 1076
    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrReturnTab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    .line 1077
    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrReturnPageToken:Ljava/lang/String;

    .line 1078
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrReturnFullView:Z

    if-nez v0, :cond_2

    .line 1079
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz v0, :cond_3

    :cond_2
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->exitFullscreen()V

    .line 1080
    :cond_3
    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    .line 1081
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->closePageInput()V

    .line 1082
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrImagePanel:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1083
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrImagePanel:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->bringToFront()V

    const/4 p0, 0x1

    return p0

    :catch_0
    return v1
.end method

.method private showFullViewPlayback(Z)V
    .locals 3

    .line 801
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideFullViewPlayback:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    .line 802
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlaybackHasState:Z

    .line 803
    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlaybackPlaying:Z

    .line 804
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlayback:Landroid/widget/ImageButton;

    if-eqz p1, :cond_0

    sget v1, Lcom/otonoj1301/ytcar/R$drawable;->ic_pause:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/otonoj1301/ytcar/R$drawable;->ic_play:I

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 805
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlayback:Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v1

    if-eqz p1, :cond_1

    sget v2, Lcom/otonoj1301/ytcar/R$string;->pause:I

    goto :goto_1

    :cond_1
    sget v2, Lcom/otonoj1301/ytcar/R$string;->play:I

    :goto_1
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 806
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlayback:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 807
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlayback:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->bringToFront()V

    if-eqz p1, :cond_2

    .line 809
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideFullViewPlayback:Ljava/lang/Runnable;

    const-wide/16 v0, 0x7d0

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method

.method private showStatus(Ljava/lang/String;)V
    .locals 6

    .line 818
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->visible:Z

    if-eqz v0, :cond_d

    if-eqz p1, :cond_d

    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_8

    .line 819
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideStatusMessage:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 820
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->statusMessage:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 821
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voice:Lcom/otonoj1301/ytcar/voice/VoiceController;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->isListening()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    if-eqz v0, :cond_2

    .line 822
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voice:Lcom/otonoj1301/ytcar/voice/VoiceController;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/voice/VoiceController;->partialText()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    const-string v2, ""

    .line 823
    :goto_1
    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceListeningLabel:Landroid/widget/TextView;

    const/16 v4, 0x8

    if-eqz v0, :cond_3

    move v5, v1

    goto :goto_2

    :cond_3
    move v5, v4

    :goto_2
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 824
    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceWaveform:Landroid/view/View;

    if-eqz v0, :cond_4

    move v5, v1

    goto :goto_3

    :cond_4
    move v5, v4

    :goto_3
    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 825
    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceAction:Landroid/widget/ImageButton;

    if-eqz v0, :cond_5

    move v5, v1

    goto :goto_4

    :cond_5
    move v5, v4

    :goto_4
    invoke-virtual {v3, v5}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 826
    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceActionHint:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    move v4, v1

    :cond_6
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v0, :cond_a

    .line 828
    invoke-static {v2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/String;)Z

    move-result v3

    .line 829
    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->statusMessage:Landroid/widget/TextView;

    if-nez v3, :cond_7

    goto :goto_5

    :cond_7
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v2}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v2

    sget v5, Lcom/otonoj1301/ytcar/R$string;->voice_prompt_title:I

    invoke-virtual {v2, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_5
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 830
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceActionHint:Landroid/widget/TextView;

    if-nez v3, :cond_8

    sget v4, Lcom/otonoj1301/ytcar/R$string;->voice_tap_search:I

    goto :goto_6

    :cond_8
    sget v4, Lcom/otonoj1301/ytcar/R$string;->voice_tap_stop:I

    :goto_6
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(I)V

    .line 831
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceAction:Landroid/widget/ImageButton;

    iget-object v4, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v4}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v4

    if-nez v3, :cond_9

    .line 832
    sget v3, Lcom/otonoj1301/ytcar/R$string;->voice_tap_search:I

    goto :goto_7

    :cond_9
    sget v3, Lcom/otonoj1301/ytcar/R$string;->voice_tap_stop:I

    .line 831
    :goto_7
    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 834
    :cond_a
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->statusPanel:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 835
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->statusPanel:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->bringToFront()V

    if-nez v0, :cond_b

    .line 836
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideStatusMessage:Ljava/lang/Runnable;

    const-wide/16 v4, 0xdac

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 837
    :cond_b
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->feedback:Landroid/widget/Toast;

    if-eqz v2, :cond_c

    invoke-virtual {v2}, Landroid/widget/Toast;->cancel()V

    :cond_c
    if-nez v0, :cond_d

    .line 839
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->feedback:Landroid/widget/Toast;

    .line 840
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_d
    :goto_8
    return-void
.end method

.method private startVoiceSearch()V
    .locals 1

    .line 760
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->visible:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 761
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    .line 762
    :cond_1
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voice:Lcom/otonoj1301/ytcar/voice/VoiceController;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->start()V

    :cond_2
    :goto_0
    return-void
.end method

.method private submitPageInput()V
    .locals 2

    .line 815
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->webInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->setPageInput(Ljava/lang/String;Z)V

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->closePageInput()V

    return-void
.end method

.method private suspendFullscreenForTabSwitch()V
    .locals 1

    const/4 v0, 0x0

    .line 1128
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->gestureNavigationFullView:Z

    .line 1129
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    .line 1130
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideCustomView()V

    .line 1131
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact(Z)V

    return-void
.end method

.method private syncFacebookViewport(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;I)V
    .locals 2

    .line 334
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v0, :cond_1

    if-lez p2, :cond_1

    iget-object v0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    .line 335
    invoke-static {v0}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isFacebook(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 336
    :cond_0
    iget-object v0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v1

    invoke-static {p2, v0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->cssViewportWidth(IFZ)I

    move-result p2

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.__YTCarViewportWidth="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ";window.__YTCarFacebookFit&&window.__YTCarFacebookFit()"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private syncFullViewPlayback(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;Z)V
    .locals 1

    .line 788
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    .line 794
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-boolean p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlaybackHasState:Z

    if-eqz p2, :cond_1

    iget-boolean p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlaybackPlaying:Z

    if-nez p2, :cond_2

    .line 795
    :cond_1
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result p2

    invoke-direct {p0, p2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showFullViewPlayback(Z)V

    :cond_2
    const/4 p2, 0x1

    .line 796
    iput-boolean p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlaybackHasState:Z

    .line 797
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result p1

    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlaybackPlaying:Z

    return-void

    .line 789
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideFullViewPlayback:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 790
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlayback:Landroid/widget/ImageButton;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setVisibility(I)V

    const/4 p1, 0x0

    .line 791
    iput-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlaybackHasState:Z

    return-void
.end method

.method private syncVideoQuality()V
    .locals 3

    .line 342
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 343
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.YTCarPlayer && window.YTCarPlayer.setQuality("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    .line 344
    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->videoQuality(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 345
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-direct {p0, v2, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private tabFor(Ljava/lang/String;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;
    .locals 1

    .line 273
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isYoutube(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 274
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabs:Ljava/util/Map;

    const-string v0, "youtube"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-nez p1, :cond_0

    .line 276
    new-instance p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-direct {p1, p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Ljava/lang/String;)V

    .line 277
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabs:Ljava/util/Map;

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object p1

    .line 281
    :cond_1
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->existingPageTab(Ljava/lang/String;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object p1

    if-eqz p1, :cond_2

    return-object p1

    .line 283
    :cond_2
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->newWebTab()Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object p0

    return-object p0
.end method

.method private tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V
    .locals 0

    .line 326
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez p0, :cond_0

    iget-object p0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    if-eqz p0, :cond_0

    iget-object p0, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method private toggleFullView()V
    .locals 5

    .line 907
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 909
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    .line 910
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 911
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    .line 912
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-boolean v0, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restoreFullView:Z

    .line 913
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    .line 914
    iget-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    .line 915
    iget v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewRequest:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewRequest:I

    .line 916
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    .line 918
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    new-instance v4, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda33;

    invoke-direct {v4, p0, v3, v1, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda33;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;ILcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    const-string p0, "window.YTCarPlayer && window.YTCarPlayer.setFullView(true)"

    invoke-virtual {v0, p0, v4}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_2
    :goto_0
    return-void

    .line 907
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->exitFullscreen()V

    return-void
.end method

.method private toggleFullViewPlayback()V
    .locals 2

    .line 781
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-nez v0, :cond_0

    goto :goto_0

    .line 782
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    .line 783
    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showFullViewPlayback(Z)V

    .line 784
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    :cond_2
    :goto_0
    return-void
.end method

.method private toggleGesturePlayback()V
    .locals 3

    .line 578
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-nez v0, :cond_0

    goto :goto_0

    .line 579
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    .line 580
    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-eqz v2, :cond_1

    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showFullViewPlayback(Z)V

    .line 581
    :cond_1
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    :cond_3
    :goto_0
    return-void
.end method

.method private updateSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V
    .locals 1

    .line 772
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iput-object p1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    const/4 v0, 0x0

    .line 773
    invoke-direct {p0, p1, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->syncFullViewPlayback(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;Z)V

    .line 774
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result p1

    const/16 v0, 0x80

    if-eqz p1, :cond_1

    .line 775
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->visible:Z

    .line 776
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    if-eqz p1, :cond_0

    .line 775
    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->window()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    return-void

    .line 776
    :cond_0
    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->window()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    return-void

    .line 777
    :cond_1
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->window()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method

.method private updateTabs()V
    .locals 3

    .line 926
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->youtube:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->key:Ljava/lang/String;

    const-string v2, "youtube"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 927
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    .line 928
    :goto_0
    sget v1, Lcom/otonoj1301/ytcar/R$id;->vtvgo:I

    invoke-direct {p0, v1, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->selectQuickLink(ILjava/lang/String;)V

    .line 929
    sget v1, Lcom/otonoj1301/ytcar/R$id;->tv360:I

    invoke-direct {p0, v1, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->selectQuickLink(ILjava/lang/String;)V

    return-void
.end method

.method private wireControls()V
    .locals 3

    .line 439
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->youtube:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda16;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 440
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->bookmarks:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda24;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 442
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->close_bookmarks:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda25;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 443
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->close_first_qr_image:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda26;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 444
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->save_bookmark:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 445
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 446
    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda27;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 454
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->microphone:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda28;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 455
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->configureGestureMappings()V

    .line 456
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    check-cast v0, Lcom/otonoj1301/ytcar/ui/PlayerLayout;

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda29;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    new-instance v2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda30;

    invoke-direct {v2, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda30;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1, v2}, Lcom/otonoj1301/ytcar/ui/PlayerLayout;->setEmptyVoiceTouchDismiss(Ljava/util/function/BooleanSupplier;Ljava/lang/Runnable;)V

    .line 459
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceAction:Landroid/widget/ImageButton;

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda31;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 460
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->refreshBookmarks()V

    .line 461
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->back:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda32;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 462
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->full_view:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda17;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 463
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->full_view_touch:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda18;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 464
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->fullViewPlayback:Landroid/widget/ImageButton;

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda19;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 465
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->webInput:Landroid/widget/EditText;

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$2;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$2;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 470
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->submit_input:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda20;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 471
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->close_input:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda21;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 472
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->webInput:Landroid/widget/EditText;

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda22;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 473
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->webInput:Landroid/widget/EditText;

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda23;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method


# virtual methods
.method public back()Z
    .locals 4

    .line 1157
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrImagePanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->returnFromFirstQrImage()V

    return v1

    .line 1158
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v2, Lcom/otonoj1301/ytcar/R$id;->bookmark_panel:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    return v1

    .line 1159
    :cond_1
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz v0, :cond_2

    goto :goto_0

    .line 1160
    :cond_2
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v3, Lcom/otonoj1301/ytcar/R$id;->web_input_row:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->closePageInput()V

    return v1

    .line 1161
    :cond_3
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->goBack()V

    return v1

    :cond_4
    return v2

    .line 1159
    :cond_5
    :goto_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->exitFullscreen()V

    return v1
.end method

.method public command(Ljava/lang/String;J)V
    .locals 9

    const-string v0, "voice_search"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->startVoiceSearch()V

    return-void

    .line 647
    :cond_0
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->restoringPlayback:Z

    if-nez v0, :cond_2

    .line 648
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->resumePlaying:Ljava/lang/Boolean;

    .line 649
    const-string v0, "play"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "seek"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "stop"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restore:Lcom/otonoj1301/ytcar/core/PositionRestore;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/core/PositionRestore;->cancel()V

    .line 651
    :cond_2
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback(Z)V

    .line 652
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->webPaused:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->resumeWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    .line 653
    :cond_3
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->key:Ljava/lang/String;

    const-string v1, "youtube"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "next"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "previous"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 655
    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    .line 656
    iget-object v4, v3, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->pageToken:Ljava/lang/String;

    .line 657
    iget-object v0, v3, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.YTCarPlayer && window.YTCarPlayer.prepareShortcut("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 658
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;

    move-object v2, p0

    move-object v5, p1

    move-wide v6, p2

    invoke-direct/range {v1 .. v7}, Lcom/otonoj1301/ytcar/ui/PlayerScreen$$ExternalSyntheticLambda14;-><init>(Lcom/otonoj1301/ytcar/ui/PlayerScreen;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;Ljava/lang/String;J)V

    .line 657
    invoke-virtual {v0, v8, v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    :cond_5
    move-object v2, p0

    move-object v5, p1

    move-wide v6, p2

    .line 665
    invoke-direct {v2, v5, v6, v7}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->sendCommand(Ljava/lang/String;J)V

    return-void
.end method

.method public deactivate()V
    .locals 2

    .line 1195
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const-string v1, "window.YTCarPlayer && window.YTCarPlayer.setBackground(true)"

    invoke-direct {p0, v0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    .line 1196
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback(Z)V

    .line 1198
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->active:Z

    .line 1199
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pausedSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    return-void
.end method

.method public destroy()V
    .locals 5

    .line 1208
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 1209
    :cond_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pause()V

    .line 1210
    const-string v0, "pause"

    const-wide/16 v1, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->sendCommand(Ljava/lang/String;J)V

    const/4 v0, 0x0

    .line 1211
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->active:Z

    .line 1212
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz v1, :cond_1

    invoke-virtual {v1, p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->detach(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V

    .line 1213
    :cond_1
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->exitFullscreen()V

    .line 1214
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voice:Lcom/otonoj1301/ytcar/voice/VoiceController;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/voice/VoiceController;->destroy()V

    .line 1217
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->playbackPreferences:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->playbackPreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const/4 v1, 0x1

    .line 1218
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    .line 1219
    iget-boolean v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bound:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v1}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->connection:Landroid/content/ServiceConnection;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bound:Z

    .line 1220
    :cond_2
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    .line 1221
    iget-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    const-string v3, "window.YTCarPlayer && window.YTCarPlayer.setBackground(true)"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1222
    iget-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->releasePlayback()V

    .line 1223
    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pauseWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    .line 1224
    iget-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->stopLoading()V

    .line 1225
    iget-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v2, v4}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 1226
    iget-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    new-instance v3, Landroid/webkit/WebViewClient;

    invoke-direct {v3}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {v2, v3}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 1227
    iget-object v2, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iget-object v3, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1228
    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->destroy()V

    goto :goto_0

    .line 1230
    :cond_3
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabs:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public handleLaunch(Landroid/content/Intent;)V
    .locals 2

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 619
    :cond_0
    const-string v0, "android.media.action.MEDIA_PLAY_FROM_SEARCH"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 620
    const-string v0, "query"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 621
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->youtubeSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    :goto_0
    const-string p1, "https://m.youtube.com/"

    :goto_1
    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pendingUrl:Ljava/lang/String;

    goto :goto_2

    .line 622
    :cond_3
    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 623
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ytcar"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string v1, "youtube"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 624
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    const-string v0, "q"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->youtubeSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pendingUrl:Ljava/lang/String;

    .line 626
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pendingUrl:Ljava/lang/String;

    if-eqz p1, :cond_5

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pendingUrl:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V

    :cond_5
    :goto_3
    return-void
.end method

.method public handleMediaKey(Landroid/view/KeyEvent;)Z
    .locals 5

    .line 1141
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->active:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz v0, :cond_7

    if-nez p1, :cond_0

    goto :goto_2

    .line 1142
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x13

    const/16 v2, 0x14

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_2

    const/16 v3, 0x3e

    if-ne v0, v3, :cond_1

    goto :goto_0

    .line 1153
    :cond_1
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->handleMediaKey(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 1145
    :cond_2
    :goto_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result p1

    if-nez p1, :cond_6

    const-wide/16 v3, 0x0

    if-ne v0, v2, :cond_3

    .line 1146
    const-string p1, "next"

    invoke-virtual {p0, p1, v3, v4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->command(Ljava/lang/String;J)V

    goto :goto_1

    :cond_3
    if-ne v0, v1, :cond_4

    .line 1147
    const-string p1, "previous"

    invoke-virtual {p0, p1, v3, v4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->command(Ljava/lang/String;J)V

    goto :goto_1

    .line 1148
    :cond_4
    iget-object p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object p1, p1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result p1

    .line 1149
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz p1, :cond_5

    .line 1148
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    goto :goto_1

    .line 1149
    :cond_5
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    :cond_6
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_7
    :goto_2
    const/4 p0, 0x0

    return p0
.end method

.method public handleVoice(Lcom/otonoj1301/ytcar/core/VoiceCommand;)V
    .locals 2

    .line 630
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$5;->$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type:[I

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->type()Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 642
    :pswitch_0
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->toggleFullView()V

    return-void

    .line 641
    :pswitch_1
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->back()Z

    return-void

    .line 640
    :pswitch_2
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->milliseconds()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seek(J)V

    return-void

    .line 639
    :pswitch_3
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->milliseconds()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seekRelative(J)V

    return-void

    .line 638
    :pswitch_4
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    return-void

    .line 637
    :pswitch_5
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    return-void

    .line 634
    :pswitch_6
    :try_start_0
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->text()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/otonoj1301/ytcar/core/NavigationRules;->address(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 632
    :pswitch_7
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommand;->text()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->youtubeSearch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&ytcar_voice=1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V

    return-void

    .line 631
    :pswitch_8
    const-string p1, "https://m.youtube.com/"

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V

    :catch_0
    :cond_0
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public isFullView()Z
    .locals 0

    .line 1138
    iget-boolean p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    return p0
.end method

.method public leaveFullView()V
    .locals 1

    .line 1135
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->enteringFullView:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->exitFullscreen()V

    return-void
.end method

.method public onSyncUrl(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v0, :cond_3

    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->active:Z

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v1, v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback(Z)V

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->resumeWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    const-string v1, "window.YTCarPlayer && window.YTCarPlayer.setBackground(false); window.__YTCarResetFs && window.__YTCarResetFs();"

    invoke-direct {p0, v0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->attach(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V

    :cond_1
    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->userFullView:Z

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    if-eqz v1, :cond_2

    iput-boolean v0, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->restoreFullView:Z

    :cond_2
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->compact(Z)V

    :cond_3
    return-void
.end method

.method openAdjacentBookmark(Z)V
    .locals 7

    .line 1023
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bookmarkEntries()Ljava/util/List;

    move-result-object v0

    .line 1024
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_7

    .line 1025
    :cond_0
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->firstQrImagePanel:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    if-eqz p1, :cond_c

    .line 1028
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->returnFromFirstQrImage()V

    return-void

    .line 1031
    :cond_1
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    .line 1033
    :goto_0
    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v2, v2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->siteUrl:Ljava/lang/String;

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    move v2, v4

    .line 1034
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_4

    .line 1035
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    invoke-virtual {v5}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v6, v6, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->siteUrl:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    move v2, v3

    :goto_2
    if-gez v2, :cond_6

    if-eqz v1, :cond_6

    move v5, v4

    .line 1042
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_6

    .line 1043
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    invoke-virtual {v6}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    move v2, v5

    goto :goto_4

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_6
    :goto_4
    if-gez v2, :cond_8

    if-eqz v1, :cond_8

    .line 1050
    :goto_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_8

    .line 1051
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    invoke-virtual {v5}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->sameSite(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    move v2, v4

    goto :goto_6

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_8
    :goto_6
    if-gez v2, :cond_9

    goto :goto_7

    :cond_9
    if-eqz p1, :cond_a

    const/4 v3, 0x1

    :cond_a
    add-int/2addr v2, v3

    if-gez v2, :cond_b

    if-nez p1, :cond_c

    .line 1060
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showFirstQrImage()Z

    return-void

    .line 1063
    :cond_b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lt v2, p1, :cond_d

    :cond_c
    :goto_7
    return-void

    .line 1064
    :cond_d
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->selectSite(Ljava/lang/String;)V

    return-void
.end method

.method public openUrl(Ljava/lang/String;)V
    .locals 1

    .line 585
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-nez v0, :cond_1

    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 586
    :cond_0
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabFor(Ljava/lang/String;)Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public pause()V
    .locals 3

    .line 1180
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voice:Lcom/otonoj1301/ytcar/voice/VoiceController;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/voice/VoiceController;->cancel()V

    .line 1181
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideStatusMessage:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1182
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->statusPanel:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1183
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->voiceAction:Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 1184
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->feedback:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 1185
    :cond_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->saveView()V

    const/4 v0, 0x0

    .line 1186
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->visible:Z

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->customView:Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->hideCustomView()V

    .line 1187
    :cond_1
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const-string v2, "window.YTCarPlayer && window.YTCarPlayer.setHostVisible(false)"

    invoke-direct {p0, v1, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    .line 1188
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v1, v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback(Z)V

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->pauseWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    .line 1191
    :cond_2
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {p0}, Lcom/otonoj1301/ytcar/ui/UiHost;->window()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x80

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method

.method public refreshBookmarks()V
    .locals 6

    .line 940
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 941
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bookmarks:Lcom/otonoj1301/ytcar/ui/BookmarkStore;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v0

    .line 942
    sget v1, Lcom/otonoj1301/ytcar/R$id;->vtvgo:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-lez v2, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    goto :goto_0

    :cond_1
    move-object v2, v4

    :goto_0
    invoke-direct {p0, v1, v2}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bindQuickLink(ILcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    .line 943
    sget v1, Lcom/otonoj1301/ytcar/R$id;->tv360:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v5, 0x1

    if-le v2, v5, :cond_2

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    :cond_2
    invoke-direct {p0, v1, v4}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->bindQuickLink(ILcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    .line 944
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->bookmarks:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 945
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 946
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    sget v1, Lcom/otonoj1301/ytcar/R$id;->bookmark_panel:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 947
    invoke-direct {p0, v5}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->showBookmarks(Z)V

    .line 948
    :cond_3
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateTabs()V

    return-void
.end method

.method public resume()V
    .locals 4

    .line 1166
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->destroyed:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1167
    :cond_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->refreshBookmarks()V

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->context()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->currentPageUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->checkSyncUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->openUrl(Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x1

    .line 1168
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->visible:Z

    .line 1169
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->active:Z

    .line 1170
    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v1, v0}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->keepPlayback(Z)V

    .line 1171
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->resumeWeb(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;)V

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->web:Lcom/otonoj1301/ytcar/ui/PlaybackWebView;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->requestLayout()V

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->invalidate()V

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/PlaybackWebView;->postInvalidateOnAnimation()V

    .line 1172
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const-string v1, "window.YTCarPlayer && window.YTCarPlayer.setBackground(false)"

    invoke-direct {p0, v0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    .line 1173
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    const-string v1, "window.YTCarPlayer && window.YTCarPlayer.setHostVisible(true)"

    invoke-direct {p0, v0, v1}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tabJavascript(Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;Ljava/lang/String;)V

    .line 1174
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->host:Lcom/otonoj1301/ytcar/ui/UiHost;

    invoke-interface {v0}, Lcom/otonoj1301/ytcar/ui/UiHost;->isCar()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->attach(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V

    .line 1175
    :cond_2
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v0, v0, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->updateSnapshot(Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    .line 1176
    iget-object v0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->service:Lcom/otonoj1301/ytcar/media/PlaybackService;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-object v1, v1, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    iget-object v2, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v2, v2, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canNext:Z

    iget-object v3, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->tab:Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;

    iget-boolean v3, v3, Lcom/otonoj1301/ytcar/ui/PlayerScreen$BrowserTab;->canPrevious:Z

    invoke-virtual {v0, p0, v1, v2, v3}, Lcom/otonoj1301/ytcar/media/PlaybackService;->refreshSession(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Lcom/otonoj1301/ytcar/media/PlayerSnapshot;ZZ)V

    :cond_3
    :goto_0
    return-void
.end method

.method public view()Landroid/view/View;
    .locals 0

    .line 415
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/PlayerScreen;->root:Landroid/view/View;

    return-object p0
.end method
