.class public Landroid/support/car/CarInfoManagerEmbedded;
.super Landroid/support/car/CarInfoManager;


# instance fields
.field private final mManager:Landroid/car/CarInfoManager;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Landroid/support/car/CarInfoManager;-><init>()V

    check-cast p1, Landroid/car/CarInfoManager;

    iput-object p1, p0, Landroid/support/car/CarInfoManagerEmbedded;->mManager:Landroid/car/CarInfoManager;

    return-void
.end method


# virtual methods
.method public getDriverPosition()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public getHeadunitManufacturer()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getHeadunitModel()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getHeadunitSoftwareBuild()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getHeadunitSoftwareVersion()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getManufacturer()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/CarInfoManagerEmbedded;->mManager:Landroid/car/CarInfoManager;

    invoke-virtual {p0}, Landroid/car/CarInfoManager;->getManufacturer()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getModel()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/CarInfoManagerEmbedded;->mManager:Landroid/car/CarInfoManager;

    invoke-virtual {p0}, Landroid/car/CarInfoManager;->getModel()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getModelYear()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/CarInfoManagerEmbedded;->mManager:Landroid/car/CarInfoManager;

    invoke-virtual {p0}, Landroid/car/CarInfoManager;->getModelYear()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getVehicleId()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object p0, p0, Landroid/support/car/CarInfoManagerEmbedded;->mManager:Landroid/car/CarInfoManager;

    invoke-virtual {p0}, Landroid/car/CarInfoManager;->getVehicleId()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public onCarDisconnected()V
    .locals 0

    return-void
.end method
