.class final Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/car/CarApiConnection$ApiConnectionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "a"
.end annotation


# instance fields
.field private synthetic a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;


# direct methods
.method private constructor <init>(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;B)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;-><init>(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)V

    return-void
.end method

.method private final a()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-static {v1}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$500(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-static {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$800(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    move-result-object p0

    invoke-virtual {p0}, Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;->onDisconnected()V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public final onConnected()V
    .locals 3

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-static {v1}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$400(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Lcom/google/android/gms/car/CarApiConnection;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-static {v1}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$500(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)V

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-static {v1}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$400(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Lcom/google/android/gms/car/CarApiConnection;

    move-result-object v2

    invoke-interface {v2}, Lcom/google/android/gms/car/CarApiConnection;->getCarApi()Lcom/google/android/gms/car/CarApi;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$602(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;Lcom/google/android/gms/car/CarApi;)Lcom/google/android/gms/car/CarApi;

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-static {v1}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$600(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Lcom/google/android/gms/car/CarApi;

    move-result-object v1

    invoke-interface {v1}, Lcom/google/android/gms/car/CarApi;->isConnectedToCar()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-static {v1}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$700(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/car/CarServiceLoader$CarConnectionCallbackProxy;->onDisconnected()V

    :cond_1
    iget-object v1, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    invoke-static {v1}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->access$600(Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;)Lcom/google/android/gms/car/CarApi;

    move-result-object v1

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms;->mCarApiCallback:Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$b;

    invoke-interface {v1, p0}, Lcom/google/android/gms/car/CarApi;->registerCarConnectionListener(Lcom/google/android/gms/car/CarApi$CarConnectionCallback;)V

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final onConnectionFailed()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a()V

    return-void
.end method

.method public final onConnectionSuspended()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/apps/auto/sdk/service/CarServiceLoaderGms$a;->a()V

    return-void
.end method
