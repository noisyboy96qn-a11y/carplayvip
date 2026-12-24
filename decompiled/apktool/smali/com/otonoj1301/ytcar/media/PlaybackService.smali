.class public final Lcom/otonoj1301/ytcar/media/PlaybackService;
.super Landroidx/media/MediaBrowserServiceCompat;
.source "PlaybackService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;,
        Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;
    }
.end annotation


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "playback"

.field public static final CONNECT:Ljava/lang/String; = "com.ltdat.ytcar.CONNECT_PLAYER"

.field private static final NOTIFICATION_ID:I = 0xa

.field private static final PROMOTE:Ljava/lang/String; = "com.ltdat.ytcar.PROMOTE"


# instance fields
.field private artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

.field private artworkLoader:Lcom/otonoj1301/ytcar/media/ArtworkLoader;

.field private artworkRetryAfter:J

.field private artworkSource:Ljava/lang/String;

.field private final binder:Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;

.field private canNext:Z

.field private canPrevious:Z

.field private endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

.field private explicitlyStopped:Z

.field private foreground:Z

.field private metadataArtwork:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

.field private metadataDuration:J

.field private metadataTitle:Ljava/lang/String;

.field private session:Landroid/support/v4/media/session/MediaSessionCompat;

.field private snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;


# direct methods
.method public static synthetic $r8$lambda$0dO2fGrkvc5UTlhjOktGFRlZO6o(Lcom/otonoj1301/ytcar/media/PlaybackService;Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Ljava/lang/String;Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/otonoj1301/ytcar/media/PlaybackService;->lambda$reportArtwork$0(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Ljava/lang/String;Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleMediaButtonIntent(Lcom/otonoj1301/ytcar/media/PlaybackService;Landroid/content/Intent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->handleMediaButtonIntent(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mskip(Lcom/otonoj1301/ytcar/media/PlaybackService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->skip(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 37
    invoke-direct {p0}, Landroidx/media/MediaBrowserServiceCompat;-><init>()V

    .line 50
    new-instance v0, Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;-><init>(Lcom/otonoj1301/ytcar/media/PlaybackService;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->binder:Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;

    .line 53
    invoke-static {}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->idle()Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object v0

    iput-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    const-wide/16 v0, -0x1

    .line 61
    iput-wide v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->metadataDuration:J

    return-void
.end method

.method private action(Ljava/lang/String;I)Landroid/app/PendingIntent;
    .locals 2

    .line 358
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0xc000000

    invoke-static {p0, p2, p1, v0}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private activateSession()V
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->isActive()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    :cond_0
    return-void
.end method

.method private ensureForeground()Z
    .locals 3

    .line 333
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->foreground:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 335
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/otonoj1301/ytcar/media/PlaybackService;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "com.ltdat.ytcar.PROMOTE"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V

    .line 336
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->notification()Landroid/app/Notification;

    move-result-object v0

    const/16 v2, 0xa

    invoke-virtual {p0, v2, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->startForeground(ILandroid/app/Notification;)V

    .line 337
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->foreground:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private handleMediaButtonIntent(Landroid/content/Intent;)Z
    .locals 2

    if-eqz p1, :cond_1

    .line 265
    const-string v0, "android.intent.action.MEDIA_BUTTON"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 266
    :cond_0
    const-string v0, "android.intent.extra.KEY_EVENT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/view/KeyEvent;

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->handleMediaKey(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$reportArtwork$0(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Ljava/lang/String;Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;)V
    .locals 2

    .line 197
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-ne v0, p1, :cond_2

    iget-object p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkSource:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 198
    :cond_0
    iput-object p3, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    if-nez p3, :cond_1

    .line 199
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    const-wide/16 v0, 0x3a98

    add-long/2addr p1, v0

    goto :goto_0

    :cond_1
    const-wide p1, 0x7fffffffffffffffL

    :goto_0
    iput-wide p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkRetryAfter:J

    .line 200
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->publishMetadata()V

    .line 201
    iget-boolean p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->foreground:Z

    if-eqz p1, :cond_2

    const-class p1, Landroid/app/NotificationManager;

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    const/16 p2, 0xa

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->notification()Landroid/app/Notification;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private leaveForeground()V
    .locals 1

    .line 343
    iget-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->foreground:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 344
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->foreground:Z

    const/4 v0, 0x1

    .line 345
    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->stopForeground(I)V

    .line 346
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->stopSelf()V

    return-void
.end method

.method private needsUi(Ljava/lang/String;)V
    .locals 2

    .line 275
    const-string v0, "player"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pending_url"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 276
    sget p1, Lcom/otonoj1301/ytcar/R$string;->phone_required:I

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->publishState(Ljava/lang/String;)V

    .line 277
    const-class p1, Landroid/app/NotificationManager;

    invoke-virtual {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    const-string v1, "playback"

    invoke-direct {v0, p0, v1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sget v1, Lcom/otonoj1301/ytcar/R$drawable;->ic_play:I

    .line 278
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v1, "YTCar"

    .line 279
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    sget v1, Lcom/otonoj1301/ytcar/R$string;->phone_required:I

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 280
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->openApp()Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const/16 v0, 0xa

    .line 277
    invoke-virtual {p1, v0, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method private notification()Landroid/app/Notification;
    .locals 7

    .line 363
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    const-string v1, "playback"

    invoke-direct {v0, p0, v1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sget v1, Lcom/otonoj1301/ytcar/R$drawable;->ic_play:I

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 364
    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->icon()Landroid/graphics/Bitmap;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 365
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v1, "YTCar \u00b7 YouTube / Web"

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 366
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->openApp()Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    iget-object v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    sget v2, Lcom/otonoj1301/ytcar/R$drawable;->ic_rewind:I

    sget v3, Lcom/otonoj1301/ytcar/R$string;->rewind:I

    .line 367
    invoke-virtual {p0, v3}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "rewind"

    invoke-direct {p0, v4, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->action(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 368
    iget-object v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v2

    if-eqz v2, :cond_1

    sget v2, Lcom/otonoj1301/ytcar/R$drawable;->ic_pause:I

    goto :goto_1

    :cond_1
    sget v2, Lcom/otonoj1301/ytcar/R$drawable;->ic_play:I

    .line 369
    :goto_1
    iget-object v3, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v3

    if-eqz v3, :cond_2

    sget v3, Lcom/otonoj1301/ytcar/R$string;->pause:I

    goto :goto_2

    :cond_2
    sget v3, Lcom/otonoj1301/ytcar/R$string;->play:I

    :goto_2
    invoke-virtual {p0, v3}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v4}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v4, "pause"

    goto :goto_3

    :cond_3
    const-string v4, "play"

    :goto_3
    const/4 v5, 0x2

    invoke-direct {p0, v4, v5}, Lcom/otonoj1301/ytcar/media/PlaybackService;->action(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 368
    invoke-virtual {v0, v2, v3, v4}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    sget v2, Lcom/otonoj1301/ytcar/R$drawable;->ic_fast_forward:I

    sget v3, Lcom/otonoj1301/ytcar/R$string;->fast_forward:I

    .line 370
    invoke-virtual {p0, v3}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "forward"

    const/4 v6, 0x3

    invoke-direct {p0, v4, v6}, Lcom/otonoj1301/ytcar/media/PlaybackService;->action(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    new-instance v2, Landroidx/media/app/NotificationCompat$MediaStyle;

    invoke-direct {v2}, Landroidx/media/app/NotificationCompat$MediaStyle;-><init>()V

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 372
    invoke-virtual {p0}, Landroid/support/v4/media/session/MediaSessionCompat;->getSessionToken()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroidx/media/app/NotificationCompat$MediaStyle;->setMediaSession(Landroid/support/v4/media/session/MediaSessionCompat$Token;)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object p0

    const/4 v2, 0x0

    filled-new-array {v2, v1, v5}, [I

    move-result-object v1

    invoke-virtual {p0, v1}, Landroidx/media/app/NotificationCompat$MediaStyle;->setShowActionsInCompactView([I)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object p0

    .line 371
    invoke-virtual {v0, p0}, Landroidx/core/app/NotificationCompat$Builder;->setStyle(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 372
    invoke-virtual {p0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method private openApp()Landroid/app/PendingIntent;
    .locals 3

    .line 353
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/otonoj1301/ytcar/OpenPlayerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0xc000000

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private publishMetadata()V
    .locals 4

    .line 310
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->metadataTitle:Ljava/lang/String;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->metadataDuration:J

    iget-object v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->metadataArtwork:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    if-ne v0, v1, :cond_0

    return-void

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->metadataTitle:Ljava/lang/String;

    .line 313
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->metadataDuration:J

    .line 314
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    iput-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->metadataArtwork:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    .line 315
    new-instance v0, Landroid/support/v4/media/MediaMetadataCompat$Builder;

    invoke-direct {v0}, Landroid/support/v4/media/MediaMetadataCompat$Builder;-><init>()V

    const-string v1, "android.media.metadata.MEDIA_ID"

    const-string v2, "youtube"

    .line 316
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 317
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.media.metadata.TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v0

    const-string v1, "android.media.metadata.ARTIST"

    const-string v2, "YouTube Car"

    .line 318
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 319
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration()J

    move-result-wide v1

    const-string v3, "android.media.metadata.DURATION"

    invoke-virtual {v0, v3, v1, v2}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putLong(Ljava/lang/String;J)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v0

    .line 320
    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    if-eqz v1, :cond_1

    .line 321
    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->uri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 322
    const-string v2, "android.media.metadata.DISPLAY_ICON_URI"

    invoke-virtual {v0, v2, v1}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v2

    const-string v3, "android.media.metadata.ART_URI"

    .line 323
    invoke-virtual {v2, v3, v1}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v2

    const-string v3, "android.media.metadata.ALBUM_ART_URI"

    .line 324
    invoke-virtual {v2, v3, v1}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    .line 326
    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->icon()Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v3, "android.media.metadata.ART"

    invoke-virtual {v1, v3, v2}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    .line 327
    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;->icon()Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v3, "android.media.metadata.ALBUM_ART"

    invoke-virtual {v1, v3, v2}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    .line 329
    :cond_1
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->build()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->setMetadata(Landroid/support/v4/media/MediaMetadataCompat;)V

    return-void
.end method

.method private publishState(Ljava/lang/String;)V
    .locals 10

    .line 289
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x2f4f

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x2e07

    .line 291
    :goto_0
    iget-object v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->canNext:Z

    if-eqz v2, :cond_1

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    .line 292
    :cond_1
    iget-object v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->canPrevious:Z

    if-eqz v2, :cond_2

    const-wide/16 v2, 0x10

    or-long/2addr v0, v2

    :cond_2
    if-eqz p1, :cond_3

    const/4 v2, 0x7

    :goto_1
    move v4, v2

    goto :goto_3

    .line 294
    :cond_3
    iget-object v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->ended()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_6

    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->explicitlyStopped:Z

    if-eqz v2, :cond_4

    goto :goto_2

    .line 295
    :cond_4
    iget-object v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v2

    if-eqz v2, :cond_5

    const/4 v2, 0x3

    goto :goto_1

    .line 296
    :cond_5
    iget-object v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, 0x2

    goto :goto_1

    :cond_6
    :goto_2
    move v4, v3

    .line 297
    :goto_3
    new-instance v2, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    invoke-direct {v2}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;-><init>()V

    invoke-virtual {v2, v0, v1}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setActions(J)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    move-result-object v3

    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 298
    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position()J

    move-result-wide v5

    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->speed()F

    move-result v0

    goto :goto_4

    :cond_7
    const/4 v0, 0x0

    :goto_4
    move v7, v0

    .line 299
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 298
    invoke-virtual/range {v3 .. v9}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setState(IJFJ)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    move-result-object v0

    if-eqz p1, :cond_8

    .line 300
    invoke-virtual {v0, p1}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setErrorMessage(Ljava/lang/CharSequence;)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    .line 301
    :cond_8
    iget-object p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->build()Landroid/support/v4/media/session/PlaybackStateCompat;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->setPlaybackState(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    .line 302
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->publishMetadata()V

    .line 306
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->activateSession()V

    return-void
.end method

.method private reset()V
    .locals 3

    .line 140
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkLoader:Lcom/otonoj1301/ytcar/media/ArtworkLoader;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->cancel()V

    const/4 v0, 0x0

    .line 141
    iput-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkSource:Ljava/lang/String;

    .line 142
    iput-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    const-wide/16 v1, 0x0

    .line 143
    iput-wide v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkRetryAfter:J

    .line 144
    invoke-static {}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->idle()Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-result-object v1

    iput-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    const/4 v1, 0x0

    .line 145
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->canPrevious:Z

    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->canNext:Z

    .line 146
    iput-boolean v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->explicitlyStopped:Z

    .line 147
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->leaveForeground()V

    .line 148
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->cancel(I)V

    .line 149
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->publishState(Ljava/lang/String;)V

    return-void
.end method

.method private skip(Ljava/lang/String;)V
    .locals 2

    .line 228
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->activateSession()V

    .line 229
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    const-wide/16 v0, 0x0

    invoke-interface {p0, p1, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->command(Ljava/lang/String;J)V

    :cond_0
    return-void
.end method


# virtual methods
.method public attach(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V
    .locals 4

    .line 112
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    iput-object p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eqz v0, :cond_1

    .line 115
    invoke-interface {v0}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->deactivate()V

    .line 116
    :cond_1
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->reset()V

    .line 117
    const-string p1, "player"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "pending_url"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 119
    invoke-virtual {p0, p1, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 120
    invoke-static {v1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    invoke-interface {p0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->openUrl(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public detach(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 126
    iput-object p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    .line 127
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->reset()V

    return-void
.end method

.method public dispatchCustomMediaAction(Ljava/lang/String;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "none"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    const-string v0, "play_pause"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    return-void

    :cond_3
    const-string v0, "play"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    return-void

    :cond_4
    const-string v0, "pause"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    return-void

    :cond_5
    const-string v0, "stop"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->stop()V

    return-void

    :cond_6
    const-string v0, "next"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->skip(Ljava/lang/String;)V

    return-void

    :cond_7
    const-string v0, "previous"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->skip(Ljava/lang/String;)V

    return-void

    :cond_8
    const-string v0, "rewind"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-wide/16 v0, -0x2710

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seekRelative(J)V

    return-void

    :cond_9
    const-string v0, "fast_forward"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-wide/16 v0, 0x2710

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seekRelative(J)V

    return-void

    :cond_a
    const-string v0, "voice_search"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eqz v1, :cond_b

    const-wide/16 v2, 0x0

    invoke-interface {v1, v0, v2, v3}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->command(Ljava/lang/String;J)V

    :cond_b
    return-void
.end method

.method public handleMediaKey(Landroid/view/KeyEvent;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_9

    .line 239
    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 240
    :cond_0
    invoke-static {p0, p1}, Lcom/otonoj1301/ytcar/mod/MediaButtonHelper;->handleMediaKey(Lcom/otonoj1301/ytcar/media/PlaybackService;Landroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    const/16 v2, 0x7f

    const/16 v3, 0x7e

    const/16 v4, 0x4f

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_2

    if-eq v1, v2, :cond_2

    packed-switch v1, :pswitch_data_0

    return v0

    .line 247
    :cond_2
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v5, 0x1

    if-nez v0, :cond_8

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    if-eq v1, v4, :cond_6

    if-eq v1, v3, :cond_5

    if-eq v1, v2, :cond_4

    packed-switch v1, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    const-wide/16 v0, 0x2710

    .line 255
    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seekRelative(J)V

    goto :goto_0

    :pswitch_2
    const-wide/16 v0, -0x2710

    .line 256
    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seekRelative(J)V

    goto :goto_0

    .line 254
    :pswitch_3
    const-string p1, "previous"

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->skip(Ljava/lang/String;)V

    goto :goto_0

    .line 253
    :pswitch_4
    const-string p1, "next"

    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->skip(Ljava/lang/String;)V

    goto :goto_0

    .line 252
    :pswitch_5
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->stop()V

    goto :goto_0

    .line 251
    :cond_4
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    goto :goto_0

    .line 250
    :cond_5
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    goto :goto_0

    .line 249
    :cond_6
    :pswitch_6
    iget-object p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    goto :goto_0

    :cond_7
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    :cond_8
    :goto_0
    return v5

    :cond_9
    :goto_1
    return v0

    :pswitch_data_0
    .packed-switch 0x55
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x55
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2

    .line 108
    const-string v0, "com.ltdat.ytcar.CONNECT_PLAYER"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->binder:Lcom/otonoj1301/ytcar/media/PlaybackService$PlayerBinder;

    return-object p0

    :cond_0
    invoke-super {p0, p1}, Landroidx/media/MediaBrowserServiceCompat;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public onCreate()V
    .locals 5

    .line 66
    invoke-super {p0}, Landroidx/media/MediaBrowserServiceCompat;->onCreate()V

    .line 67
    new-instance v0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;

    invoke-direct {v0, p0}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkLoader:Lcom/otonoj1301/ytcar/media/ArtworkLoader;

    .line 68
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 69
    new-instance v1, Landroid/app/NotificationChannel;

    sget v2, Lcom/otonoj1301/ytcar/R$string;->media_channel:I

    .line 70
    invoke-virtual {p0, v2}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    const-string v4, "playback"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 69
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 71
    new-instance v0, Landroid/support/v4/media/session/MediaSessionCompat;

    const-string v1, "YTCar"

    invoke-direct {v0, p0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x3

    .line 72
    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setFlags(I)V

    .line 73
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/otonoj1301/ytcar/OpenPlayerActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0xc000000

    const/16 v3, 0x64

    invoke-static {p0, v3, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setSessionActivity(Landroid/app/PendingIntent;)V

    .line 75
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    new-instance v1, Lcom/otonoj1301/ytcar/media/PlaybackService$1;

    invoke-direct {v1, p0}, Lcom/otonoj1301/ytcar/media/PlaybackService$1;-><init>(Lcom/otonoj1301/ytcar/media/PlaybackService;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setCallback(Landroid/support/v4/media/session/MediaSessionCompat$Callback;)V

    .line 99
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->getSessionToken()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->setSessionToken(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    .line 103
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->activateSession()V

    const/4 v0, 0x0

    .line 104
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->publishState(Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 415
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkLoader:Lcom/otonoj1301/ytcar/media/ArtworkLoader;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->close()V

    .line 416
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    const/4 v1, 0x0

    .line 417
    iput-object v1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eqz v0, :cond_0

    .line 418
    invoke-interface {v0}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->deactivate()V

    .line 419
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->release()V

    .line 420
    invoke-super {p0}, Landroidx/media/MediaBrowserServiceCompat;->onDestroy()V

    return-void
.end method

.method public onGetRoot(Ljava/lang/String;ILandroid/os/Bundle;)Landroidx/media/MediaBrowserServiceCompat$BrowserRoot;
    .locals 0

    .line 401
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 402
    const-string p1, "android.media.browse.SEARCH_SUPPORTED"

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 403
    new-instance p1, Landroidx/media/MediaBrowserServiceCompat$BrowserRoot;

    const-string p2, "ytcar"

    invoke-direct {p1, p2, p0}, Landroidx/media/MediaBrowserServiceCompat$BrowserRoot;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    return-object p1
.end method

.method public onLoadChildren(Ljava/lang/String;Landroidx/media/MediaBrowserServiceCompat$Result;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroidx/media/MediaBrowserServiceCompat$Result<",
            "Ljava/util/List<",
            "Landroid/support/v4/media/MediaBrowserCompat$MediaItem;",
            ">;>;)V"
        }
    .end annotation

    .line 407
    const-string v0, "ytcar"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {p2, p0}, Landroidx/media/MediaBrowserServiceCompat$Result;->sendResult(Ljava/lang/Object;)V

    return-void

    .line 408
    :cond_0
    new-instance p1, Landroid/support/v4/media/MediaDescriptionCompat$Builder;

    invoke-direct {p1}, Landroid/support/v4/media/MediaDescriptionCompat$Builder;-><init>()V

    const-string v0, "youtube"

    invoke-virtual {p1, v0}, Landroid/support/v4/media/MediaDescriptionCompat$Builder;->setMediaId(Ljava/lang/String;)Landroid/support/v4/media/MediaDescriptionCompat$Builder;

    move-result-object p1

    const-string v0, "YouTube"

    .line 409
    invoke-virtual {p1, v0}, Landroid/support/v4/media/MediaDescriptionCompat$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v4/media/MediaDescriptionCompat$Builder;

    move-result-object p1

    const-string v0, "M\u1edf YouTube trong YTCar"

    invoke-virtual {p1, v0}, Landroid/support/v4/media/MediaDescriptionCompat$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/support/v4/media/MediaDescriptionCompat$Builder;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "android.resource://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 410
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Lcom/otonoj1301/ytcar/R$drawable;->youtube_car_logo:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/support/v4/media/MediaDescriptionCompat$Builder;->setIconUri(Landroid/net/Uri;)Landroid/support/v4/media/MediaDescriptionCompat$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/support/v4/media/MediaDescriptionCompat$Builder;->build()Landroid/support/v4/media/MediaDescriptionCompat;

    move-result-object p0

    .line 411
    new-instance p1, Landroid/support/v4/media/MediaBrowserCompat$MediaItem;

    const/4 v0, 0x2

    invoke-direct {p1, p0, v0}, Landroid/support/v4/media/MediaBrowserCompat$MediaItem;-><init>(Landroid/support/v4/media/MediaDescriptionCompat;I)V

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroidx/media/MediaBrowserServiceCompat$Result;->sendResult(Ljava/lang/Object;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    if-eqz p1, :cond_7

    .line 377
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 378
    const-string p3, "android.intent.action.MEDIA_BUTTON"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v0, 0x1

    const/16 v1, 0xa

    if-eqz p3, :cond_0

    .line 379
    iget-boolean v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->foreground:Z

    if-nez v2, :cond_0

    .line 382
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->notification()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/otonoj1301/ytcar/media/PlaybackService;->startForeground(ILandroid/app/Notification;)V

    .line 383
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->foreground:Z

    .line 385
    :cond_0
    const-string v2, "com.ltdat.ytcar.PROMOTE"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 387
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->notification()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->startForeground(ILandroid/app/Notification;)V

    .line 388
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->foreground:Z

    .line 389
    iget-object p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->leaveForeground()V

    goto :goto_0

    .line 390
    :cond_1
    const-string v0, "play"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->play()V

    goto :goto_0

    .line 391
    :cond_2
    const-string v0, "pause"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->pause()V

    goto :goto_0

    .line 392
    :cond_3
    const-string v0, "rewind"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-wide/16 p1, -0x2710

    invoke-virtual {p0, p1, p2}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seekRelative(J)V

    goto :goto_0

    .line 393
    :cond_4
    const-string v0, "forward"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    const-wide/16 p1, 0x2710

    invoke-virtual {p0, p1, p2}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seekRelative(J)V

    goto :goto_0

    .line 394
    :cond_5
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->handleMediaButtonIntent(Landroid/content/Intent;)Z

    move-result p2

    if-nez p2, :cond_6

    iget-object p2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-static {p2, p1}, Landroidx/media/session/MediaButtonReceiver;->handleIntent(Landroid/support/v4/media/session/MediaSessionCompat;Landroid/content/Intent;)Landroid/view/KeyEvent;

    :cond_6
    :goto_0
    if-eqz p3, :cond_7

    .line 395
    iget-object p1, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result p1

    if-nez p1, :cond_7

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->leaveForeground()V

    :cond_7
    const/4 p0, 0x2

    return p0
.end method

.method public open(Ljava/lang/String;)V
    .locals 1

    .line 270
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 271
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->openUrl(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->needsUi(Ljava/lang/String;)V

    return-void
.end method

.method public pause()V
    .locals 3

    .line 206
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eqz p0, :cond_0

    const-string v0, "pause"

    const-wide/16 v1, 0x0

    invoke-interface {p0, v0, v1, v2}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->command(Ljava/lang/String;J)V

    :cond_0
    return-void
.end method

.method public play()V
    .locals 3

    .line 178
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->activateSession()V

    const/4 v0, 0x0

    .line 179
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->explicitlyStopped:Z

    .line 180
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    const-string v1, "https://m.youtube.com/"

    if-nez v0, :cond_0

    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->needsUi(Ljava/lang/String;)V

    return-void

    .line 181
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->open(Ljava/lang/String;)V

    return-void

    .line 182
    :cond_1
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    const-string v0, "play"

    const-wide/16 v1, 0x0

    invoke-interface {p0, v0, v1, v2}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->command(Ljava/lang/String;J)V

    return-void
.end method

.method public refreshSession(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Lcom/otonoj1301/ytcar/media/PlayerSnapshot;ZZ)V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eq v0, p1, :cond_0

    return-void

    .line 135
    :cond_0
    invoke-virtual {p0, p1, p3, p4}, Lcom/otonoj1301/ytcar/media/PlaybackService;->reportNavigation(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;ZZ)V

    .line 136
    invoke-virtual {p0, p1, p2}, Lcom/otonoj1301/ytcar/media/PlaybackService;->report(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V

    return-void
.end method

.method public report(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Lcom/otonoj1301/ytcar/media/PlayerSnapshot;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 153
    iget-object v2, v0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eq v2, v1, :cond_0

    goto/16 :goto_2

    .line 154
    :cond_0
    iget-object v2, v0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    move-object/from16 v3, p2

    .line 155
    iput-object v3, v0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 156
    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v4

    const/16 v5, 0xa

    const-class v6, Landroid/app/NotificationManager;

    if-eqz v4, :cond_1

    const/4 v2, 0x0

    .line 157
    iput-boolean v2, v0, Lcom/otonoj1301/ytcar/media/PlaybackService;->explicitlyStopped:Z

    .line 158
    invoke-direct {v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->ensureForeground()Z

    move-result v2

    if-nez v2, :cond_4

    .line 159
    const-string v2, "pause"

    const-wide/16 v4, 0x0

    invoke-interface {v1, v2, v4, v5}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->command(Ljava/lang/String;J)V

    .line 160
    new-instance v6, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v7

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position()J

    move-result-wide v10

    .line 161
    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration()J

    move-result-wide v12

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->speed()F

    move-result v14

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->title()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable()Z

    move-result v16

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v16}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;-><init>(ZZZJJFLjava/lang/String;Z)V

    iput-object v6, v0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    .line 162
    invoke-direct {v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->leaveForeground()V

    .line 163
    const-string v1, "Kh\u00f4ng th\u1ec3 ph\u00e1t \u00e2m thanh l\u00fac n\u00e0y. H\u00e3y th\u1eed l\u1ea1i."

    invoke-direct {v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->publishState(Ljava/lang/String;)V

    return-void

    .line 167
    :cond_1
    invoke-direct {v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->leaveForeground()V

    .line 168
    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->ended()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v3}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->available()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v1, v0, Lcom/otonoj1301/ytcar/media/PlaybackService;->explicitlyStopped:Z

    if-eqz v1, :cond_2

    goto :goto_0

    .line 170
    :cond_2
    invoke-virtual {v2}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->playing()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 171
    invoke-virtual {v0, v6}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    invoke-direct {v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->notification()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_1

    .line 169
    :cond_3
    :goto_0
    invoke-virtual {v0, v6}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    invoke-virtual {v1, v5}, Landroid/app/NotificationManager;->cancel(I)V

    :cond_4
    :goto_1
    const/4 v1, 0x0

    .line 173
    invoke-direct {v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->publishState(Ljava/lang/String;)V

    .line 174
    iget-boolean v1, v0, Lcom/otonoj1301/ytcar/media/PlaybackService;->foreground:Z

    if-eqz v1, :cond_5

    invoke-virtual {v0, v6}, Lcom/otonoj1301/ytcar/media/PlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    invoke-direct {v0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->notification()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {v1, v5, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public reportArtwork(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 186
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eq v0, p1, :cond_0

    goto :goto_0

    .line 187
    :cond_0
    invoke-static {p2, p3}, Lcom/otonoj1301/ytcar/core/ArtworkSource;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 188
    iget-object p3, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkSource:Ljava/lang/String;

    invoke-static {p2, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    if-nez p3, :cond_2

    .line 189
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkRetryAfter:J

    cmp-long p3, v0, v2

    if-gez p3, :cond_1

    goto :goto_0

    .line 190
    :cond_1
    iput-object p2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkSource:Ljava/lang/String;

    const/4 p3, 0x0

    .line 191
    iput-object p3, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkImage:Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    .line 192
    iget-object p3, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkLoader:Lcom/otonoj1301/ytcar/media/ArtworkLoader;

    invoke-virtual {p3}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->cancel()V

    .line 193
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->publishMetadata()V

    if-nez p2, :cond_3

    :cond_2
    :goto_0
    return-void

    :cond_3
    const-wide v0, 0x7fffffffffffffffL

    .line 195
    iput-wide v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkRetryAfter:J

    .line 196
    iget-object p3, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->artworkLoader:Lcom/otonoj1301/ytcar/media/ArtworkLoader;

    new-instance v0, Lcom/otonoj1301/ytcar/media/PlaybackService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/otonoj1301/ytcar/media/PlaybackService$$ExternalSyntheticLambda0;-><init>(Lcom/otonoj1301/ytcar/media/PlaybackService;Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;Ljava/lang/String;)V

    invoke-virtual {p3, p2, v0}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->load(Ljava/lang/String;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public reportNavigation(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;ZZ)V
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-ne v0, p1, :cond_0

    iput-boolean p2, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->canNext:Z

    iput-boolean p3, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->canPrevious:Z

    :cond_0
    return-void
.end method

.method public resetForNavigation(Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;)V
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-ne v0, p1, :cond_0

    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->reset()V

    :cond_0
    return-void
.end method

.method public seek(J)V
    .locals 3

    .line 217
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->seekable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 218
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->duration()J

    move-result-wide v1

    invoke-static {p1, p2, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-string p2, "seek"

    invoke-interface {v0, p2, p0, p1}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->command(Ljava/lang/String;J)V

    :cond_0
    return-void
.end method

.method public seekRelative(J)V
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->snapshot:Lcom/otonoj1301/ytcar/media/PlayerSnapshot;

    invoke-virtual {v0}, Lcom/otonoj1301/ytcar/media/PlayerSnapshot;->position()J

    move-result-wide v0

    add-long/2addr v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/otonoj1301/ytcar/media/PlaybackService;->seek(J)V

    return-void
.end method

.method public stop()V
    .locals 4

    .line 210
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->endpoint:Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;

    if-eqz v0, :cond_0

    const-string v1, "stop"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/otonoj1301/ytcar/media/PlaybackService$Endpoint;->command(Ljava/lang/String;J)V

    .line 211
    :cond_0
    invoke-direct {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->reset()V

    const/4 v0, 0x1

    .line 212
    iput-boolean v0, p0, Lcom/otonoj1301/ytcar/media/PlaybackService;->explicitlyStopped:Z

    .line 213
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/PlaybackService;->stopSelf()V

    return-void
.end method
