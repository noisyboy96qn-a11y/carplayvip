.class public final Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;
.super Ljava/lang/Object;
.source "PlaybackPreferences.java"


# static fields
.field public static final DEFAULT_VIDEO_QUALITY:Ljava/lang/String; = "hd720"

.field public static final FILE:Ljava/lang/String; = "playback_settings"

.field public static final FIRST_QR_IMAGE:Ljava/lang/String; = "first_qr_image"

.field private static final VIDEO_QUALITIES:[Ljava/lang/String;

.field public static final VIDEO_QUALITY:Ljava/lang/String; = "video_quality"


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 11
    const-string v5, "hd1440"

    const-string v6, "hd2160"

    const-string v0, "auto"

    const-string v1, "medium"

    const-string v2, "large"

    const-string v3, "hd720"

    const-string v4, "hd1080"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->VIDEO_QUALITIES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static firstQrImage(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 30
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "first_qr_image"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_1

    .line 54
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->VIDEO_QUALITIES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 55
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 56
    :cond_1
    const-string p0, "hd720"

    return-object p0
.end method

.method public static setFirstQrImage(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 34
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 35
    const-string v0, "first_qr_image"

    if-eqz p1, :cond_1

    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 36
    :cond_0
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 35
    :cond_1
    :goto_0
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 37
    :goto_1
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setVideoQuality(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 26
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "video_quality"

    invoke-static {p1}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static store(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 18
    const-string v0, "playback_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static videoQuality(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 22
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "video_quality"

    const-string v1, "hd720"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static videoQualityAt(I)Ljava/lang/String;
    .locals 2

    if-ltz p0, :cond_0

    .line 48
    sget-object v0, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->VIDEO_QUALITIES:[Ljava/lang/String;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    .line 49
    aget-object p0, v0, p0

    return-object p0

    :cond_0
    const-string p0, "hd720"

    return-object p0
.end method

.method public static videoQualityIndex(Landroid/content/Context;)I
    .locals 3

    .line 41
    invoke-static {p0}, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->videoQuality(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 42
    :goto_0
    sget-object v1, Lcom/otonoj1301/ytcar/ui/PlaybackPreferences;->VIDEO_QUALITIES:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 43
    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x3

    return p0
.end method
