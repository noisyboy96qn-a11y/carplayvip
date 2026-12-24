.class public final Lcom/otonoj1301/ytcar/ui/BookmarkStore;
.super Ljava/lang/Object;
.source "BookmarkStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;
    }
.end annotation


# static fields
.field private static final DEFAULTS_INITIALIZED:Ljava/lang/String; = "defaults_initialized"

.field public static final DEFAULT_TV360:Ljava/lang/String; = "https://tv360.vn/tv/vtv1-hd?ch=2"

.field public static final DEFAULT_VTVGO:Ljava/lang/String; = "https://www.vtvgo.vn/channel/1"

.field private static final FACEBOOK_INITIALIZED:Ljava/lang/String; = "facebook_reels_initialized"

.field private static final INSTAGRAM_INITIALIZED:Ljava/lang/String; = "instagram_initialized"

.field private static final STREAMING_SITES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;",
            ">;"
        }
    .end annotation
.end field

.field private static final STREAMING_SITES_INITIALIZED:Ljava/lang/String; = "streaming_sites_initialized"


# instance fields
.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 21
    new-instance v0, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v1, "FPT Play"

    const-string v2, "https://fptplay.vn/"

    invoke-direct {v0, v1, v2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v2, "VieON"

    const-string v3, "https://vieon.vn/"

    invoke-direct {v1, v2, v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v3, "iQIYI"

    const-string v4, "https://www.iq.com/?lang=vi_vn"

    invoke-direct {v2, v3, v4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v4, "WeTV"

    const-string v5, "https://wetv.vip/vi"

    invoke-direct {v3, v4, v5}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v5, "Instagram Reels"

    const-string v6, "https://www.instagram.com/reels/"

    invoke-direct {v4, v5, v6}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v6, "Facebook Reels"

    const-string v7, "https://www.facebook.com/reel/"

    invoke-direct {v5, v6, v7}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v0 .. v5}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->STREAMING_SITES:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 8

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const-string v0, "bookmarks"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    .line 31
    const-string v0, "defaults_initialized"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_1

    .line 32
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->restoreDefaults()V

    goto :goto_0

    .line 33
    :cond_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 35
    :cond_1
    :goto_0
    const-string v0, "streaming_sites_initialized"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_2

    .line 36
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v2

    .line 37
    invoke-static {v2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->appendStreamingSites(Ljava/util/List;)V

    .line 38
    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->write(Ljava/util/List;)V

    .line 39
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 41
    :cond_2
    const-string v0, "instagram_initialized"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const/16 v4, 0x64

    if-nez v2, :cond_4

    .line 42
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v2

    .line 43
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v5, v4, :cond_3

    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda2;

    invoke-direct {v6}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->noneMatch(Ljava/util/function/Predicate;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 45
    new-instance v5, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v6, "Instagram Reels"

    const-string v7, "https://www.instagram.com/reels/"

    invoke-direct {v5, v6, v7}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 46
    invoke-direct {p0, v2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->write(Ljava/util/List;)V

    .line 48
    :cond_3
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 50
    :cond_4
    const-string v0, "facebook_reels_initialized"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_6

    .line 51
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v1

    .line 52
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v4, :cond_5

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v4, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda3;

    invoke-direct {v4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->noneMatch(Ljava/util/function/Predicate;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 54
    new-instance v2, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v4, "Facebook Reels"

    const-string v5, "https://www.facebook.com/reel/"

    invoke-direct {v2, v4, v5}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->write(Ljava/util/List;)V

    .line 57
    :cond_5
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6
    return-void
.end method

.method private static appendStreamingSites(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;",
            ">;)V"
        }
    .end annotation

    .line 136
    sget-object v0, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->STREAMING_SITES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    .line 137
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x64

    if-lt v2, v3, :cond_1

    goto :goto_1

    .line 138
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda5;

    invoke-direct {v3, v1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda5;-><init>(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->noneMatch(Ljava/util/function/Predicate;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 139
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic lambda$appendStreamingSites$0(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)Z
    .locals 0

    .line 138
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$hasDefaultBookmarks$0(Ljava/util/List;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)Z
    .locals 1

    .line 151
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda6;-><init>(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$hasDefaultBookmarks$1(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)Z
    .locals 0

    .line 151
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$move$0(Ljava/lang/String;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)Z
    .locals 0

    .line 112
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$0(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)Z
    .locals 1

    .line 44
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p0

    const-string v0, "https://www.instagram.com/reels/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$1(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)Z
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p0

    const-string v0, "https://www.facebook.com/reel/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$remove$0(Ljava/lang/String;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)Z
    .locals 0

    .line 88
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$restoreDefaults$0(Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)Z
    .locals 2

    .line 123
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://www.vtvgo.vn/channel/1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p0

    const-string v0, "https://tv360.vn/tv/vtv1-hd?ch=2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method static synthetic lambda$save$0(Ljava/lang/String;Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;)Z
    .locals 0

    .line 78
    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private write(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;",
            ">;)V"
        }
    .end annotation

    .line 155
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 157
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "title"

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->title()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "url"

    invoke-virtual {v1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 159
    :cond_0
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "entries"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :catch_0
    move-exception p0

    .line 158
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method public hasDefaultBookmarks()Z
    .locals 8

    .line 145
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    .line 146
    invoke-virtual {v4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v6

    const-string v7, "https://www.vtvgo.vn/channel/1"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    move v2, v5

    .line 147
    :cond_1
    invoke-virtual {v4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v4

    const-string v6, "https://tv360.vn/tv/vtv1-hd?ch=2"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v3, v5

    goto :goto_0

    .line 149
    :cond_2
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object p0

    if-eqz v2, :cond_3

    if-eqz v3, :cond_3

    .line 150
    sget-object v0, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->STREAMING_SITES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda4;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v5

    :cond_3
    return v1
.end method

.method public move(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    if-eqz p2, :cond_5

    .line 108
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 109
    :cond_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v1

    .line 111
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    invoke-virtual {v4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move-object v3, v4

    goto :goto_0

    :cond_2
    if-eqz v3, :cond_5

    .line 112
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v2, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda10;

    invoke-direct {v2, p2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda10;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v2}, Ljava/util/stream/Stream;->noneMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    .line 113
    :cond_3
    invoke-interface {v1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 115
    :goto_1
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    invoke-virtual {p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    add-int/2addr v0, p3

    .line 116
    invoke-interface {v1, v0, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 117
    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->write(Ljava/util/List;)V

    const/4 p0, 0x1

    return p0

    :cond_5
    :goto_2
    return v0
.end method

.method public read()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;",
            ">;"
        }
    .end annotation

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 64
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "entries"

    const-string v3, "[]"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 65
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p0, v2, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x64

    if-ge v2, v3, :cond_2

    .line 66
    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 68
    :cond_0
    const-string v3, "url"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 69
    invoke-static {v3}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v5, "title"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2, v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :catch_0
    :cond_2
    return-object v0
.end method

.method public remove(Ljava/lang/String;)V
    .locals 2

    .line 87
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v0

    .line 88
    new-instance v1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda8;

    invoke-direct {v1, p1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 89
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->write(Ljava/util/List;)V

    return-void
.end method

.method public restoreDefaults()V
    .locals 5

    .line 122
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v0

    .line 123
    new-instance v1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda9;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 124
    new-instance v1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v2, "TV360 \u2014 VTV1 HD"

    const-string v3, "https://tv360.vn/tv/vtv1-hd?ch=2"

    invoke-direct {v1, v2, v3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 125
    new-instance v1, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const-string v3, "VTVgo \u2014 VTV1"

    const-string v4, "https://www.vtvgo.vn/channel/1"

    invoke-direct {v1, v3, v4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 126
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0x64

    if-le v1, v3, :cond_0

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0, v2, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v1

    .line 127
    :cond_0
    invoke-static {v0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->appendStreamingSites(Ljava/util/List;)V

    .line 128
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->write(Ljava/util/List;)V

    .line 129
    iget-object p0, p0, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "defaults_initialized"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "streaming_sites_initialized"

    .line 130
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "instagram_initialized"

    .line 131
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "facebook_reels_initialized"

    .line 132
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public save(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p2, :cond_4

    .line 76
    invoke-static {p2}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 77
    :cond_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v1

    .line 78
    new-instance v2, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda7;

    invoke-direct {v2, p2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$$ExternalSyntheticLambda7;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 79
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x64

    if-lt v2, v3, :cond_1

    return v0

    :cond_1
    if-eqz p1, :cond_3

    .line 80
    invoke-static {p1}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    :goto_0
    move-object p1, p2

    .line 81
    :goto_1
    new-instance v2, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const/16 v3, 0x12c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1, p2}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 82
    invoke-direct {p0, v1}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->write(Ljava/util/List;)V

    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_2
    return v0
.end method

.method public update(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 93
    invoke-static {p3}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 94
    :cond_0
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->read()Ljava/util/List;

    move-result-object v0

    const/4 v2, -0x1

    move v3, v1

    .line 96
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 97
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    invoke-virtual {v4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v2, v3

    goto :goto_1

    .line 98
    :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    invoke-virtual {v4}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;->url()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v1

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-gez v2, :cond_4

    return v1

    :cond_4
    if-eqz p2, :cond_6

    .line 101
    invoke-static {p2}, Lcom/otonoj1301/ytcar/core/VoiceCommand$$ExternalSyntheticRecord0;->m(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_6
    :goto_2
    move-object p1, p3

    .line 102
    :goto_3
    new-instance p2, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;

    const/16 v3, 0x12c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p3}, Lcom/otonoj1301/ytcar/ui/BookmarkStore$Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 103
    invoke-direct {p0, v0}, Lcom/otonoj1301/ytcar/ui/BookmarkStore;->write(Ljava/util/List;)V

    const/4 p0, 0x1

    return p0
.end method
