.class public Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;
.super Landroid/support/car/navigation/CarNavigationStatusManager;


# instance fields
.field private final mManager:Landroid/car/navigation/CarNavigationStatusManager;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Landroid/support/car/navigation/CarNavigationStatusManager;-><init>()V

    check-cast p1, Landroid/car/navigation/CarNavigationStatusManager;

    iput-object p1, p0, Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;->mManager:Landroid/car/navigation/CarNavigationStatusManager;

    return-void
.end method

.method private static convert(Landroid/car/navigation/CarNavigationInstrumentCluster;)Landroid/support/car/navigation/CarNavigationInstrumentCluster;
    .locals 7

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Landroid/support/car/navigation/CarNavigationInstrumentCluster;

    invoke-virtual {p0}, Landroid/car/navigation/CarNavigationInstrumentCluster;->getMinIntervalMillis()I

    move-result v1

    invoke-virtual {p0}, Landroid/car/navigation/CarNavigationInstrumentCluster;->getType()I

    move-result v2

    invoke-virtual {p0}, Landroid/car/navigation/CarNavigationInstrumentCluster;->getImageWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/car/navigation/CarNavigationInstrumentCluster;->getImageHeight()I

    move-result v4

    invoke-virtual {p0}, Landroid/car/navigation/CarNavigationInstrumentCluster;->getImageColorDepthBits()I

    move-result v5

    invoke-virtual {p0}, Landroid/car/navigation/CarNavigationInstrumentCluster;->getExtra()Landroid/os/Bundle;

    move-result-object v6

    invoke-direct/range {v0 .. v6}, Landroid/support/car/navigation/CarNavigationInstrumentCluster;-><init>(IIIIILandroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public addListener(Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;->mManager:Landroid/car/navigation/CarNavigationStatusManager;

    invoke-virtual {v0}, Landroid/car/navigation/CarNavigationStatusManager;->getInstrumentClusterInfo()Landroid/car/navigation/CarNavigationInstrumentCluster;

    move-result-object v0

    invoke-static {v0}, Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;->convert(Landroid/car/navigation/CarNavigationInstrumentCluster;)Landroid/support/car/navigation/CarNavigationInstrumentCluster;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Landroid/support/car/navigation/CarNavigationStatusManager$CarNavigationCallback;->onInstrumentClusterStarted(Landroid/support/car/navigation/CarNavigationStatusManager;Landroid/support/car/navigation/CarNavigationInstrumentCluster;)V
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public onCarDisconnected()V
    .locals 0

    return-void
.end method

.method public removeListener()V
    .locals 0

    return-void
.end method

.method public sendEvent(ILandroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;->mManager:Landroid/car/navigation/CarNavigationStatusManager;

    invoke-virtual {p0, p1, p2}, Landroid/car/navigation/CarNavigationStatusManager;->sendEvent(ILandroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public sendNavigationStatus(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;->mManager:Landroid/car/navigation/CarNavigationStatusManager;

    invoke-virtual {p0, p1}, Landroid/car/navigation/CarNavigationStatusManager;->sendNavigationStatus(I)V
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public sendNavigationTurnDistanceEvent(IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;->mManager:Landroid/car/navigation/CarNavigationStatusManager;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/car/navigation/CarNavigationStatusManager;->sendNavigationTurnDistanceEvent(IIII)V
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public sendNavigationTurnEvent(ILjava/lang/CharSequence;III)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;->sendNavigationTurnEvent(ILjava/lang/CharSequence;IILandroid/graphics/Bitmap;I)V

    return-void
.end method

.method public sendNavigationTurnEvent(ILjava/lang/CharSequence;IILandroid/graphics/Bitmap;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;->mManager:Landroid/car/navigation/CarNavigationStatusManager;

    invoke-virtual/range {p0 .. p6}, Landroid/car/navigation/CarNavigationStatusManager;->sendNavigationTurnEvent(ILjava/lang/CharSequence;IILandroid/graphics/Bitmap;I)V
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p0, v0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method
