.class public Landroid/support/car/CarServiceLoaderEmbedded;
.super Landroid/support/car/CarServiceLoader;


# instance fields
.field private final mEmbeddedCar:Landroid/car/Car;

.field private final mServiceConnection:Landroid/content/ServiceConnection;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;Landroid/os/Handler;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/support/car/CarServiceLoader;-><init>(Landroid/content/Context;Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;Landroid/os/Handler;)V

    new-instance p2, Landroid/support/car/CarServiceLoaderEmbedded$1;

    invoke-direct {p2, p0}, Landroid/support/car/CarServiceLoaderEmbedded$1;-><init>(Landroid/support/car/CarServiceLoaderEmbedded;)V

    iput-object p2, p0, Landroid/support/car/CarServiceLoaderEmbedded;->mServiceConnection:Landroid/content/ServiceConnection;

    invoke-static {p1, p2, p3}, Landroid/car/Car;->createCar(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Landroid/car/Car;

    move-result-object p1

    iput-object p1, p0, Landroid/support/car/CarServiceLoaderEmbedded;->mEmbeddedCar:Landroid/car/Car;

    return-void
.end method


# virtual methods
.method public connect()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    iget-object p0, p0, Landroid/support/car/CarServiceLoaderEmbedded;->mEmbeddedCar:Landroid/car/Car;

    invoke-virtual {p0}, Landroid/car/Car;->connect()V

    return-void
.end method

.method public disconnect()V
    .locals 0

    iget-object p0, p0, Landroid/support/car/CarServiceLoaderEmbedded;->mEmbeddedCar:Landroid/car/Car;

    invoke-virtual {p0}, Landroid/car/Car;->disconnect()V

    return-void
.end method

.method public getCarConnectionType()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    iget-object p0, p0, Landroid/support/car/CarServiceLoaderEmbedded;->mEmbeddedCar:Landroid/car/Car;

    invoke-virtual {p0}, Landroid/car/Car;->getCarConnectionType()I

    move-result p0

    return p0
.end method

.method public getCarManager(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Landroid/support/car/CarServiceLoaderEmbedded;->mEmbeddedCar:Landroid/car/Car;

    invoke-virtual {v0, p1}, Landroid/car/Car;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "app_focus"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_1
    const-string v1, "audio"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_2
    const-string v1, "info"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_3
    const-string v1, "package"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_4
    const-string v1, "sensor"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_5
    const-string v1, "car_navigation_service"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    return-object v0

    :pswitch_0
    new-instance p0, Landroid/support/car/CarAppFocusManagerEmbedded;

    invoke-direct {p0, v0}, Landroid/support/car/CarAppFocusManagerEmbedded;-><init>(Ljava/lang/Object;)V

    return-object p0

    :pswitch_1
    new-instance p0, Landroid/support/car/media/CarAudioManagerEmbedded;

    invoke-direct {p0, v0}, Landroid/support/car/media/CarAudioManagerEmbedded;-><init>(Ljava/lang/Object;)V

    return-object p0

    :pswitch_2
    new-instance p0, Landroid/support/car/CarInfoManagerEmbedded;

    invoke-direct {p0, v0}, Landroid/support/car/CarInfoManagerEmbedded;-><init>(Ljava/lang/Object;)V

    return-object p0

    :pswitch_3
    new-instance p0, Landroid/support/car/content/pm/CarPackageManagerEmbedded;

    invoke-direct {p0, v0}, Landroid/support/car/content/pm/CarPackageManagerEmbedded;-><init>(Ljava/lang/Object;)V

    return-object p0

    :pswitch_4
    new-instance p1, Landroid/support/car/hardware/CarSensorManagerEmbedded;

    invoke-virtual {p0}, Landroid/support/car/CarServiceLoaderEmbedded;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Landroid/support/car/hardware/CarSensorManagerEmbedded;-><init>(Ljava/lang/Object;Landroid/content/Context;)V

    return-object p1

    :pswitch_5
    new-instance p0, Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;

    invoke-direct {p0, v0}, Landroid/support/car/navigation/CarNavigationStatusManagerEmbedded;-><init>(Ljava/lang/Object;)V

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1, p0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p1

    :sswitch_data_0
    .sparse-switch
        -0x6e7fee2b -> :sswitch_5
        -0x35ffac46 -> :sswitch_4
        -0x301acbba -> :sswitch_3
        0x3164ae -> :sswitch_2
        0x58d9bd6 -> :sswitch_1
        0x6d19553a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public isConnected()Z
    .locals 0

    iget-object p0, p0, Landroid/support/car/CarServiceLoaderEmbedded;->mEmbeddedCar:Landroid/car/Car;

    invoke-virtual {p0}, Landroid/car/Car;->isConnected()Z

    move-result p0

    return p0
.end method
