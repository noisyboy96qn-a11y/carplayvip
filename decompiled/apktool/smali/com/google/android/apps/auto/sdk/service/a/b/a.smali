.class public final Lcom/google/android/apps/auto/sdk/service/a/b/a;
.super Landroid/support/car/navigation/CarNavigationStatusManager;


# instance fields
.field private final a:Lcom/google/android/gms/car/CarNavigationStatusManager;

.field private b:Lcom/google/android/apps/auto/sdk/service/a/b/b;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/car/CarNavigationStatusManager;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    invoke-direct {p0}, Landroid/support/car/navigation/CarNavigationStatusManager;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/b/a;->a:Lcom/google/android/gms/car/CarNavigationStatusManager;

    new-instance v0, Lcom/google/android/apps/auto/sdk/service/a/b/b;

    invoke-direct {v0, p0}, Lcom/google/android/apps/auto/sdk/service/a/b/b;-><init>(Lcom/google/android/apps/auto/sdk/service/a/b/a;)V

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/b/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b/b;

    :try_start_0
    invoke-interface {p1, v0}, Lcom/google/android/gms/car/CarNavigationStatusManager;->registerListener(Lcom/google/android/gms/car/CarNavigationStatusManager$CarNavigationStatusListener;)V
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method


# virtual methods
.method public final addListener(Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/b/a;->b:Lcom/google/android/apps/auto/sdk/service/a/b/b;

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->a:Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->b:Landroid/support/car/navigation/CarNavigationInstrumentCluster;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->a:Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->c:Lcom/google/android/apps/auto/sdk/service/a/b/a;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/b/b;->b:Landroid/support/car/navigation/CarNavigationInstrumentCluster;

    invoke-interface {p1, v0, p0}, Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;->onInstrumentClusterStarted(Landroid/support/car/navigation/CarNavigationStatusManager;Landroid/support/car/navigation/CarNavigationInstrumentCluster;)V

    :cond_0
    return-void
.end method

.method public final onCarDisconnected()V
    .locals 0

    return-void
.end method

.method public final removeListener()V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/b/a;->a:Lcom/google/android/gms/car/CarNavigationStatusManager;

    invoke-interface {p0}, Lcom/google/android/gms/car/CarNavigationStatusManager;->unregisterListener()V

    return-void
.end method

.method public final sendEvent(ILandroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "use deprecated sendNavigationTurn*Event methods"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final sendNavigationStatus(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/b/a;->a:Lcom/google/android/gms/car/CarNavigationStatusManager;

    invoke-interface {p0, p1}, Lcom/google/android/gms/car/CarNavigationStatusManager;->sendNavigationStatus(I)Z
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public final sendNavigationTurnDistanceEvent(IIII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p4, v0, :cond_1

    const/4 v0, 0x2

    if-eq p4, v0, :cond_1

    const/4 v0, 0x4

    if-eq p4, v0, :cond_1

    const/4 v0, 0x6

    if-eq p4, v0, :cond_1

    const/4 v0, 0x7

    if-ne p4, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "The units provided are not supported."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    :try_start_0
    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/b/a;->a:Lcom/google/android/gms/car/CarNavigationStatusManager;

    invoke-interface {p0, p1, p2, p3, v0}, Lcom/google/android/gms/car/CarNavigationStatusManager;->sendNavigationTurnDistanceEvent(IIII)Z
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public final sendNavigationTurnEvent(ILjava/lang/CharSequence;III)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    move-object v2, p2

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v3, p3

    move v4, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/apps/auto/sdk/service/a/b/a;->sendNavigationTurnEvent(ILjava/lang/CharSequence;IILandroid/graphics/Bitmap;I)V

    return-void
.end method

.method public final sendNavigationTurnEvent(ILjava/lang/CharSequence;IILandroid/graphics/Bitmap;I)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p5, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p5

    move-object v6, p5

    goto :goto_0

    :cond_0
    move-object v6, v0

    :goto_0
    if-nez p2, :cond_1

    :goto_1
    move-object v3, v0

    goto :goto_2

    :cond_1
    :try_start_0
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :goto_2
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/a/b/a;->a:Lcom/google/android/gms/car/CarNavigationStatusManager;

    move v2, p1

    move v4, p3

    move v5, p4

    move v7, p6

    invoke-interface/range {v1 .. v7}, Lcom/google/android/gms/car/CarNavigationStatusManager;->sendNavigationTurnEvent(ILjava/lang/String;II[BI)Z
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p0, v0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method
