.class public final Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private a:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;->a:J

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;)Z
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->getTurnImage()[B

    move-result-object v1

    const/4 v2, 0x1

    const-string v3, "NavigationStateManager"

    if-eqz v1, :cond_4

    invoke-virtual {p2}, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->supportsImages()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "Dropping turn event since it contains an image but the HU does not support images."

    :goto_0
    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_1
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-virtual {p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->getTurnImage()[B

    move-result-object v1

    invoke-virtual {p1}, Lcom/google/android/apps/auto/sdk/nav/state/TurnEvent;->getTurnImage()[B

    move-result-object p1

    array-length p1, p1

    invoke-static {v1, v0, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_2

    const-string p0, "Dropping turn event since image cannot be decoded"

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->getImageWidth()I

    move-result v4

    if-ne v1, v4, :cond_3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-virtual {p2}, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->getImageHeight()I

    move-result v1

    if-eq p1, v1, :cond_4

    :cond_3
    const-string p0, "Dropping turn event since it contains an image with dimensions that do not match the head unit\'s configuration"

    goto :goto_0

    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;->a:J

    sub-long v6, v4, v6

    invoke-virtual {p2}, Lcom/google/android/apps/auto/sdk/nav/state/CarInstrumentClusterConfig;->getMinMessageIntervalMs()I

    move-result p1

    int-to-long p1, p1

    cmp-long p1, v6, p1

    if-gez p1, :cond_5

    const-string p0, "Rate limiting turn event message"

    goto :goto_0

    :cond_5
    iput-wide v4, p0, Lcom/google/android/apps/auto/sdk/nav/NavigationStateManager$a;->a:J

    return v2
.end method
