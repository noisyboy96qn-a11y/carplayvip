.class public final Lcom/google/android/apps/auto/sdk/service/a/e;
.super Landroid/support/car/CarInfoManager;


# instance fields
.field private a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/car/CarInfoManager;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    invoke-direct {p0}, Landroid/support/car/CarInfoManager;-><init>()V

    if-eqz p1, :cond_0

    :try_start_0
    invoke-interface {p1}, Lcom/google/android/gms/car/CarInfoManager;->loadCarInfo()Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    invoke-interface {p1}, Lcom/google/android/gms/car/CarInfoManager;->loadCarUiInfo()Lcom/google/android/gms/car/CarInfoManager$CarUiInfo;
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "carInfoManager must be non-null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final getDriverPosition()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->getDriverPosition()I

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    const/4 v1, 0x2

    if-eq p0, v0, :cond_1

    if-eq p0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x3

    return p0

    :cond_1
    return v1

    :cond_2
    return v0

    :cond_3
    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p0
.end method

.method public final getHeadunitManufacturer()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->getManufacturer()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p0
.end method

.method public final getHeadunitModel()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->getHeadUnitModel()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p0
.end method

.method public final getHeadunitSoftwareBuild()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->getHeadUnitSoftwareBuild()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p0
.end method

.method public final getHeadunitSoftwareVersion()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->getHeadUnitSoftwareVersion()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p0
.end method

.method public final getManufacturer()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->getManufacturer()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p0
.end method

.method public final getModel()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->getModel()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p0
.end method

.method public final getModelYear()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->getModelYear()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p0
.end method

.method public final getVehicleId()Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/google/android/gms/car/CarInfoManager$CarInfo;->getVehicleId()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p0
.end method

.method public final onCarDisconnected()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/service/a/e;->a:Lcom/google/android/gms/car/CarInfoManager$CarInfo;

    return-void
.end method
