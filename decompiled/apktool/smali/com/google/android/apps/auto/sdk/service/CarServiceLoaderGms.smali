.class public Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;
.super Landroid/support/car/CarServiceLoader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;,
        Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CAR.SVC.LOADER.GMS"


# instance fields
.field final mApiConnectionCallback:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;

.field private final mApiFactory:Lcom/google/android/gms/car/a;

.field private mCarApi:Lcom/google/android/gms/car/CarApi;

.field final mCarApiCallback:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;

.field private mCarApiConnection:Lcom/google/android/gms/car/CarApiConnection;

.field private final mUtil:Lcom/google/android/apps/auto/sdk/service/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;Landroid/os/Handler;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/support/car/CarServiceLoader;-><init>(Landroid/content/Context;Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;Landroid/os/Handler;)V

    new-instance p2, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;-><init>(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;B)V

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mApiConnectionCallback:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;

    new-instance p2, Lcom/google/android/gms/car/a;

    invoke-direct {p2}, Lcom/google/android/gms/car/a;-><init>()V

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mApiFactory:Lcom/google/android/gms/car/a;

    new-instance p2, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;

    invoke-direct {p2, p0, p3}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;-><init>(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;B)V

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApiCallback:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;

    new-instance p2, Lcom/google/android/apps/auto/sdk/service/a;

    invoke-direct {p2}, Lcom/google/android/apps/auto/sdk/service/a;-><init>()V

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mUtil:Lcom/google/android/apps/auto/sdk/service/a;

    :try_start_0
    invoke-static {p1}, Lcom/google/android/gms/car/g;->a(Landroid/content/Context;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "A valid Android Auto package must be installed"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method static synthetic access$200(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->getConnectionCallback()Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->getConnectionCallback()Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Lcom/google/android/gms/car/CarApiConnection;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApiConnection:Lcom/google/android/gms/car/CarApiConnection;

    return-object p0
.end method

.method static synthetic access$500(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->tearDownCarApi()V

    return-void
.end method

.method static synthetic access$600(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Lcom/google/android/gms/car/CarApi;
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    return-object p0
.end method

.method static synthetic access$602(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;Lcom/google/android/gms/car/CarApi;)Lcom/google/android/gms/car/CarApi;
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    return-object p1
.end method

.method static synthetic access$700(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->getConnectionCallback()Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->getConnectionCallback()Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    move-result-object p0

    return-object p0
.end method

.method private createApiConnectionInstance()V
    .locals 4

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->tearDownCarApiConnection()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mApiFactory:Lcom/google/android/gms/car/a;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mApiConnectionCallback:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->getEventHandler()Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/google/android/gms/car/a;->a(Landroid/content/Context;Lcom/google/android/gms/car/CarApiConnection$ApiConnectionCallback;Landroid/os/Looper;)Lcom/google/android/gms/car/CarApiConnection;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApiConnection:Lcom/google/android/gms/car/CarApiConnection;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catch_0
    move-exception v0

    :try_start_2
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private getCarManagerInternal(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "app_focus"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/google/android/apps/auto/sdk/service/a/a;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    invoke-interface {v1, p1}, Lcom/google/android/gms/car/CarApi;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/car/CarMessageManager;

    invoke-direct {v0, p1}, Lcom/google/android/apps/auto/sdk/service/a/a;-><init>(Lcom/google/android/gms/car/CarMessageManager;)V

    goto/16 :goto_2

    :sswitch_1
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    invoke-interface {v0, p1}, Lcom/google/android/gms/car/CarApi;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/car/CarAudioManager;

    new-instance v0, Lcom/google/android/apps/auto/sdk/service/a/a/a;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    invoke-direct {v0, v1, p1}, Lcom/google/android/apps/auto/sdk/service/a/a/a;-><init>(Landroid/media/AudioManager;Lcom/google/android/gms/car/CarAudioManager;)V

    goto :goto_2

    :sswitch_2
    const-string v0, "info"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/google/android/apps/auto/sdk/service/a/e;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    invoke-interface {v1, p1}, Lcom/google/android/gms/car/CarApi;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/car/CarInfoManager;

    invoke-direct {v0, p1}, Lcom/google/android/apps/auto/sdk/service/a/e;-><init>(Lcom/google/android/gms/car/CarInfoManager;)V

    goto :goto_2

    :sswitch_3
    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/google/android/apps/auto/sdk/service/a/f;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    invoke-interface {v1, p1}, Lcom/google/android/gms/car/CarApi;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/car/CarSensorManager;

    invoke-direct {v0, p1}, Lcom/google/android/apps/auto/sdk/service/a/f;-><init>(Lcom/google/android/gms/car/CarSensorManager;)V

    goto :goto_2

    :sswitch_4
    const-string v0, "vec_loader"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/google/android/apps/auto/sdk/service/CarVendorExtensionManagerLoader;

    iget-object p1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    invoke-direct {v0, p1}, Lcom/google/android/apps/auto/sdk/service/CarVendorExtensionManagerLoader;-><init>(Lcom/google/android/gms/car/CarApi;)V

    goto :goto_2

    :sswitch_5
    const-string v0, "car_navigation_service"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/google/android/apps/auto/sdk/service/a/b/a;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    invoke-interface {v1, p1}, Lcom/google/android/gms/car/CarApi;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/car/CarNavigationStatusManager;

    invoke-direct {v0, p1}, Lcom/google/android/apps/auto/sdk/service/a/b/a;-><init>(Lcom/google/android/gms/car/CarNavigationStatusManager;)V

    goto :goto_2

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mUtil:Lcom/google/android/apps/auto/sdk/service/a;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    invoke-virtual {v0, v1, p1}, Lcom/google/android/apps/auto/sdk/service/a;->a(Lcom/google/android/gms/car/CarApi;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lcom/google/android/gms/car/CarNotSupportedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    monitor-exit p0

    throw p1

    :catch_1
    const/4 v0, 0x0

    :goto_2
    monitor-exit p0

    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x6e7fee2b -> :sswitch_5
        -0x5b0c88e2 -> :sswitch_4
        -0x35ffac46 -> :sswitch_3
        0x3164ae -> :sswitch_2
        0x58d9bd6 -> :sswitch_1
        0x6d19553a -> :sswitch_0
    .end sparse-switch
.end method

.method private tearDownCarApi()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApiCallback:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    :try_start_1
    invoke-interface {v0, v1}, Lcom/google/android/gms/car/CarApi;->unregisterCarConnectionListener(Lcom/google/android/gms/car/CarApi$CarConnectionCallback;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    :goto_0
    :try_start_2
    const-string v1, "CAR.SVC.LOADER.GMS"

    const-string v2, "Error unregistering a listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private tearDownCarApiConnection()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApiConnection:Lcom/google/android/gms/car/CarApiConnection;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/google/android/gms/car/CarApiConnection;->disconnect()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApiConnection:Lcom/google/android/gms/car/CarApiConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public connect()V
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->createApiConnectionInstance()V

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApiConnection:Lcom/google/android/gms/car/CarApiConnection;

    invoke-interface {v0}, Lcom/google/android/gms/car/CarApiConnection;->connect()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public disconnect()V
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->tearDownCarApi()V

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->tearDownCarApiConnection()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getCarConnectionType()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->isConnected()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    :try_start_1
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    invoke-interface {v0}, Lcom/google/android/gms/car/CarApi;->getCarConnectionType()I

    move-result v0
    :try_end_1
    .catch Lcom/google/android/gms/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    monitor-exit p0

    return v1

    :catch_0
    move-exception v0

    :try_start_2
    new-instance v1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1

    :cond_2
    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getCarManager(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/support/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->isConnected()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    :try_start_1
    invoke-direct {p0, p1}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->getCarManagerInternal(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Landroid/support/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    :catch_0
    move-exception p1

    :try_start_2
    new-instance v0, Landroid/support/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/support/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0

    :cond_0
    new-instance p1, Landroid/support/car/CarNotConnectedException;

    invoke-direct {p1}, Landroid/support/car/CarNotConnectedException;-><init>()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method isApiNull()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isConnected()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApi:Lcom/google/android/gms/car/CarApi;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/google/android/gms/car/CarApi;->isConnectedToCar()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
